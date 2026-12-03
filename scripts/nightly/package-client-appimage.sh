#!/usr/bin/env bash
# Memex Qt 桌面客户端 AppImage 打包：从随包 tar.gz（package-client.sh 产物）
# 组装 AppDir 并用 appimagetool 打成 AppImage。
#
# 为什么用 appimagetool 而不是 linuxdeploy：依赖闭包已由 package-client.sh
# 的 ldd 递归收集完成（lib/ + Qt plugins/），linuxdeploy 重扫反而会把系统
# Qt/异构库混进包——这里只做「现成目录 → AppImage」的封装，不改依赖面。
#
# 产物名（AppImageHub 规范：文件名不含平台词 linux，架构显式后缀）：
#   Memex-<版本>-x86_64.AppImage（版本来自 tar 资产名，nightly 资产名本身
#   已带 -<日期>-<SHA>，故最终形如 Memex-0.1.0-linux-x64-20261202-abc1234-x86_64.AppImage）
#
# 用法：package-client-appimage.sh <MemexClient-*.tar.gz> <输出目录>
# 依赖：appimagetool（AppImage 官方发布，按 runner 架构取）、appstreamcli（校验）
set -euo pipefail

TARBALL="$1"
OUT="$2"

[ -f "$TARBALL" ] || { echo "错误：tar.gz 不存在：$TARBALL" >&2; exit 1; }
[ -d "$OUT" ] || mkdir -p "$OUT"

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

# 1) 解包随包目录（单命中 glob 作命令，冒烟约定；包内布局由 package-client.sh 固定）
WORK="$STAGE/pkg"
mkdir -p "$WORK"
tar -xzf "$TARBALL" -C "$WORK"
PAYLOAD="$(find "$WORK" -maxdepth 1 -type d -name 'MemexClient-*' | head -n1)"
[ -n "$PAYLOAD" ] || { echo "错误：tar 内未找到 MemexClient-* 目录" >&2; exit 1; }

VERSION="$(basename "$PAYLOAD" | sed -E 's/^MemexClient-([^-]+)-.*/\1/')"
ARCH="$(uname -m)"

# 2) 组装 AppDir：包内容平移进 usr/，入口脚本改写为 AppRun
APPDIR="$STAGE/AppDir"
mkdir -p "$APPDIR/usr"
mv "$PAYLOAD" "$APPDIR/usr/memex"

# AppRun：随包入口脚本同逻辑（LD_LIBRARY_PATH / QT_PLUGIN_PATH / 缓存隔离），
# 相对包根定位（AppRun 位于包根，usr/memex 为载荷）
cat > "$APPDIR/AppRun" <<'EOF'
#!/bin/sh
# Memex AppImage AppRun：复用随包运行库/插件入口逻辑
DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
export LD_LIBRARY_PATH="$DIR/usr/memex/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
export QT_PLUGIN_PATH="$DIR/usr/memex/plugins${QT_PLUGIN_PATH:+:$QT_PLUGIN_PATH}"
export XDG_CACHE_HOME="$DIR/usr/memex/cache"
mkdir -p "$XDG_CACHE_HOME" 2>/dev/null || true
exec "$DIR/usr/memex/memex-client" "$@"
EOF
chmod 755 "$APPDIR/AppRun"

# 3) 桌面入口单一事实源：与 deb/rpm（package-linux-pkg.sh）同一份文本，
#    只把 Exec 指向包内二进制的常规形态（AppImage 桌面集成时由 AppRun 处理）
mkdir -p "$APPDIR/usr/share/applications" "$APPDIR/usr/share/metainfo"
cat > "$APPDIR/usr/share/applications/memex-client.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Memex
Comment=内网办公即时通讯（直连态零配置即用；协作态全量归档）
GenericName=内网办公即时通讯
Exec=memex-client
Icon=memex
Terminal=false
Categories=Network;InstantMessaging;
StartupWMClass=memex-client
StartupNotify=true
EOF
ln -s usr/share/applications/memex-client.desktop "$APPDIR/memex-client.desktop"

# 4) AppStream 元数据（仓库单一事实源）+ 校验门禁
cp "$REPO_ROOT/client/app/metainfo/io.github.cuihairu.memex.metainfo.xml" \
  "$APPDIR/usr/share/metainfo/io.github.cuihairu.memex.metainfo.xml"
if command -v appstreamcli >/dev/null 2>&1; then
  # 校验结果必须走 stderr：本脚本 stdout 是「产物名单行」契约（见文末 echo），
  # 上游 $(...) 捕获后写进 GITHUB_OUTPUT——混入 appstreamcli 的 ✔ 行即毁
  # 输出解析（nightly run 46912791863 实录：✔ 行落进 output 文件无 =/<< 分隔符）
  appstreamcli validate "$APPDIR/usr/share/metainfo/io.github.cuihairu.memex.metainfo.xml" >&2
else
  echo "警告：appstreamcli 不可用，跳过元数据校验（CI 中该工具必装）" >&2
fi

# 5) 图标：hicolor 全尺寸入包 + 根 .DirIcon（256 取材，与 qrc/ico 同源）
ICON_SRC="$REPO_ROOT/client/app/icons"
for s in 16 32 48 64 128 256; do
  mkdir -p "$APPDIR/usr/share/icons/hicolor/${s}x${s}/apps"
  cp "$ICON_SRC/memex-$s.png" "$APPDIR/usr/share/icons/hicolor/${s}x${s}/apps/memex.png"
done
cp "$ICON_SRC/memex-256.png" "$APPDIR/.DirIcon"
cp "$ICON_SRC/memex-256.png" "$APPDIR/memex.png"

# 6) appimagetool 打包（runner 可能无 FUSE → 解包模式运行）
APPIMAGETOOL="${APPIMAGETOOL:-appimagetool}"
if ! command -v "$APPIMAGETOOL" >/dev/null 2>&1 && [ -x "$APPIMAGETOOL" ]; then
  :  # 显式路径
elif ! command -v "$APPIMAGETOOL" >/dev/null 2>&1; then
  echo "错误：未找到 appimagetool（CI 在打包步前置下载；本地可 export APPIMAGETOOL=<路径>）" >&2
  exit 1
fi
OUT_NAME="Memex-${VERSION}-${ARCH}.AppImage"
# appimagetool 在载荷缺 ELF（结构冒烟）时无法猜测架构——显式传 ARCH
# appimagetool 自身 stdout 必须改道 stderr：它会把 argv（"AppDir should be
# packaged as ..."）echo 到 stdout，其 mksquashfs 子进程统计同样落 stdout——
# 混进捕获即触发上游单行哨兵（nightly run 46995483010 实录）
APPIMAGE_EXTRACT_AND_RUN=1 ARCH="$ARCH" "$APPIMAGETOOL" "$APPDIR" "$OUT/$OUT_NAME" >&2

echo "$OUT_NAME"
