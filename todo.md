# 需求与任务清单（todo）

> 依据《建设方案评审报告 V10.0》拆解：R 条目＝需求与验收口径，A 条目＝第一期验收标准，任务按四期拆到可验收粒度。
> 追加需求（评审报告之后由建设方下达）以「R17／R18」编号进入本清单。状态：`[ ]` 未开始 · `[~]` 进行中 · `[x]` 完成。
> **鸿蒙后置（2026-10-04 用户令，长期有效）**：所有 HarmonyOS／NEXT 相关任务（含 T6.2 桌面矩阵项、T6.6 鸿蒙手机版）一律排到队列末尾，让位非鸿蒙任务；且降为**只写代码、不做本地测试验证**（鸿蒙硬件不在三台真机 openclaw/imac/.5 之列，验证做了也不作数，编译过即可）；代码照常提交推送但注明「待真机验证」。
> 2026-10-13 精简：每条目只留需求一句＋证据一行；实施细读全文见 git 历史与本文件旧版备份（todo.md.bak）。

## 零、留痕原则（铁律，任何任务不得与之冲突）

**连接服务端的唯一目的是留痕。** 以下功能永久排除，不排期、不留接口、不作为可配置项：

- 密聊／阅后即焚（不存在「发送后自动消失」的会话形态）；
- 撤回抹除归档（撤回仅作用于客户端显示，服务端保留原文＋撤回事件记录：谁、何时、撤回哪条）；
- 终端侧单方删除归档（清本地缓存不影响服务端记录，界面区分「本地缓存」与「云端归档」）；
- 面向使用者的留痕开关（留档策略仅管理侧按部门下发）。

衍生口径：归档以**消息**为单位判定（不以会话为单位）；跨态会话唯一留痕缺口必须以「未归档」标识显式暴露；媒体内容不落地存储，但「发生过这次通信」的元数据必须归档。

## 一、需求清单（R 条目）

| 编号 | 需求 | 优先级 | 验收口径 | 期次 |
| --- | --- | --- | --- | --- |
| R1 | 不登录即可使用，无需配置 | 必须 | 安装后不填地址、不注册即可自动发现同网段终端并收发消息，行为与飞秋一致 | 一 |
| R2 | 直连态消息不经服务器 | 必须 | 点对点传输，服务端无任何记录，抓包可验证 | 一 |
| R3 | 登录后聊天记录集中留存 | 必须 | 协作态消息统一落服务端；管理员可按人员／时间／关键词检索；终端删除不影响留存；不提供任何可由发送方消除已归档内容的功能 | 一 |
| R4 | 换机登录与多端管控 | 必须 | 账号可在不同电脑登录；桌面端同账号仅一台在线，重复登录前一个被踢并收到提示；每次登录记录设备类型与标识 | 一 |
| R5 | 双态集成于同一客户端 | 必须 | 单一安装包；未登录为直连态，填地址登录后切换协作态，切换不重启、不丢本地历史 | 一 |
| R6 | 局域网文件共享 | 必须 | 目录级共享与权限区分；文件字节不经公网（内网无公网出口） | 一 |
| R7 | 归档范围可标识 | 必须 | 跨态会话界面明确标注「未归档」且不可关闭；归档起点可追溯（「归档自 X 时刻」） | 一 |
| R8 | 国产操作系统 | 重要 | 至少覆盖统信 UOS 与麒麟 Linux，消息／文件／界面显示正常 | 一 |
| R9 | 跨网段与多地域、大文件 | 重要 | 跨网段与跨地域由协作态承接（专线接入同一服务端）；直连态限本网段；支持整目录发送与断点续传 | 一 |
| R10 | 功能范围参照企业微信 | 重要 | 按二期分期清单逐项验收，不要求一次性达成 | 二起 |
| R11 | 内网 AI 能力 | 计划 | 群内助手、会议纪要、需求整理；模型内网部署；归档数据只送本地模型 | 三 |
| R12 | 服务端高可用 | 重要 | 服务端故障时直连态仍可通信；具备备份与恢复预案 | 一 |
| R13 | 沟通体验 | 重要 | 内置截图与标注后直接发送；自定义表情包导入；常用联系人置顶与快速查找 | 一 |
| R14 | 组织架构含汇报关系与可见性 | 重要 | 成员资料可查看直属上级；按部门设置通讯录可见范围；敏感字段可隐藏 | 一 |
| R15 | 办公室位置图 | 计划 | 楼层平面图定位工位；搜索姓名图上高亮；按园区楼层限定可见 | 二 |
| R16 | 远程协助 | 计划 | 请求远程查看／控制；被控方显式授权、过程持续可见、全程留痕；默认仅 IT 运维 | 二 |
| **R17** | **手机端首次连接必须初始化服务器地址**（追加） | 必须 | 移动端首次启动进入初始化向导，第一步为域名／服务器地址设置，填写并连通校验通过后才能进入主界面；跳过无效——未初始化的移动端不出现任何可聊天界面 | 一 |
| **R18** | **手机端不提供匿名聊天**（追加） | 必须 | 直连态／免登录能力仅存在于桌面端；移动端全部为协作态，必须登录后使用；移动端界面不出现「免登录体验」「附近设备直连」类入口 | 一 |
| **R19** | **客户端主题切换**（追加） | 重要 | 亮／暗双主题：跟随系统＋设置内手动切换，选择持久化；颜色令牌化并预留多主题扩展位，品牌橙（#e16531）为主色 | 一（主线后） |
| **R20** | **局域网设备自发现**（追加，2026-10-04 用户反馈） | 必须 | 同一局域网的设备应能自动发现自己／互相发现（服务广播发现），不需手动添加；发现失败须有可见提示而非静默无反应 | 一（待排期） |
| **R21** | **自己给自己发消息＝备忘录**（追加，2026-10-04 用户反馈） | 重要 | 与自己对话即便签／备忘录场景：可给自己发文本与文件并回看，会话在会话列表中常驻可检索 | 一（待排期） |
| **R22** | **手机给自己发＝文件传输助手**（追加，2026-10-04 用户反馈） | 重要 | 手机↔自己互传文件，对齐微信「文件传输助手」体验：手机端与桌面端同账号给自己发文件双向可达 | 一（待排期） |

## 企业内网办公 IM 缺口盘点(2026-10-12)

> 用户令：照抄四档入册，不增删条目、不改期次；条目括注出处与验收口径锚点
> （R 条目的期次与验收口径以§一 R 表为准，此处不复制全文）。
> **R10「功能范围参照企业微信＝二期起」**——下列缺口属「未到期」，不是
> 遗漏；与 R 条目冲突时以 R 条目为准，不改 R 条目本身。

### 一、已落地（一期主体）

- 双态（直连免登录＋协作态）——R1/R2/R5（一期）
- 留痕铁律与检索——R3（一期；铁律见§零）
- 账号设备与同号单端在线踢前一个——R4（一期）
- 组织架构含汇报关系可见性——R14（一期）
- 文件共享/断点续传/文件面 S3/导出——R6/R9/R23（一期；R23 设计=docs/zh/design/文件存储与外网单向传输.md）
- 群聊＋已读＋撤回＋免打扰＋置顶（一期协作态功能面，T4 系列）
- 截图标注——R13（一期）
- 主题切换——R19（一）
- 任务清单——R27（设计=docs/zh/design/个人任务清单与外部工具接入.md）
- 多平台（分级如实）——R8（一期，验收口径见 R 表）
- Docker＋CI＋tunnel 部署（服务器部署批 2026-10-11；README 部署章）
- webhook 入口（T4.10；服务端 24361 口）
- 远程协助——已实现（R16；2026-10-15 代码实读核实，非关键词打勾：入口「远程协助…」main_window.cpp:577-585，UI assist_dialog.cpp:63，链路 /files/assist/* 服务端 HTTP 中介 files_client.cpp:1000-1124；consent/audit 全留痕符合 R16 口径；注：实读核实=代码在，未做真机走查）
- WebRTC 媒体底座待实现：当前远程协助用 500ms JPEG 抓屏轮询＋服务端 HTTP 中继（client/app/assist_dialog.cpp:3,395-420；client/engine/collab/files_client.cpp:1074-1097；server/src/files_server.cpp:1015-1019,3170-3197）；媒体库/连接与 WebRTC 路由未接入。来源：docs/review/gpt6-luna-review-2026-10-18.md「WebRTC 架构承诺领先于实现」核对项；docs/plan-review-report-v10.0.md:42,59,440 的媒体底座属于目标架构，不代表已交付。

### 二、在做或刚立项

- 聊天记录模糊搜索（2026-10-12 已合入）
- OIDC 统一身份（设计在写：docs/zh/design/OIDC身份认证接入设计.md）
- LDAP/AD（todo 未完成项，「可靠性与安全边界」节内）
- admin 网页化（「admin 管理后台」节，2026-10-11 立项）
- 可靠性与安全边界批（「可靠性与安全边界」节，2026-10-11 立项）
- 飞秋/IPMSG 兼容（「飞秋/IPMSG 兼容」节，2026-10-12 落地）

### 三、只有设计稿未实现

- 审批与日报周报（设计=docs/zh/design/审批与日报周报.md；最小闭环已闭，流程引擎等余量未做）
- 机器人平台（现只有 webhook 裸入口；设计=docs/zh/design/机器人平台.md）
- 群组知识共享 R24（设计=docs/zh/design/群组知识共享.md；公告/备忘录/密码箱已闭，余量未做）
- 群工具框架 R25（设计=docs/zh/design/群工具框架.md）
- 群服务器工具 R26（设计=docs/zh/design/群服务器工具.md）
- 办公室位置图 R15（二期）
- 群内智能助手与模型网关 R11（三期）

### 四、完全没有

- 视频会议——未实现（2026-10-15 实读：proto 无任何 VIDEO 帧类型 memex.proto:9-53 止于 MESSAGE_PAGE=58；采集/传输零符号）
- 语音通话——未实现（2026-10-15 实读：全仓零命中，proto 无 VOICE/AUDIO）
- 屏幕共享——部分实现（仅远程协助子功能，无独立入口：抓屏→JPEG base64 轮询 assist_dialog.cpp:400-412 经 /files/assist/frame，非实时流）
- 远程控制——仅设置壳（net_remote_settings.cpp:71,137-148 落盘开关＋配对密码 net_guard.hpp:38-44；引擎/协议零实现——与「远程协助」是两个功能）
- 消息编辑（全仓 0 处）
- LDAP/AD 落地
- 多端同时在线（R4 现为单端在线，与企业微信口径不同）

### 五、六项功能实现状态核实（2026-10-15 用户扫描＋代码实读复核）

> 用户令：逐项核实真实实现状态（找入口、传输链路、UI），不许看到中文字符串
> 就打勾；已实现给 file:line，未实现写清「未实现」。核实=代码实读，非真机走查。

| 功能 | 状态 | 入口 | 传输链路 |
| --- | --- | --- | --- |
| 截图 | ✅ 已实现 | main_window.cpp:904-914（按钮+Ctrl+Alt+A，可改键 shortcut_settings.cpp:23-57） | direct_engine.cpp:399 → file_transfer（FILE_META/RESUME/DONE memex.proto:17-19）；实现 screenshot_tool.cpp |
| 文件传输 | ✅ 已实现 | main_window.cpp:895-902（发文件/发文件夹）、file_assistant.cpp:162 | file_transfer.cpp:154-232,370-376；授权门 FILE_AUTHZ memex.proto:39-40 |
| 远程协助 | ✅ 已实现（HTTP 中介） | main_window.cpp:577-585 → assist_dialog.cpp:63 | files_client.cpp:1000-1124（/files/assist/*，帧=JPEG base64 POST/GET） |
| 视频会议 | ❌ 未实现 | — | proto 无 VIDEO（memex.proto:9-53）；采集/传输零符号 |
| 屏幕共享 | ⚠️ 部分实现（远程协助子功能） | assist_dialog.cpp:341,381-387 | assist_dialog.cpp:400-412 抓屏→JPEG→b64→files_client.cpp:1074-1087；轮询非实时流 |
| 语音通话 | ❌ 未实现 | — | 全仓零命中；proto 无 VOICE/AUDIO |

对用户扫描的三处修正：①「远程协助无实现符号」不成立——assist_dialog＋
files_client /files/assist/* 是完整实现，只是走服务端 HTTP 而非直连 proto；
②「远程控制」（net_remote_settings/net_guard）与「远程协助」（assist_dialog）
是两个功能，前者仅设置壳；③屏幕共享不是独立功能，是远程协助内的 JPEG
轮询抓屏。音视频是重功能（采集/编码/传输），自研 vs 复用见「待用户拍板」②，
本轮不实现。

### 待用户拍板

1. 多端同时在线改不改口径；
2. 音视频自研还是复用内网现成组件（建议复用，单独立项）；
3. 身份源先做 LDAP/AD 还是先做 OIDC（两案并存怎么排）。
   （以上 ①②③ 已代决：按 docs/review/2026-10-30-decisions.md 执行，2026-10-30）

补齐顺序建议（建议，非定案）：身份与管理 → 审批＋日报周报 → 机器人平台 → 音视频单独立项。

## 二、第一期任务拆解（可验收粒度）

### 阶段 0：工程骨架

- [x] T0.1 monorepo 聚合 CMake：client／server／common／admin 目录与 MEMEX_BUILD_* 构建开关，顶层构建＋ctest 通过。
  证据：顶层 CMakeLists.txt；当前全量 ctest 82/82 绿。
- [x] T0.2 协议骨架：帧格式（长度前缀＋JSON/proto 载荷）、消息类型枚举、序列化往返单测。
  证据：common/proto/memex.proto＋common/src/frame.cpp；common/tests/test_protocol.cpp。
- [x] T0.3 服务端骨架：asio TCP 监听、连接接入、握手与心跳、优雅退出、`[MEMEX]` 日志。
  证据：server/src/main.cpp＋server/src/server.cpp＋server/src/session.cpp。
- [x] T0.4 客户端骨架：Qt6 Widgets 空主窗可启动，DirectEngine／CollabEngine 双引擎注册，offscreen 冒烟。
  证据：client/app/main_window.cpp＋client/engine/{direct,collab}/；client/tests/test_mode_switch.cpp。

### 阶段 1：直连态（对应验收 A1、A2、A11、A13 的直连半边）

- [x] T1.1 UDP 广播发现：绑定 2425 周期宣告（设备名、账号占位、协议版本），同网段在线列表（加入／超时离开）。
  证据：client/engine/direct/discovery.cpp；client/engine/direct/tests/test_discovery.cpp。
- [x] T1.2 直连单聊文本：TCP 点对点（2426 起）送达确认＋本地 SQLite 落库（来源＝直连）。
  证据：client/engine/direct/direct_engine.cpp；client/core/local_store.cpp；client/engine/direct/tests/test_direct_chat.cpp。
- [x] T1.3 直连文件传输：文件与目录传输、进度、断点续传（分块＋偏移协商），哈希一致。
  证据：client/engine/direct/file_transfer.cpp；client/engine/direct/tests/test_direct_file.cpp。
- [x] T1.4 直连态界面：设备列表（替代联系人）、会话列表、聊天窗、「未归档」本地标记、无设备引导。
  证据：client/app/main_window.cpp（直连列表与聊天面）；client/app/tests/test_window_layout.cpp。

### 阶段 2：服务端与协作态（A3–A6、A8、A11、A16）

- [x] T2.1 账号与设备：密码摘要登录、设备指纹（SHA-256 分级）、登录记录（类型/名称/时间/来源/版本）、桌面单点在线互踢。
  证据：server/src/store.cpp（accounts/devices/logins 表）；server/tests/test_accounts.cpp。
- [x] T2.2 接入网关与消息通道：长连接、心跳、断线重连、离线补投、msg_id 去重、跨类型并存。
  证据：server/src/session.cpp；server/tests/test_gateway.cpp＋test_msg_dedupe.cpp。
- [x] T2.3 消息归档：协作态消息全量落库（撤回只置标记不清正文）、撤回事件独立记录、本地缓存与归档分离展示。
  证据：server/src/store.cpp（messages/recall_events）；server/tests/test_archive.cpp。
- [x] T2.4 模式切换与降级：登录／登出不重启切换，本地历史合并展示（来源字段），服务端不可达回落直连并明示「消息不进归档」。
  证据：client/engine/collab/collab_engine.cpp；client/tests/test_mode_switch.cpp。
- [x] T2.5 断线补传归档（决策事项 8 建议方案）：中断期消息本地暂存，恢复后按消息标识去重补传，无重复无缺失。
  证据：client/engine/collab/tests/test_collab_resend.cpp（SIGSTOP 冻结服务端崩溃恢复腿）。
- [x] T2.6 组织架构：部门树、成员资料、直属上级（至多一名）、上级链路上溯、CSV 批量导入与错误项校验。
  证据：server/src/store.cpp（org 表族）；server/tests/test_org.cpp。

### 阶段 3：管理后台与策略（A5、A6、A9、A20）

- [x] T3.1 管理后台骨架与成员部门管理：增删改查、批量导入、角色与权限分级。
  证据：server/src/main.cpp（account/org CLI 族）；server/tests/test_files_api.cpp。
- [x] T3.2 消息检索与导出：按人／时间／关键词检索、导出留证、查阅行为记日志。
  证据：server/src/main.cpp（messages CLI＋audit 留痕）；server/tests/test_archive.cpp。
- [x] T3.3 设备台账与登录记录：设备列表、责任人登记、启停解绑、登录记录查询。
  证据：server/src/main.cpp（device/logins CLI）；server/tests/test_accounts.cpp。
- [x] T3.4 策略开关下发（按部门）：允许免登录使用、允许与未登录设备通信、新设备登录需审批。
  证据：server/src/store.cpp（policies）；server/tests/test_visibility.cpp。

### 阶段 4：群聊、跨态与体验（A7、A13、A17、A18、A20）

- [x] T4.1 群聊：建群、拉人、群公告、@ 成员、群消息归档；免服务端临时群（直连态）单列。
  证据：server/src/session.cpp（GROUP_CMD）；server/tests/test_group.cpp。
- [x] T4.2 跨态互通：已登录端发现未登录端、「未归档」固定标识、跨态建立日志上报、归档起点「归档自 X 时刻」。
  证据：client/app/main_window.cpp（跨态标记/归档横幅）；client/tests/test_mode_switch.cpp。
- [x] T4.3 消息状态与多端：发送状态、已读回执、在线状态；桌面单点在线提示（与 T2.1 合并验收）。
  证据：server/src/session.cpp（READ/READ_NOTICE）；client/engine/collab/tests/test_read_presence.cpp。
- [x] T4.4 截图与标注：截屏、涂鸦／箭头／马赛克／文字、确认即发送；多显示器与高 DPI 适配（2026-10-12 freeze-first 重构＋真走查，见「客户端需求补批」）。
  证据：client/app/screenshot_tool.cpp；client/tests/test_screenshot.cpp。
- [x] T4.5 表情与常用联系人：内置表情、自定义表情包导入、常用表情按频次；常用联系人置顶/星标/最近排序且换机保留。
  证据：client/app/main_window.cpp（表情面板/常用联系人）；server/tests/test_fav.cpp。
- [x] T4.6 通讯录可见性：隐藏部门／成员（白名单例外）、部门限看本部门、敏感人员字段隐藏。
  证据：server/tests/test_visibility.cpp；server/src/store.cpp（org fields/visibility）。
- [x] T4.7 系统集成：托盘、系统通知、开机启动、互踢提示；安装包命名 `MemexClient-x.y.z-*`。
  证据：client/app/main_window.cpp（托盘）；client/tests/test_tray.cpp；install.sh＋install.ps1。
- [x] T4.8 手机端初始化向导（R17／R18）：首启强制服务器地址设置（含连通校验），移动端无任何免登录入口。
  证据：apps/android（InitActivity/RouteGuard/LoginActivity/MainActivity）；单测 39/39 绿＋走查 apps/android/docs/walkthrough-01~07。
- [x] T4.9 主题切换（R19）：亮／暗跟随系统＋手动切换持久化；颜色全部走主题令牌，预留多主题扩展位。
  证据：client/app/theme.cpp（ThemeTokens 23→27 令牌＋ThemeManager）；client/tests/test_theme.cpp（全量 21/21→25/25 绿）。
- [x] T4.10 通知子系统：webhook 接入、三级推送（普通站内/重要强提醒/紧急置顶确认）、个人通知偏好、群公告式通知同级。
  证据：2b8782b（webhook 面）＋3ee6309（CLI）＋8484905（客户端）；server/tests/test_webhook.cpp＋client/tests/test_notify.cpp；docs/src/guide/notify.md。

### 阶段 5：平台适配与验收（A12–A15、A21–A23）

- [x] T5.1 UOS／麒麟适配验证：消息、文件、界面、截图取屏（X11／Wayland 各自验证，不支持环境明确降级提示）。
  证据：docs/src/guide/delivery-matrix.md（UOS/麒麟列如实分级，仅基线档）；.github/workflows/ci.yml。
- [x] T5.2 备份恢复演练与预案文档。
  证据：docs/src/guide/backup-restore.md；scripts/backup_restore_drill.sh＋scripts/files_backup_drill.sh（2026-10-12 实跑 exit 0）。
- [x] T5.3 组件清单与许可核验、命名一致性检查。
  证据：docs/src/guide/compliance.md（vcpkg 六项＋移动端/Node/文档站 17 项补登，许可逐条实证）。
- [x] T5.4 跨地域接入联调与断线补传场景验证。
  证据：scripts/wan_drill.sh；client/engine/collab/tests/test_collab_resend.cpp。

### 阶段 6：平台矩阵扩展（手机端优先序 2026-10-04 用户令：Android 排前 → iOS 进行中·代码-only＋CI 验证 → 其他手机端排后·代码-only＋CI；桌面 macOS 已落地、鸿蒙 NEXT 照原计划不受手机端令影响）

- [x] T6.1 macOS 产物与每日构建三平台安装包：客户端 dmg（arm64 Qt 6.10.3＋vcpkg 静态）＋服务端 dmg、Linux deb/rpm、Windows Inno setup、install.sh／install.ps1 一键安装。
  证据：.github/workflows/nightly.yml；install.sh＋install.ps1。
- [x] T6.2 鸿蒙（HarmonyOS NEXT）客户端（桌面矩阵项，代码-only·待真机验证）：OHOS SDK 交叉编译链（arm64-v8a）、HAP 打包、真机验收（待 DevEco/签名证书/真机解锁）。
  证据：294b886（vcpkg server feature）＋92eebc0（crashpad 闸）＋63a66ab（ohos preset/HAP 集成）；scripts/ohos/build-client-hap.sh＋packaging/ohos/README.md；CI 终态全绿 c9c5e51。
- [x] T6.3 Android 手机端：登录（R17/R18）/会话列表/单聊群聊收发/三级推送横幅震动/移动端适配。
  证据：apps/android（骨架登录→会话收发→通知推送三块）；单测续补至 101 项绿；走查 apps/android/docs/walkthrough-01~21。
- [x] T6.4 iOS 手机端（代码-only＋CI 验证）：登录、会话列表、单聊群聊收发、APNs 三级推送、移动端适配。
  证据：apps/ios（SwiftPM MemexKit＋SwiftUI 壳）；.github/workflows/ios.yml（swift test 续补至 53 用例＋xcodebuild 全绿）。
- [x] T6.6 鸿蒙手机版：ArkTS 代码-only＋CI 逻辑验证（2026-10-04 鸿蒙后置令：只写代码不本地验证，提交注明待真机验证）；T6.5 无任何文档引用，编号空缺如实保留。
  证据：f279507（core 逻辑层 73 用例）→7898ad8（ArkTS 壳）→1fcd788（文件面 88/88）→8e31ff9（紧急横幅确认路径，89/89）；CI .github/workflows/harmony.yml 绿。验证边界如实：本机与 CI 均无 OHOS 工具链，ArkTS 编译腿与真机走查待环境（apps/harmony/README.md 注记，不造假绿）。

## 三、第二期（单独立项后细化）

- [x] 审批（表单＋流程引擎）· 日程与待办 · 公告与日报周报 · 群工具（机器人／投票／接龙／群任务）。
  证据：2026-10-08~10 七笔收口（审批最小闭环／日报／群工具三件 server／客户端三件 Dialog／审批通知＋周报补写／截止关票／余量三小件 0eaa175＋06bfe1f＋9741e0e）；client/app/tests/test_approval_dialog.cpp＋test_report_dialog.cpp＋test_group_tools_dialog.cpp；ctest 57/57；设计稿 docs/zh/design/审批与日报周报.md＋群工具三件.md。
- [x] 会话审计（查阅权限、查阅日志、合规留痕）。
  证据：az 规则 audit-read＋/files/audit/search|reads（被拒尝试亦落 audit.denied）；client/app/audit_dialog.cpp；client/app/tests/test_audit_dialog.cpp；ctest 51/51。
- [x] 办公室位置图（平面图、拖拽式点位编辑器、搜索定位；默认仅本人楼层可见）。
  证据：office_seats 表＋az office-manage；client/app/office_map_dialog.cpp；client/app/tests/test_office_map_dialog.cpp；ctest 52/52。
- [x] 远程协助（屏幕查看＋受控方授权；受控方显式确认、过程持续可见、全程留痕、按部门开关；不做无人值守）。
  证据：/files/assist/* 生命周期路由＋媒体四路由；client/app/assist_dialog.cpp；client/app/tests/test_assist_dialog.cpp；ctest 53/53。
- [x] 机器人平台（bot 伪账号 `bot:<name>`、token 鉴权、收发/长轮询/细粒度白名单、与通知面同投递链）。
  证据：/bot/send|updates|ack 三路由＋CLI bot 子命令族＋examples/echo_bot.sh；server/tests/test_bot.cpp；ctest 54/54（真挂起长轮询＋白名单两笔追加收口）。

## 四、第三期（依赖 GPU 硬件与一期归档）

- [x] 模型网关（OpenAI 兼容、端点注册、路由、降级、调用审计；归档数据仅本地模型——写死在代码，不做成配置）。
  证据：--model-port 独立进程＋model_calls 审计表；server/src/model_gateway.cpp；server/tests/test_model_gateway.cpp；ctest 55/55。
- [x] 群内智能助手 · 会议纪要生成 · 需求整理 · 智能检索（@助手/@纪要/@整理/@检索 四指令）。
  证据：GroupAssistantWorker（server/src/group_assistant.cpp）；server/tests/test_group_assistant.cpp 九腿；ctest 56/56。

## 五、第四期（建议不自行开发，独立立项）

- [x] 音视频会议·协同文档：不自行开发、独立立项（收口＝集成边界核对：bot 伪账号对接、通知面触达、进程边界、归档红线）。
  证据：docs/src/guide/decisions.md #3（拍板状态留评审组）；本仓库无代码待办。

## 六、持续事项

- [x] 决策清单跟踪：docs/src/guide/decisions.md 十五项待评审组拍板，工程按「建议」项先行。
  证据：docs/src/guide/decisions.md（2026-10-10 关账：#1–#15＋附项全部落定且均采纳建议列，巡检对码无陈旧）。
- [x] 文档站持续更新：界面预览随功能实现逐步替换为实况截图。
  证据：docs/src/index.md（轮播十二席全实况，2026-10-11 关账）；docs/src/guide/prototypes.md；client/tests/test_live_shots.cpp＋test_mode_switch.cpp（实况抓取腿）。
- [x] 组件清单（third_party/）：引入任何第三方组件即登记名称、版本、许可证、引入方式。
  证据：docs/src/guide/compliance.md（2026-10-10 关单：vcpkg 六项＋非 vcpkg 17 项补登）。
- [x] BUGS 跟踪：缺陷登记在仓库根 BUGS.md，只登记不修、修一条关一条。
  证据：BUGS.md（2026-10-11 关账：BUG-001~007 全部已修并验收，台账零待修零挂起）。
- [x] 测试夹具换口重试补齐（CI 竞态加固）：free_port 探活与 serve bind 之间文件面端口被抢的夹具加固。
  证据：16 个起文件面的测试夹具补 3 次换口重试（探活窗 8s→15s）；ctest 66/66 绿。

## R23 文件存储与外网单向传输（2026-10-04 用户拍板，设计=docs/zh/design/文件存储与外网单向传输.md）

- [x] R23-1 存储抽象层（S3 兼容）＋RustFS compose 集成：元数据表/群人两级配额/秒传（哈希去重）；客户端永不直连对象存储、权限只在元数据层判。
  证据：ceca13e；server/src/storage.hpp（S3Storage）；server/tests/test_files_meta.cpp＋test_s3_e2e.cpp（MEMEX_S3_E2E=1 门控，本机 docker+RustFS 全绿）。
- [x] R23-2 群文件＋个人文件（内网全功能）：群成员可读、群主/管理员可管（删/置顶/配额）；个人私有。
  证据：6fd7bee＋7b69240；server/src/authz.cpp＋server/src/files_server.cpp；test_authz＋test_files_api（四视角真 TCP）＋真容器 e2e。
- [x] R23-3 文件助手（自己↔自己）：备忘录文本＋文件传输统一收件箱（含「手机发自己=文件传输」）。
  证据：127ba66（服务端）＋5aa338a（桌面）＋bd37c87（Android）＋f50aa8f/1fcd788（iOS/鸿蒙）；client/app/file_assistant.cpp；server/tests/test_files_api.cpp。
- [x] R23-4 外网单向 uplink＋外网模式客户端：唯一落点=文件助手、两套路由两套 scope（upload-only，下载端点对外网 token 恒 403）、上传全审计、默认关闭显式开启。
  证据：9fe86e8（server 双实例 scope 闸）＋9d316be/9c00c52（Android UplinkClient）；server/tests/test_uplink.cpp（25 断言）。
- [x] R23-5 防护：杀毒扫描钩子＋类型/大小白名单＋外网登录二次验证。
  证据：8ad9987；server/src/scan.hpp（UploadScanner＋UplinkPolicy）；server/tests/test_uplink.cpp（31 断言）。

## R24 群组知识共享：公告 / 备忘录 / 密码箱（2026-10-04，设计=docs/zh/design/群组知识共享.md）

- [x] R24-1 群公告：发布/置顶全员可见/编辑历史留痕/联动三级推送（公告=重要强提醒）。
  证据：b9aa8ab＋d0aa28d；group_announcement_log 只附加表；server/tests/test_group.cpp。
- [x] R24-2 群备忘录：条目化共享知识（标题+正文+代码块）、搜索、修订历史可回滚、权限（管理员维护或开放编辑留痕）；禁止放密码。
  证据：3995c6c＋80f292d；group_memos/group_memo_revisions；client/app/group_memo_dialog.cpp；client/app/tests/test_group_memo_dialog.cpp。
- [x] R24-3 群密码箱：wingman 同款加密（PBKDF2 600k→KEK→AES-256-GCM 包 DEK）、显式解锁、每次查看留痕、掩码展示、授权名单（默认全成员）、成员变更重包裹。
  证据：a20db2e＋45a4ed8＋2230ae6（改密重置验签修复）；client/app/group_vault_crypto.cpp＋group_vault_dialog.cpp；client/app/tests/test_group_vault_dialog.cpp。
- [x] R24-4 UI 边界：备忘录疑似密码提示、密码箱默认掩码、复制密码=显式动作+留痕、导出默认关闭。
  证据：6577c60（looks_like_secret 提示）；掩码/留痕/无导出面随 R24-3 落地；client/app/tests/test_group_vault_dialog.cpp。

## 品牌物料（2026-10-08 用户令：服务器端可配公司品牌，客户端接入后自动换牌；设计=docs/zh/design/品牌物料.md）

- [x] 全链三批（服务端→客户端接入→设置页），公司品牌客户端自动换牌；实现差异已回填设计稿。
  证据：086c99d（服务端 branding 表＋路由）＋11e39f（素材清除路由）＋03fb60e（BrandKit 接入）＋设置页批；client/app/brand_kit.cpp＋brand_settings_page.cpp；ctest 59/59；docs/src/public/branding/before.png＋after.png。

## 客户端需求批（2026-10-08 用户连发令，15 件逐件分批实现；鸿蒙不涉；排期 2026-10-08 报批）

- [x] 批次 A（小件速收，5 件：①③④⑨⑪）。
  证据：④84e1128／⑪协议面 6f2e9d8；各件收口轮 ctest 全绿。
  - [x] ④ 截图发送：截图完成→直接作为图片消息发出（screenshot_tool 截图面接入聊天发送流）。
    证据：2026-10-08 收，图片消息流（84e1128）。
  - [x] ① 富文本·文字颜色：输入选色→HTML color span（受控标记〔#RRGGBB〕方案，线上/存储纯文本、渲染侧 esc 后换色，坏色降级）；输入行「颜色」按钮记忆上次色。
    证据：2026-10-09 收；rich-color.png 验收实况。
  - [x] ③ 消息内图标：输入面图标/表情插入（与②面板同源简版先行）。
    证据：2026-10-09 收（表情面板并入 16 图标组分区，点击落输入框）。
  - [x] ⑪ 个性签名：资料页设置＋字数上限＋会话列表悬浮可见（存储与服务端资料面扩列）。
    证据：2026-10-09 收；proto 面 6f2e9d8 先行；member_profiles.signature＋PROFILE_CMD＋ORG_QUERY 回带。
  - [x] ⑨ 查找联系人：搜索框按昵称/账号/备注（扩到隐藏列昵称/账号/设备id/IP/群名/群成员），模糊+精确。
    证据：2026-10-09 收；server/tests/test_search_fuzzy.cpp＋client/tests/test_local_search.cpp。
- [x] 批次 B（消息面中件，3 件：②⑤⑥）。
  证据：2026-10-09 收口轮 ctest 64/64 全绿；server/tests/test_nudge.cpp＋test_emoji.cpp。
  - [x] ⑤ 发文件/整个文件夹：文件夹=遍历逐个发+作业粒度进度聚合；授权链同步拒 fail-closed 修复（未登录本地拒，不乐观上屏）。
    证据：client/app/main_window.cpp「发文件夹」＋send_folder_to_current_chat；client/tests/test_chat_actions.cpp＋test_direct_file.cpp。
  - [x] ⑥ 振屏消息：协议新类型＋窗口抖动＋提示音＋防刷限频（发送端 10s 冷却＋接收端 2s 限频）。
    证据：协议 NUDGE=53（common/proto/memex.proto）；server/tests/test_nudge.cpp＋client/tests/test_mode_switch.cpp。
  - [x] ② 表情包：收藏/自定义上传 GIF；服务端素材存储＋面板管理（个人素材走文件面 BLOB 落库，收藏随账号）。
    证据：/files/emoji/{upload,list,download,delete} 四路由；server/tests/test_emoji.cpp＋client/app/tests/test_emoji_pack_dialog.cpp。
- [x] 批次 C（协议/存储大件，4 件：⑦⑧⑩⑫）。
  证据：2026-10-09 收口轮 ctest 66/66 全绿；server/tests/test_read_presence.cpp＋test_avatar.cpp＋test_org.cpp。
  - [x] ⑦ 消息回执：送达+已读两级、会话/全局开关、消息旁状态可见（协议扩＋归档扩，气泡 ✓ 已送达/✓✓ 已读）。
    证据：DELIVER_NOTICE=54＋RECEIPT_QUERY/DATA=55/56；server/tests/test_read_presence.cpp＋client/engine/collab/tests/test_read_presence.cpp；client/tests/test_chat_actions.cpp 第⑦腿。
  - [x] ⑧ 聊天记录按日期查询：日期选择器跳转+范围筛选；本地索引＋服务端同步查询；分日分隔线。
    证据：MESSAGE_QUERY=57/MESSAGE_PAGE=58；server/tests/test_read_presence.cpp（时间窗段）；client/tests/test_chat_actions.cpp 第⑧腿。
  - [x] ⑩ 在线时长：服务端上下线流水表＋日/周/月滚动窗统计；资料与会话旁显示。
    证据：presence_events 表＋online_ms_between 深度计数（server/src/store.cpp）；server/tests/test_org.cpp 库级/协议级腿。
  - [x] ⑫ 头像：上传裁剪+类型大小校验+内置默认头像组+各尺寸生成；默认头像组=4 张自绘几何（FNV-1a 账号取）。
    证据：member_avatars 表（版本戳=MAX(ts_ms)）＋/files/avatar/* 路由；server/tests/test_avatar.cpp＋client/tests/test_avatar_client.cpp；client/app/crop_dialog.cpp。
- [x] 批次 D（主题皮肤，3 件：⑬⑭⑮）。
  证据：2026-10-09 收口轮 ctest 66/66 串行绿；client/tests/test_theme.cpp 第⑥⑧⑩⑪⑫节。
  - [x] ⑬ 默认 20 套主题：register_theme 机制批量生成（品牌色/字体/密度成套，亮暗混合；品牌橙恒同）。
    证据：client/app/theme.cpp（ThemeTokens 增排版/密度五字段＋kDefaultThemes 静态生成表）；test_theme 第⑥节＋xvfb 实截三套像素差 100% 成立。
  - [x] ⑭ 自定义主题：面板改色（8 枚中性令牌放行，品牌橙/语义族锁死）＋毛玻璃特效开关（Windows Mica，不支持自动降级）。
    证据：ThemeManager kCustomTheme 槽＋customizable_tokens()；test_theme 第⑧⑩⑪节（拍板 2026-10-09：单一固定槽位/全局单开关默认关）。
  - [x] ⑮ 皮肤包体系：.zip 清单+版本+签名校验导入导出，防坏包硬底线（条目数/大小/路径穿越/压缩方式全门）。
    证据：client/app/theme_pack.cpp（stored zip 自实现＋HMAC-SHA256 验签）；test_theme 第⑫节（篡改拒/硬底线十腿/版本比较）。
- 每件验收截图、分批 commit 写清改动；批次间如有跨件依赖在实现时如实调整排期并注明。

## R25 群工具框架：CI/CD / 打包 / 配置导出（2026-10-04，设计=docs/zh/design/群工具框架.md）

- [x] R25-1 群工具框架：工具白名单动作配置、入群即授权/退群即失、动作留痕（谁/何时/动作/参数/结果）、服务端代理调用骨架。
  证据：f87c031；group_tools＋group_tool_audit 两表；server/tests/test_files_api.cpp R25-1 段；ctest 37/37。
- [x] R25-2 CI/CD 工具：pipeline 状态视图（红绿灯+列表）、点击触发构建/打包（谁触发可回溯）、结果卡片回群。
  证据：5630f0b；group_ci_pipelines/group_ci_runs 两表；client/app/group_ci_dialog.cpp；client/app/tests/test_group_ci_dialog.cpp；ctest 38/38。
- [x] R25-3 打包工具＋配置导出工具（首批动作类示例）：台账重打换备注不增行；导出密文面永不进快照。
  证据：8623dc4；group_pack_artifacts＋/files/group-pack/*＋/files/group-export；client/app/tests/test_group_pack_dialog.cpp；ctest 39/39。
- [x] R25-4 凭据面：外部凭据只存服务端（R24 密码箱同款加密）、客户端零凭据、破坏性动作二次确认。
  证据：13438f1；group_tool_credentials＋gcm_seal/gcm_open（server/src/cred.cpp）；server/tests/test_files_api.cpp R25-4 段；ctest 39/39。

## R26 群服务器工具：agent + 负载状态 + 远程会话（2026-10-04，设计=docs/zh/design/群服务器工具.md）

- [x] R26-1 memex agent：轻量常驻（Linux 起步），注册/心跳/负载上报（CPU/内存/磁盘/负载）；只读采样不开监听口不落盘。
  证据：b8bf382（服务端）＋e26063d（agent）；server/src/agent_main.cpp（201 行实读）；server/tests/test_agent.cpp（真 agent 进程×真 TCP）。
- [x] R26-2 群服务器面板：服务器列表红绿灯＋状态详情（在线=心跳 90s 新鲜度）。
  证据：83b19e8；client/app/group_server_dialog.cpp；client/app/tests/test_group_server_dialog.cpp（真 memex_agent --once 夹具）；ctest 41/41。
- [x] R26-3 远程会话：SSH 起步，一次性短票（60s TTL）＋接入留痕（谁/何时/连哪台/时长）。
  证据：cabaa2a（服务端）＋0f29916（客户端）；group_server_sessions（ticket_hash=SHA-256、重放 409）；server/tests/test_files_api.cpp R26-3 段；ctest 41/41。
- [x] R26-4 凭据面：服务器凭据只存服务端（R24 加密面）、客户端零凭据；memex 只做「看+连」。
  证据：3c81b1d；group_server_credentials；server/tests/test_files_api.cpp R26-4 段；ctest 41/41。

## 权限模型（横切，2026-10-04 用户定调「类似 Linux 账号管理」，设计=docs/zh/design/权限模型.md）

- [x] 权限模型落地：群=组（入群即继承/退群即失/建群需特权/群能力管理员配全/组织架构可见/全程留痕）、群内角色（群主/管理员/成员）——R23-R26 各面统一按此模型实现。
  证据：202d626（建群特权＋group_capabilities）；2026-10-08 收口（OrgGroup 下发＋capability_gate 铺五面 37 路由）；2026-10-10 §八作用域维度（87eb0da 补 q() 第 5 参后真绿）；server/tests/test_authz.cpp 作用域矩阵；docs/zh/design/权限模型.md §5。

## 服务器 agent（R26）现状与缺口（2026-10-12 实读）

背景（用户 2026-10-12）：「所有 agent 我看一点都没有实现」「加入 todo 描述清楚」。本节为逐条实读核对后的现状陈述——已核对 server/src/agent_main.cpp、files_server.cpp、authz.hpp 与 git 历史，与代码不符处已注明；不夸大也不自我贬低：R26 四笔确实落地，但离「堡垒机」目标的三块关键能力（按组授权、命令级/录像审计、流量代理）确实没有。

**一、已实现（有 commit 与测试数，均为历史时点数字；当前全量 ctest 已到 80/80+）**

1. R26-1 agent 注册/心跳/负载上报：memex_agent 201 行（server/src/agent_main.cpp，实读核实），只读采样（/proc/stat 两拍差分 CPU、/proc/meminfo、statvfs 磁盘、getloadavg），不开监听口、不落盘、不执行任何命令（实读核实：无 acceptor/listen、无 exec/system/popen，唯一出网动作=心跳 POST）；commit b8bf382（服务端）+e26063d（agent）；test_files_api R26-1 段＋新 test_agent.cpp（真 agent 进程×真 TCP），当时 ctest 40/40。
2. R26-2 群服务器面板：服务器列表红绿灯＋状态详情（在线=心跳 90s 新鲜度）。
3. R26-3 远程会话（SSH 起步）：60s TTL 一次性短票（kSessionTicketTtlMs=60×1000 实读核实）、库里只存 SHA-256 摘要（明文票只在签发回包出现一次、不进日志）、重放 409；接入留痕=谁/何时/连哪台/协议/时长；commit cabaa2a（服务端）+0f29916（客户端），当时 ctest 41/41。
4. R26-4 凭据面：服务器凭据 AES-256-GCM 只存服务端（commit 3c81b1d），客户端零凭据；memex 只做「看+连」，操作类归 croupier（files_server.cpp 两处注释原文实读核实）。

**二、确实没有的（用户以为缺的就是这些，如实列）**

1. 按组授权：现状=「入群即授权」——群成员都能看服务器列表、都能发起 SSH 会话（session/request 路由只查 tool_call_allowed 群成员身份，实读核实）；authz.hpp 无任何 group-server-* 规则（grep 零命中），没有「只有运维组能连」的细粒度规则。
2. 会话审计深度：只有接入留痕（谁/何时/哪台/时长），没有命令级日志、没有会话录像（grep 零命中）。
3. agent 不执行任何远程命令：只采样＋心跳，不收指令、不开监听口；执行类操作按 R26-4 口径归 croupier——这条是设计取舍，不是没做完。
4. 多 agent 管理面（分组、批量登记、离线告警）未立项：现有路由仅 enroll/heartbeat/list/session×4/credential 七个（实读核实），无批量/分组/告警端点。

**三、与「堡垒机＋按组授权＋日志审计」目标的差距（用户 2026-10-12 目标）＋分批建议**

- 差距对照：按组授权=缺；命令级/录像审计=缺；凭据不外露=已有（一次性短票＋服务端凭据加密）。
- 架构级前提（如实注明）：当前 SSH 会话是「客户端本地直连目标机」（服务端只签发票、不代理流量），命令流根本不经过 memex——所以命令级日志/会话录像的前提是先把流量改走 memex 代理面（堡垒机形态）或 agent 执行面（归 croupier 口径），这是架构取舍不是加个日志的事。
- 分批建议（建议，非定案）：批1=按组授权最小面（az 加 group-server-* 规则：server:view/server:session 两动作起步，用现有群当组、某群=运维组即可收口）；批2=SSH 流量代理面（memex 做 jump host，流量过服务端才有审计对象）；批3=审计深度（按拍板结果做命令日志或录像）。
- 待拍板三条：①agent 审计取命令日志还是会话录像（或都要）；②是否新增 group-server-* az 规则（还是沿用入群即授权＋群角色两档）；③用现有「群」当组还是独立角色层。【已代决：按 docs/review/2026-10-30-decisions.md 执行（2026-10-30）】

## R27 个人任务清单与外部工具接入（2026-10-04，调查分析=docs/zh/design/个人任务清单与外部工具接入.md）

- [x] R27-1 本地 todolist：自建/完成/提醒＋他人分配（谁能分配按权限模型）；提醒=30s 轮询到点经通知中心（回执只提醒一次）。
  证据：tasks 表＋az task-assign；client/app/task_dialog.cpp；client/app/tests/test_task_dialog.cpp；ctest 44/44（2026-10-10 关窗后台常驻化＋日历视图两笔追加）。
- [x] R27-2 Provider SPI＋L1 跳转框架：capabilities 声明制（L1 跳转/L2 只读/L3 双向），detailUrl 必带。
  证据：client/engine/task/task_provider.cpp（SPI＋TaskProviderRegistry 内置预设六件）；client/engine/task/tests/test_task_provider.cpp；client/app/tests/test_task_template_settings.cpp。
- [x] R27-3 首批 provider：GitHub Issues、飞书任务（Task v2）、钉钉待办——各做到能力声明深度；凭据加密落盘＋设置面。
  证据：client/engine/task/{github,dingtalk,feishu}_provider.cpp；test_github/test_dingtalk/test_feishu_provider.cpp；client/app/task_provider_store.cpp（PBKDF2 600k→AES-256-GCM）＋task_provider_settings.cpp。
- [x] R27-4 二批 provider：Jira/Linear（按需启动）；禅道只接 L1 跳转；Teambition 不接。
  证据：registry 内置 L1 预设（Jira/Linear/禅道模板即挂即用）；client/engine/task/tests/test_task_provider.cpp 挂载解析腿。
- [x] R27-5 服务端 provider 集成与推送：定时拉取（GitHub 现接）→落 tasks 表→经既有长连接推在线客户端；拉取开关默认关（三道闸零外呼）。
  证据：--task-pull-secret 三道闸＋drogon HttpClient（进程内既有依赖）；server/src/task_pull.cpp；server/tests/test_task_pull.cpp＋admin/tests/test_admin_api.cpp ㊹。
- [x] R27-6 任务类型与时间字段与看板：type（服务端配置，初始四类）＋start_ms＋status；看板=同一批数据另一视图，三端同源。
  证据：tasks 四列迁移＋task_types 表＋/files/tasks/status 路由；client/app/task_dialog.cpp（看板三列）＋apps/android TasksActivity；server/tests/test_files_api.cpp R27-6 段；ctest 81/81。
- [x] R27-7 领导视角：下属=R14 汇报关系直接下属（manager==account 反查，只一级跨级关闭）；az 只认直接上级（无 org-admin 兜底）；默认开；负荷三数写死；A 式泳道。
  证据：az task-team-read＋GET /files/tasks/team（泳道拉取）；client/app/task_dialog.cpp（领导视角开关＋泳道）；server/tests/test_files_api.cpp R27-7 段＋client/app/tests/test_task_dialog.cpp；ctest 81/81。
- 六条拍板回执与五条补充令均定案（2026-10-12），已定案表全文见设计 §6.6，无遗留待拍板项。

## 平台化改造（2026-10-04 用户计划书，蓝图=docs/design/基础平台化改造计划（身份-组织-授权-归档）.md）

- [x] 平台-1 授权统一服务 AuthorizationService：subject/action/resource/context→ALLOW/DENY+reason；数据过滤（Filter→Allowed Records）；冲突规则（Explicit Deny>Allow>Inherited>Default）写死。
  证据：09a456a（骨架 6fd7bee 随 R23-2 立）＋filter_allowed 行级过滤；server/tests/test_authz.cpp＋test_files_api.cpp 平台-1 段。
- [x] 平台-2 Identity 模型补全：Credential 独立（Password/Token/Certificate/SSO/Device 预留）、Session 加 device_id/expire/logout_reason、IdentityBinding。
  证据：16c5aa3；credentials/sessions/identity_bindings 三表＋POST /files/logout；server/tests/test_files_api.cpp 平台-2 段。
- [x] 平台-3 Organization 与授权拆开：Account 拆 Membership/RoleAssignment/ReportingLine 三关联（一人多部门/多角色/临时代理）。
  证据：org_memberships/org_role_assignments/org_reporting_lines 三权威表＋effective_roles；server/tests/test_files_api.cpp 平台-3 段。
- [x] 平台-4 Archive Event Sourcing：Message immutable＋MessageEvent append-only（created/delivered/read/recalled/edited）；重投可重建。
  证据：bfd28bb；message_events＋rebuild_messages_from_events 重投演练；server/tests/test_archive.cpp 平台-4 段。
- [x] 平台-5 留存策略：废除「永久留存」口径→Retention Policy（30d/6m/1y/3y/Indefinite）；删除=Retention Purge（双人审批高风险）。
  证据：8a4d1cd；retention_policies/retention_purges＋三道闸；server/tests/test_archive.cpp 平台-5 段。
- [x] 平台-6 审计独立角色：SecurityAuditor≠SystemAdmin（SystemAdmin 不自动可读消息）；审计本身留痕（含被拒尝试）。
  证据：5fcd97c；--as 持证校验＋audit.message.search/export 规范名；server/tests/test_archive.cpp 平台-6 段。
- [x] 平台-7 降级显式化：DEGRADED 态「未归档通信」全面标识（顶部横幅/会话标记/输入框提示/恢复补传规则）。
  证据：a79aa4d；collab_degraded_（登录尝试不可达即降级）；client/tests/test_mode_switch.cpp 降级腿四断言。
- [x] 平台-8 Direct 安全：发现只做发现，TCP 上 Device Identity+握手+X25519+AEAD（消息/文件加密边界）。
  证据：ccee748；client/engine/direct/secure_channel.cpp（Ed25519 长期密钥＋每连接 X25519→HKDF→AES-256-GCM＋TOFU 定针）；client/engine/direct/tests/test_direct_secure.cpp。
- [x] 平台-9 协议幂等：客户端至少一次+服务端 message_id 去重；本地 Sync State 状态机（LOCAL/PENDING/SENDING/SERVER_ACKED/ARCHIVED/FAILED）。
  证据：c10fd77；sync_state 列＋set_sync_state_archived；client/engine/collab/tests/test_collab_resend.cpp 平台-9 段。
- [x] 平台-10 文件授权：FileAuthorization 走统一 AuthorizationService（收发/下载/跨部门/再转发四问）。
  证据：4346ee7；FILE_AUTHZ=49/FILE_AUTHZ_RESULT=50＋allow_cross_dept_file/allow_forward_file 策略；client/engine/collab/tests/test_file_authz.cpp 六腿。
- [x] 平台-11 远程协助 Security Domain 模型：consent/audit 两红线＋粒度权限 view/keyboard/mouse/clipboard/file_transfer。
  证据：50e10a9；assist_policies/assist_sessions/assist_audits 三表五态；server/tests/test_archive.cpp 平台-11 段 26 腿。
- [x] 平台-12 P2 起按计划书 P0-P4 分阶段推进（高级权限等二期，Authorization 框架一期已做）。
  证据：202d626（建群需特权＋group_capabilities）；2026-10-10 队列对账三段全清（§八作用域＋R27＋二期功能）。

## 客户端需求补批（2026-10-11 用户连发令）

- [x] 截图功能真实可用性排查修复（用户 2026-10-11 verbatim「memex 的截图也没有实现」）：三个实码 bug 修复＋真走查留证。
  证据：client/app/screenshot_tool.cpp（freeze-first 重构＋running_ 自愈＋hideEvent 取消）；client/tests/test_screenshot.cpp；Xvfb+xdotool 真走查（对端图片气泡 541×181 可见、双侧「文件已送达」）。
- [x] 原型图逐屏核对（用户 2026-10-11 verbatim「核对下原型图，很多都对不上，ui都对不上啊」「把核对不对的 整理到 todo.md 中」）：14 稿全对过，差距 32 条落本节；只整理不改码，修复另批。
  证据：docs/design/prototypes/（desktop 10＋mobile 4）↔ 实现逐屏比对（布局/字段/控件/文案/主题令牌）；差距清单见下。
  - **差距清单**（P0→P2，屏名｜差距｜原型 / 实现）：
    - P0 聊天共性｜撤回无任何显示：recalled 标记在库但渲染不读（按原文照常显示），横幅却承诺「撤回仅改显示，服务端保留原文与撤回记录」｜desktop-chat.html:126 / main_window.cpp:3666＋local_store.hpp:28
    - P0 组织架构屏｜三栏工作区（部门树＋成员卡＋资料侧栏）实现为 560×620 平铺树对话框（本版有意走对话框，原型深度未跟进）｜desktop-org.html:28 / main_window.cpp:2594＋rail_nav.cpp:32
    - P0 文件传输屏｜整屏未实现：原型传输管理器（通道侧栏/统计头/tabs/进度卡/暂停取消/打开目录），实现为「文件助手」收件箱对话框——传输管理器概念未立项｜desktop-files.html:27 / file_assistant.cpp:42
    - P1 聊天共性｜文件无卡片气泡：收发展示为系统行「[文件] …」（群文件卡片同缺）｜desktop-chat.html:104 / main_window.cpp:1017
    - P1 聊天共性｜无引用/回复（quote 块三稿都有）｜desktop-collab.html:143 / main_window.cpp:188
    - P1 聊天共性｜输入工具条：文本按钮（发文件/发文件夹/截图/表情/颜色/振屏/按日期）vs 原型图标，无 @ 选择器入口｜desktop-collab.html:171 / main_window.cpp:703
    - P1 聊天共性｜@ 成员选择器缺失：@ 高亮渲染有、输入 @ 唤起成员列表无｜desktop-group.html:137 / main_window.cpp:3881
    - P1 聊天共性｜归档起点 pill「归档自 HH:mm」常规协作会话无（仅跨态行有文本版）｜desktop-collab.html:63 / main_window.cpp:3629
    - P1 聊天共性｜群已读计数「已读 12/23」无（回执仅 ✓ 已送达/✓✓ 已读）｜desktop-group.html:96 / main_window.cpp:186
    - P1 协作列表屏｜chat-head meta 无部门/职务/直属上级；chat-head actions（语音通话/常用联系人/会话设置）与「发起单聊」按钮无；列表行无头像列、星标/常用联系人概念未实现｜desktop-collab.html:33 / main_window.cpp:572
    - P1 直连列表屏｜在线设备/离线设备分组缺失（平铺）｜desktop-direct.html:47 / main_window.cpp:3333
    - P1 群聊屏｜群成员/群文件 infopanel 无（会话内无面板）｜desktop-group.html:150 / main_window.cpp（无对应）
    - P1 组织架构屏｜部门/成员搜索无；成员资料侧栏（头像/职务/徽章/汇报链路/办公位置/手机隐藏/发消息/设为常用联系人）无；「发起群聊」入口与部门可见性说明（🔒机要室）无｜desktop-org.html:29 / main_window.cpp:2594
    - P1 归档检索台｜管理台工作区实现为「会话审计」对话框；结果平铺文本行无五列表格/查看上下文/撤回事件/导出操作列、无命中计数与导出留证｜desktop-search.html:12 / audit_dialog.cpp:26
    - P1 移动·聊天｜无气泡（平铺两行文本，无左右分侧/底色/头像）；chat-head 无 sub/头像；输入区无归档提示行、无表情/截图/文件入口｜mobile-chat.html:31 / ChatActivity.kt:138＋activity_chat.xml:6
    - P1 移动·会话列表｜列表行无头像/badge pill/归档标记；无搜索框/tabbar/通讯录页；「发起」=手输对端账号｜mobile-sessions.html:18 / MainActivity.kt:181
    - P1 移动·初始化｜连接成功无回显（已连通 badge/服务版本/组织/延迟 hint）｜mobile-init.html:31 / InitActivity.kt:77
    - P2 聊天共性｜foot 归档 pill（已归档/当前消息：不归档/群消息全量归档）无｜desktop-collab.html:180 / main_window.cpp（无对应）
    - P2 聊天共性｜每条气泡名带「· 协作·已归档/直连·仅本机」长 tag（原型气泡干净、归档态由 foot pill 表达）｜desktop-collab.html:180 / main_window.cpp:3876
    - P2 聊天共性｜单行输入：QLineEdit 无多行（原型 Shift+Enter 换行）｜desktop-direct-chat.html:165 / main_window.hpp:473
    - P2 直连列表屏｜搜索框文案差、网段提示行（自动发现 /24 · UDP 2425）无、空态文案与「✕ 关回列表态」说明差｜desktop-direct.html:35 / main_window.cpp:3306
    - P2 群聊屏｜群公告独立横幅无（塞 meta 前缀）；群主标注无；chat-head actions（群公告/群文件/成员）无｜desktop-group.html:68 / main_window.cpp:3565
    - P2 归档检索台｜过滤器少人员部门选择/精确匹配开关；连接行需手填；「已撤回 · 原文留存」简化为「（已撤回）」灰字｜desktop-search.html:24 / audit_dialog.cpp:62
    - P2 通讯录屏｜判「原型未更新」（rail 批 2026-10-10 已把好友概念并入消息列表＋组织架构对话框）：星标好友/「23 / 38 在线」计数/好友须同意 hint 无对应功能面｜desktop-friends.html:21 / main_window.cpp:3194
    - P2 跨态屏｜跨态说明实现为聊天区顶部系统行（口径一致），原型为 head 下横幅块；「服务端无记录」尾注无｜desktop-chat.html:67 / main_window.cpp:3629
    - P2 移动·初始化｜单页表单 vs 三步 wizard——R17 有意单页强制向导，判「原型超前」；按钮文案「校验并保存」vs「下一步 · 登录账号」｜mobile-init.html:18 / activity_init.xml:14
    - P2 移动·聊天｜placeholder「输入消息…」vs「发送消息…」；无分日分隔线；撤回置灰 40%｜mobile-chat.html:89 / ChatActivity.kt:146
    - P2 移动·我｜设备台账/登录记录/留存策略三项如实「未接入」（协议未开——诚实降级非偏差）；账号卡无二维码；无 tabbar｜mobile-me.html:43 / MeActivity.kt:26
    - P2 主题令牌｜品牌橙恒同 ✓、rail-w 60 ✓；其余整套有意偏离（对比度门槛 ≥3:1＋20 套主题体系自定值）——需拍板原型回抹或实现回对｜prototypes.css:4 / theme.cpp:46 【已代决：原型回抹，按 docs/review/2026-10-30-decisions.md 执行（2026-10-30）】
  - **live-* 判定**（实现过时 vs 原型未更新，分列不混）：①判「实现过时（原型即最新意图，实现未跟进）」——live-chat/live-collab/live-group/live-direct 的气泡面各条（撤回显示/文件卡片/quote/@ 选择器/meta 信息量）、live-org（三栏工作区未实现）、live-search（管理台形态未实现）、live-files（传输管理器未立项，截图记录的是聊天内文件传输）、mobile-live-chat/mobile-live-sessions（气泡/tab/头像行）、mobile-live-init（连接成功回显）；②判「原型未更新（实现有意演进后未回写原型稿）」——好友列表屏（rail 批并入消息列表＋组织架构，desktop-friends.html 仍画独立通讯录屏）、气泡内「· 协作·已归档/直连·仅本机」tag（T2.4 双态合并展示为原型后增）、输入行 颜色/振屏/按日期/发文件夹（需求批⑥⑧后增）、主题 20 套超集（原型仅亮暗两套）；③非偏差——mobile-me 三项「未接入」为诚实降级（原型值为演示数据），live-org/live-search 截图如实记录对话框/CLI 现状、截图本身不过时。

## 服务器部署批（2026-10-11 用户令，verbatim：「提供部署到docker 中，需要ci 配置，然后我cloudfare tunnel 提供tcp 域名连接，这个服务器地址，我默认为server.memex.cuihairu.site」）

- [x] Docker 部署交付：服务端出 Dockerfile＋compose（数据卷持久化、端口映射、环境注入）；`docker compose up` 起后客户端可正常登录；对外 TCP 端口 8088（与用户 tunnel 回源对齐），webhook 24361。
  证据：server/Dockerfile（deps/build/runtime 三阶段，EXPOSE 24360/24361/24561）＋docker-compose.yml（rustfs+server+admin 三服务，8088:24360）；实机走查（真 UI 登录 logins 台账 ok＋webhook 200/401/400＋restart 数据不丢）。
- [x] CI 镜像流水线：workflow 构建服务端镜像并推 ghcr（latest＋sha-<完整 sha>），构建绿才推；不打 tag、不建 Release（版本发布红线，nightly/滚动 latest 除外）。
  证据：.github/workflows/docker.yml（memex-server＋memex-admin 双镜像 job）；run 38163938761 绿 29m6s，产出镜像 sha-2f6983ef 本机 docker pull 实拉部署。
- [x] Cloudflare tunnel TCP 对接（用户侧已配好 2026-10-11）：映射 server.memex.cuihairu.site→tcp://192.168.5.5:8088（用户 Cloudflare 侧代管）；端口对齐＋接入文档（回源改指、状态自查三步）。
  证据：docker port 24360→0.0.0.0:8088＋LAN nc accept＋真客户端经 192.168.5.188:8088 登录绿；README.md/README.zh.md「公网接入：Cloudflare tunnel（TCP 8088）」节。
- [x] 客户端默认服务器地址：默认值设为 server.memex.cuihairu.site（首次启动向导与默认配置同源）；地址始终可改——用户配置优先，常量仅无配置兜底。
  证据：client/app/collab_defaults.hpp（21 处 fallback 字面量收编，files_port 分叉 24362→24561 统一）；走查四腿 /tmp/memex-walk423/；ctest 75/75 绿。
- [x] 域名强制解析配置（局域网直连）：提供域名→内网 IP 覆盖配置，默认不覆盖（公网场景走 tunnel 正常解析）。
  证据：collab_defaults.hpp apply_host_rules()＋resolve_conn_host()＋设置菜单「连接设置…」对话框（13 个工具对话框 connect_to 全过解析器）；client/tests/test_host_override.cpp 8 腿；走查（域名被规则解析成 192.168.5.188 登录成功）/tmp/memex-walk424/；ctest 76/76。
- **验收（硬口径）**：①本机 `docker compose up` 真实起服务 → 客户端用默认地址 `server.memex.cuihairu.site` 经 tunnel **真连上并登录成功**（连接日志/截图留证）；②CI run 绿且 ghcr 镜像可拉；③数据卷重启不丢（重启容器后账号/消息仍在）；④无 tunnel 环境下改回内网地址仍可登录（证明默认值不是硬依赖）。测试绿才 push，commit 英文简短。

## admin 管理后台（2026-10-11 用户令：整理现有管理功能面并立项网页化）

> 现状盘点（扫代码非臆造）：`admin/` 仅 README 占位（规划「第一期第四阶段起建设」）；管理能力现散布在 **104 个 `/files/*` HTTP 路由 + 21 个 CLI 子命令**（account/org/policy/audit/messages/retention/webhook/bot/device/group/storage/assist/model/branding…共 40+ 二级命令）里，**全部没有 UI**。本批=把这些能力整理成网页后台的建设范围：

- [x] 部署口径（用户已配映射 2026-10-11）：后台对外 admin.memex.cuihairu.site→http://192.168.5.5:8089（HTTP tunnel）；后台容器监听 8089，随 Docker 批交付。
  证据：docker-compose.yml admin 服务（8089:8089）＋admin/Dockerfile＋.github/workflows/docker.yml memex-admin 镜像 job＋README 域名接入/首号 bootstrap 文档。
- [x] 后台骨架（技术选型=drogon）：独立 admin 进程监听 8089——不动现有 FileServer 与协议；登录与角色门（org-admin/auditor 分权，判权复用服务端 az 规则不自造）、导航、会话超时、静态资源与 CSRF 轻闸。
  证据：admin/src/admin_app.cpp（Drogon 1.9.13 独立进程；判权=server/src/authz.cpp 同一引擎镜像注册）；admin/tests/test_admin_api.cpp 19 腿。
- [x] 账号与组织：建号（基础角色白名单）、部门树、成员归属、资料建档（环拒绝）、角色授予/吊销（时间窗即时生效）。
  证据：admin/tests/test_admin_api.cpp（波次 1 面）＋admin/www/ 账号与组织页。
- [x] 设备与登录台账：设备列表/启停/责任人/解绑＋登录台账 UI（identity 面留波次 2）。
  证据：admin/tests/test_admin_api.cpp＋admin/www/ 设备与登录页。
- [x] 策略下发：policy 四开关（含部门行、文件跨部门/转发）下发与回读；retention 档位与 purge 双人审批红线（审批人≠执行人、理由必填、台账落库）。
  证据：admin/tests/test_admin_api.cpp＋admin/www/ 策略页。
- [x] 归档检索与导出：检索（账号/关键词/时间窗/对端）＋JSONL 导出＋查阅日志（含被拒留痕）；必须走 auditor 证（平台-6 红线：org-admin 不自动可读消息）。
  证据：admin/tests/test_admin_api.cpp（auditor 红线腿：org-admin 检索 403 且落 audit.denied）＋admin/www/ 检索页。
- [x] 通知与集成：webhook create/list/revoke（token 仅一次显示）、三级通知偏好只读展示、bot add/remove/token、model endpoint（13 条路由）。
  证据：admin/tests/test_admin_api.cpp ⑳~㉓＋admin/www/ 通知与集成页；ctest 76/76 全绿（显式退出码）。
- [x] 文件与配额：/files/manage/delete|pin|quota、两级配额（群+个人）读写、storage 状态只读探活（6 条路由）。
  证据：admin/tests/test_admin_api.cpp ㉔~㉗＋admin/www/ 文件与配额页；ctest 76/76 全绿。
- [x] 群组管理面：群台账与能力、群 CI、群服务器与远程会话、密码箱、备忘录回滚、投票/群任务、工具凭证（19 条路由；工具凭证只有掩码清单）。
  证据：admin/tests/test_admin_api.cpp ㉙~㊱＋admin/www/ 群组管理面页；ctest 76/76 全绿。
- [x] 业务流程页：审批列表与决定、日报团队聚合、办公室位置图管理、远程协助台账与策略、任务与备忘录（14 条路由；成员红线动作一律只读——后台不代写不代发）。
  证据：admin/tests/test_admin_api.cpp ㊲~㊶＋admin/www/ 业务流程页；ctest 76/76 全绿。
- [x] 品牌与外观：branding 读改/素材上传回读（原始字节 POST）、表情包元数据清点（不取字节）、头像代读（8 条路由）。
  证据：admin/tests/test_admin_api.cpp ㊷＋admin/www/ 品牌与外观页；ctest 76/76 全绿。
- [x] 健康与运维：健康页（admin 自身 ok/db open/uptime；files 面探活经 MEMEX_FILES_URL 显 up/down）＋查阅日志只读视图。
  证据：admin/src/admin_app.cpp＋admin/www/ 健康页。
- **验收（硬口径）**：真实部署起后台 → org-admin 登录完成每块至少一条端到端操作（造数据 → 页面操作 → API/库回读一致）；auditor 只读面**改不了数据**（越权 403 与 CLI 同口径）；截图留证；测试绿才 push
- **边界**：权限不自造（复用服务端 az）；消息内容不向 org-admin 开放（平台-6 红线）；本批只做后台页面，不动既有 CLI/协议

## 可靠性与安全边界（2026-10-11 外部评审输入：逐项对码后立项，非全盘照收）

> 外部评审给了一份 P0–P2 改进清单；其中相当一部分**已在仓内落地**（统一 az 引擎 `authz.cpp`＋default-deny＋403/审计留痕测试、留存双人审批＋独立台账表、消息幂等去重补传 `test_collab_resend`、备份恢复文档 `backup-restore.md`、撤回只标记/原文保留、审计留痕只附加）。以下只立**对码后确认缺**的项；优先级是评审口径，排序仍由用户定。

- [x] 服务端授权专项审查（评审 P0-1）：逐敏感操作盘点「有服务端 az 检查＋明确拒绝路径＋回归测试」三件套；补漏四处。
  证据：docs/src/guide/authorization.md（协作/文件/后台/CLI 四面盘点表）；server/tests/test_authz_audit.cpp 五腿。待用户拍板三条如实挂起（账号禁用控制、停用设备是否踢存量会话、files 令牌是否查设备闸）。【已代决：三条按 docs/review/2026-10-30-decisions.md 执行（2026-10-30）】
- [x] 消息与归档一致性故障注入矩阵（评审 P0-2）：生产最小修复＝archive_and_resolve 返回 std::optional（不再谎报受理）＋六腿矩阵。
  证据：server/tests/test_msg_faults.cpp（断网重发洪峰／服务端重启补投／重复 ACK 幂等／撤回与补传交错／DB 写失败／进程崩溃恢复）；ctest 79/79 绿。
- [x] 备份恢复扩展：对象存储字节入预案（评审 P0-3 对码缺口）＋files verify 核对工具＋干净机器恢复演练。
  证据：docs/src/guide/backup-restore.md（双资产叙事）；server/tests/test_files_verify.cpp 六腿；scripts/files_backup_drill.sh（2026-10-12 实跑 exit 0，库 626688B＋卷 7522B 成对，孤儿 0）；ctest 80/80 绿。
- [x] 归档完整性校验清单（评审四·远期加固）：message_events 分块封账＋链式摘要账本（archive_chain，不引入区块链）＋CLI archive status|seal|verify。
  证据：archive_fold_range 同事务封账＋校验共用折叠；server/tests/test_archive.cpp 扩八腿（直连第二 sqlite 连接当「DB 级管理员」篡改手）；ctest 81/81 绿。
- [x] 文件生命周期口径对齐（评审五·文档真缺口）：文件双通道口径（聊天文件点对点直传＋文件面字节经服务端代理），改「始终」过绝对表述。
  证据：docs/src/guide/file-storage.md（发布站口径页）；docs/src/guide/product.md＋report.md 同步对齐；文档项无代码改动。
- [x] LDAP / AD 可选企业身份后端（2026-10-11 外部建议三步走）：可插拔认证后端，不改轻量部署与免登录直连的独立信任模型；fail-closed＋组→角色显式映射＋目录禁用踢下线＋密码不明文。
  证据：server/src/ldap.hpp＋ldap.cpp（自写最小 BER 客户端，零新增外部依赖）；packaging/ldap.env.example；server/tests/test_ldap.cpp 16 腿假目录；ctest 82/82 全绿；docs/src/guide/authorization.md「企业目录认证（LDAP/AD）」节。
- [x] 交付验收矩阵（评审八-5）：平台（Win/UOS/麒麟/macOS/Android）×通信模式×账号状态×网络状态×权限角色的组合表，如实分级「实测通过／编译验证／仅代码存在」——CI 绿≠全平台可交付。
  证据：docs/src/guide/delivery-matrix.md（240 格：✅实测 40／🔧编译验证 14／⬛仅代码存在 153／—设计排除 33；实测 40 格零一格来自 Win/UOS/麒麟/macOS 本机）；文档项无代码改动。

## 飞秋/IPMSG 兼容（2026-10-11 用户令：同网段有飞秋客户端时 memex 进其在线表、单聊互通）

- [x] 飞秋/IPMSG 兼容（旁路，默认关）：同口 UDP 2425 首字节分流、GBK/CP936 优先（GBK 外回退 UTF-8＋UTF8OPT）、单聊互通、发现面 BR_ENTRY/ANSENTRY/BR_EXIT。
  证据：client/engine/direct/ipmsg.hpp＋ipmsg.cpp；client/engine/direct/tests/test_ipmsg.cpp；docs/src/guide/feiq-compat.md。已知边界（诚实注记）：真飞秋客户端实测未做（interop 证据止于协议对拍＋mock 对拨）；文件传输/加密/离开自动应答不实现。

## 群组两项（2026-10-12 用户令：建群主题/目的＋群记录导出）

> 设计=docs/zh/design/建群主题与群记录导出.md；新节不并入 R24（不拆散既有编号）。

- [x] 群组-1 建群询问主题/目的（定案①已拍）：建群弹窗一屏＝主题＋目的，都可留空直接建群（弹窗仍默认弹出）；空主题＝群名下方不显示该行；群主/管理员可后期编辑；桌面/手机/admin 三端同源。
  证据：groups 加 topic/purpose＋create_group/group_set_profile＋GroupInfo 三字段；server/tests/test_group.cpp 扩库级段（含 ALTER 迁移）＋协议级腿；admin/tests/test_admin_api.cpp ㉙ 扩回读；ctest 81/81 全绿。
- [x] 群组-2 群记录导出（定案②③④已拍）：导出固定三段＝参与人（角色＋加入时间）＋时间范围（含建群时间）＋聊天记录（区间内）；无 AI＝普通文档、有 AI＝加总结章节（R11 未接线必须自动降级注明）；权限定案②＝全员；格式定案④＝Markdown；记录导出行为落 audit_reads。
  证据：GET /files/group-record-export（keyset 游标分页 has_more/truncated、权限 is_group_member 现查 403）；server/tests/test_files_api.cpp 群组-2 段＋test_group.cpp 库级腿；admin/tests/test_admin_api.cpp ㊮ 扩审计可查；ctest 81/81 全绿。

**已定案表（2026-10-12 用户拍板回执，待拍板清单关闭）**——全文见 docs/zh/design/建群主题与群记录导出.md §四：
① 建群主题可以跳过（弹窗仍默认弹出，主题与目的都可留空直接建群；空主题＝群名下方不显示该行）；
② 导出权限全员（群内任何成员可导该群记录；路由层 az，非群成员一律不可导）；
③ 记录导出行为（谁/何时/哪个群/区间/条数/是否含 AI 总结，admin 后台可查）；
④ 默认格式 Markdown（.md）（docx 须注明转换工具与依赖，无依赖只出 Markdown）。

- [x] 缺陷（反复未修）：启动界面右侧大片空白，不像正常聊天软件（来源：用户 2026-10-14，第三次反馈）
  - 用户参照：**正常聊天软件启动即进入联系人/会话列表那种长方形布局**；**当前启动后右侧是空的**，视觉上像正方形
  - 已排除：窗口尺寸不是主因——`66100a7` 已把默认尺寸改为 `1280x800`（`main_window.cpp:318`），是宽屏比例。所以问题在**启动时的视图状态**，不在窗口几何
  - 强烈怀疑：**启动时没有选中任何会话**，右侧面板因此渲染为空占位 → 右侧整片空白
  - 验收：启动后的默认视图**不允许出现大片空白**。要么默认选中最近会话，要么未选中时右栏改为**列表占满**（如微信/QQ 那种启动即列表）。修复须**真实启动验证并截图对比**，不接受"改完了"
  - 红线：这是第三次反馈。**先真实启动看当前实际渲染**，再动手；改完必须自己截图确认右侧不再空白，**不要只改代码就宣称完成**
  - 证据：根因＝构造 `close_chat(false)` 隐藏会话面板后，中央布局尾部 `addStretch(1)` 吸收全部余量（main_window.cpp:853 旧码）→ 右侧整片空白。修复 `2e56c92`：选「列表占满」口径——移除尾部 stretch，列表列在无选中态 Expanding 占满 rail 之外全宽（微信/QQ 启动即列表；顺带修好最大化列表态死空间），关会话钳 320（2026-10-11 令）不动。Xvfb 真机启动前后截图：/tmp/defect3/shots/before_root.png → after_fresh_root.png（右侧空白→列表占满）；window_layout 新腿⑦＋全量 ctest 83/83 绿

- [x] 缺陷（反复未修·续前条）：启动无会话时窗口仍是宽横窗，未坍缩成列表态窄长方形（来源：用户 2026-10-15，多次反馈「说了无数次」）
  - 根因（2026-10-15 实测定位，两条通道）：`66100a7` 反转布局序（默认 1280×800）后——①构造 `close_chat(false)` 显式跳过启动坍缩；②单键 `window_geometry` 存档恢复把上次会话态宽窗直接盖回无会话启动态（Xvfb 复现：探针落 960×640 可复存档 → 启动即 960×640）。前条 `8a84f85` 只登记 todo 未实测，启动路径没修＝假关闭
  - 修复（重派照抄 Telegram Desktop 机制，不自造）：①最小尺寸随布局态 `apply_state_minimum`——列表态 320×420（rail 60＋列表列 260），会话态 60＋260＋380（＝TG columnMinimalWidthLeft 260／columnMinimalWidthMain 380 之和口径，不用布局 minimumSizeHint：聊天输入行按钮串把自然下限顶到 892，过宽且反锁用户既有窄会话窗）；②几何存档按态分键 `window_geometry_list`／`window_geometry_chat`（TGWindowArchiver 按态归档同构），启动只取列表档，会话档只归 `open_chat` 经 `restore_chat_geometry` 恢复（chat 档→旧单键档→默认 1280 兜底）；③构造即 `close_chat()` 坍缩 320；④旧单键存档迁移归会话态（旧版只存过 ≥480 宽窗，宽档必属会话态）。布局态判据用显式 `chat_open_` 旗（离屏未 show 窗里子件 isVisible 恒 false，按 isVisible 分键会把会话档写进列表键）
  - 证据：Xvfb :99 真机启动前后实测（/tmp/geo_shots/）——修复前：首次启动 1280×800、有 960×640 存档启动直接 960×640；修复后：①首次启动（空配置）320×800，列表占满右缘无空白（1_fresh_startup_root.png）②同平台探针落双档（list 320×600＋chat 960×640）后重启仍 320×600 列表态窄窗、chat 档不盖回（4_archive_startup_root.png）③点开好友会话恢复 960×640 会话档（5_archive_open_chat_root.png；空配置点开默认 1280×800 见 2_open_chat_root.png）④关会话回列表态 320×640（6_archive_close_root.png）。test_window_layout 重写九腿（构造坍缩／开关往返／按态存档往返／会话档隔离回归／旧单键迁移归会话态／列表占满／托盘隐藏态退出）＋QSettings 双格式路径重定向隔离（只重定向 IniFormat 管不住主窗内部 NativeFormat 构造，存档漏 ~/.config 跨跑串味实录）；ctest 84/84 全绿

- [x] 消息已读状态：灰色勾（来源：用户 2026-10-14）
  - 要求：消息被对方读过之后显示**灰色的勾**，即**已读状态**
  - 要定清楚（别只改 UI）：
    1. **状态枚举**：未发送 / 已发送 / 已送达 / 已读 —— 至少区分**已送达与已读**（灰勾 vs 已读的视觉差异）
    2. **已读事件如何回传**：对端何时上报"已读"、上报的是**单条还是会话水位**（逐条回传会放大消息量，水位更好但要能反推每条状态）
    3. **本地存储**：已读水位存哪、跨设备/重连后如何对齐
    4. **视觉**：灰勾样式与现有消息状态图标一致，**不新造一套图标语言**
  - 验收：两端真实会话下能观察到 已发送 → 已送达 → 已读 的状态推进，且重连后状态不回退
  - 证据：修复 `712c2c6`。①状态枚举＝四态无 schema 变更：receipt `''`=已发送（落库在途）/`delivered` 已送达（灰 ✓）/`read` 已读终态（灰 ✓✓），未发送＝受理失败无行＋状态条标注；气泡沿用 text_muted 元信息灰勾，不新造图标语言。②回传＝逐条上报（拒绝水位：乱序已读无法从水位反推）：直连域 proto `Read.seq`（MsgType::READ=41）点对点直发发送方，按 `(to_id, seq)`＋`source='direct'` 命中；协作域沿用 msg_id＋服务端 READ_NOTICE。③上报时机＝对端会话在前台收到即报＋打开会话/日期窗时补报存量，引擎 `reported_reads_` 去重（重启幂等重报一次）。④存储对齐＝messages.receipt 列＋`receipt != 'read'` 只升不降守卫（两域同口径），重启重开库历史带 ✓✓ 不回退。真实启动验证（Xvfb 双实例双库）：/tmp/rc_shots/13_A_delivered.png（灰 ✓＋已送达 seq 1）→ 22_A_read.png（灰 ✓✓＋对方已读 2010ba08…）→ 23_A2_reconnect.png（A 重启后历史仍 ✓✓ 不回退）；全量 ctest 83/83 绿（test_direct_chat 四态推进/去重/只升不降/键防串扰＋test_chat_actions 直连缝）。已知约束：直连无服务端账本，对端离线期间的已读无法补传
- [x] 「盯」类提醒功能（来源：用户 2026-10-14，对标钉钉的"盯"）
  - 要求：参考钉钉的**「盯」**，对某条消息/某人做持续跟进提醒
  - 待定义（先出设计不写码）：盯的对象（消息/会话/人）、提醒触发时机、提醒只给盯的人还是给对方、盯的解除条件、与已读状态的关系
  - 验收：先出设计与交互说明，**经用户拍板后再实现**
  - 设计（2026-10-14 出，待拍板）：
    1. **对象＝单条消息**（我发出的行）：对标钉钉口径，直接复用刚落地的已读回执链（直连逐条 READ／协作 READ_NOTICE），盯＝"对这条消息的已读事件订阅提醒"。入口＝气泡右键/长按菜单「盯住本消息」；对端已读（receipt=read）的消息入口置灰——已读无需盯【已代决】
    2. **触发时机＝已读即提醒**：READ 到达落 `receipt=read` 的同时，若该消息在本端盯住集合 → 系统托盘通知＋状态条一行"对方已读你盯住的消息（预览文本）"＋会话列表该会话高亮。加一条**未读超时提醒**：盯后 30 分钟仍未读 → 托盘提醒一次"盯住的消息仍未读"（只一次，不循环轰炸）【已代决，间隔可调】
    3. **通知范围＝只给盯的人，对方无感**：轻量自用跟进，不向对端发送任何"被盯"信号，不升级成催促工具【已代决；若想要钉钉 DING 式对方侧强提醒（对端弹窗/角标），**待用户拍板**——那是对端新帧型＋开关，另立一单】【已代决：不做 DING 式，按 docs/review/2026-10-30-decisions.md 执行（2026-10-30）】
    4. **解除条件三通道**：①已读自动解（触发提醒即解，盯与已读天然同生命周期）；②手动解（菜单「取消盯」）；③超时解（默认 24h，防僵尸盯，解除不通知）【已代决，时长可调】
    5. **与已读状态的关系＝严格寄生**：盯不新增回传路径、不改 receipt 语义；READ 已到达的迟到盯创建时立即检查 receipt，已 read 则提示"已读"并拒绝创建。乱序鲁棒性继承已读链的只升不降【已代决】
    6. **存储＝本地库持久化**：新表 `watched_messages`（键与 receipt 同口径：直连 `(to_id, seq)`／协作 `msg_id`，加创建时间做超时判定），重启后盯仍有效，READ 到达时照常触发【已代决】
    7. **视觉＝沿用现有元信息语言**：被盯气泡时间戳旁一个小眼睛字符图标（text_muted 灰，与 ✓/✓✓ 同行同色），不新造图标体系；会话列表高亮复用未读高亮样式【已代决】
    8. 范围外：盯"人"（对方上线即提醒）依赖在线状态机制，本单不做【待用户拍板要不要，要则另立单】【已代决：不立项，按 docs/review/2026-10-30-decisions.md 执行（2026-10-30）】
  - **修订（实现单·用户 2026-10-14 定稿，按此实现）**：②触发＝**未读超阈值（默认 10 分钟，QSettings `watch/remind_minutes` 可配、sweep 现读即时生效）才提醒**——对方一打开就提醒是"已读通知"不是"盯"，已读改为**静默自动解除**（摘 ◉、无提醒文案、无高亮）；④解除三通道口径不变（已读静默解复用已读水位/逐条 READ 判定，不新造状态源）＋手动解＋超时解（`watch/expire_hours` 可配）；⑥存储仍走 `watched_messages` 独立小表（盯行有独立生命周期字段 created_ms/reminded 与三通道解除删除，不塞 messages 台账；键与回执同口径）；⑦入口＝气泡右键（长按后续）＋已盯 ◉ 视觉＋**任务菜单「盯列表…」**看到"我在盯哪些"并逐条取消
  - 证据：修复＋功能 `2c1cd18`（另 `a8c1471` 顺带修重启后直连 seq 归零重发、双端 UNIQUE 撞行静默丢消息）。①盯创建/已读拒绝：Xvfb 双实例双库实测 /tmp/wt_shots/69_item_zoom.png（已读行菜单「盯住本消息」置灰、点击无效盯表仍 0）＋ 84_menu6.png/85_status（未读行右键点「盯住本消息」→ 盯行落库＋meta 行长 ◉）——右键取键改走 cursorForPosition.charFormat（Qt anchorAt 对嵌套表气泡锚命中区空间错位，探针实录字形区全空）。②已读静默解：87_watch.png（B 打开会话即读 → ✓✓ 出现、◉ 消失、盯表清零，状态条仅既有"对方已读 ✓✓"回执文案、无盯提醒）。③未读超阈值提醒：A 配 remind_minutes=1 实测 93_status.png（"盯住的消息仍未读：盯未读提醒腿"）＋ reminded=1 只一次（后续 sweep 不复燃）；96_watchlist.png（任务→盯列表…：条目"直连 · coding · 盯未读提醒腿 · 已盯 N 分钟"带提醒高亮底色＋取消盯按钮）。④重启持久：98_A_reopen.png（重启后历史重载 ◉ 重挂、reminded 不重置、sweep 不误报）。⑤全量 ctest 84/84 绿（test_watch_reminder 12 腿：创建/UPSERT/列表快照取消/已读拒绝/静默解幂等/协作 c: 键/手动解/阈值边界 9↔11 分钟/阈值可配/24h 过期只清目标行/重启装载不误报）

## 待办

- [x] docs 根目录双语配对（2026-10-16）：审计报告补英文对应件 docs/audit-doc-consistency.md（逐条真译互链）；评审报告（1204 行）按红线出摘要级英文版 docs/plan-review-report-v10.0.md（顶部标注摘要级＋中文原文为准，互链）。
- [x] 文档英文化缺口（2026-10-16 登记，同日完成）：下列中文文档全部补上英文版＋双向语言切换器——
  - 设计稿 `docs/zh/design/` 23 篇：`IP与办公位置显示.md`、`OIDC身份认证接入设计.md`、`一级菜单管理.md`、`个人任务清单与外部工具接入.md`、`信箱.md`、`办公室位置图.md`、`品牌物料.md`、`审批与日报周报.md`、`建群主题与群记录导出.md`、`文件存储与外网单向传输.md`、`机器人平台.md`、`权限模型.md`、`模型网关.md`、`消息标识与归档去重.md`、`群内智能助手.md`、`群工具三件.md`、`群工具框架.md`、`群服务器工具.md`、`群组知识共享.md`、`远程协助.md`、`group-remote-access.md`（英文文件名但正文为中文）、`settings-consolidation.md`（英文文件名但正文为中文）、`knowledge-deposition-loop.md`（英文文件名但正文为中文）（`基础平台化改造计划（身份-组织-授权-归档）.md` 未迁移，仍在 `docs/design/`）
  - 文档站 `docs/src/`：首页 `index.md` ＋ 指南 19 篇（`product`／`prototypes`／`requirements`／`roadmap`／`decisions`／`report`／`compliance`／`authorization`／`feiq-compat`／`file-storage`／`backup-restore`／`wan-drill`／`notify`／`settings`／`crash-reporting`／`platform-adapter`／`delivery-matrix`／`av-collab`／`development`）；`.vitepress/config.mts` 仅 `lang: 'zh-CN'`，无 `locales` 配置
  - 完成说明：设计稿 23 篇各补英文对应件（21 个新英文文件名；`group-remote-access.en.md`／`settings-consolidation.en.md` 按 `.en.md` 约定），指南 19 篇各补 `.en.md`，首页补 `index.en.md`；43 对文件首行切换器互链（脚本校验零断链）；`pnpm docs:build`（pnpm 10，CI 钉版）通过。登记下轮的两项缺口（`locales` 双语路由配置、英文版内部链接指向中文原文件）已于下条条目完成。
- [x] 文档站双语路由 `locales`（2026-10-16 首版 root=中文／en=`/en/`；后 7fe568f 反转为 root=英文／zh=`/zh/`，中文页平移 `src/zh/` 树）：中英各一套 nav/sidebar/主题文案，页首切换器绝对路径互链。
  - 证据：`vitepress build src`（vitepress 1.6.4，`docs/package.json` 钉版，等价 CI `pnpm docs:build`；本机无 pnpm 故直接调 `docs/node_modules/.bin/vitepress`）build complete in 15.73s，产出英文页 20 张于 `/memex/en/**` ＋中文页 20 张＋`404.html`，旧 `*.en.html` 残留 0；**零死链**（`ignoreDeadLinks` 默认开启，断链即 build 失败）＝内链改写全量校验通过；`<html lang>` 分别为 `zh-CN`／`en`，translations 切换菜单已渲染；20 对双语互链脚本校验 20/20 一致且目标文件全部命中。

## 2026-10-19 深度源码审核第一批（A0）

- 记录：[docs/review/audit-batch-a0-2026-10-19.md](docs/review/audit-batch-a0-2026-10-19.md)。已同步 `origin/main`；清点 `git ls-files` 共 654 个 tracked 文件并建立模块审计矩阵。A0.4–A0.8 的执行规则已按本批证据收口；A0.1–A0.3 保持进行中，因尚未逐文件阅读、逐条核对 45 个未勾选框及完成所有业务链路的失败/重试/重启检查。
- 当前源码证据仍支持队列中的 P0-1/2/3/4 与 P1-1/4/6 风险，分别涉及协作态 TLS、落库后 ACK、归档/离线队列失败语义、文件覆盖、TOFU 首信任、帧累计缓冲和 Admin CSRF/session；需按原条目实施及测试，不重复登记、不在本批宣称修复。未在本批验证 Windows/macOS/UOS/麒麟/OHOS 或真实公网部署。

## 原型符合度（来源=用户 2026-10-24 令；验收＝与 prototypes/xxx.html 逐屏比对一致(控件/布局/文案/间距)）

台账：`docs/design/prototype-conformance.md`（36 张原型 → C++/Kotlin 界面，含留痕铁律与未入型清单）。

### 桌面 · 主窗口与列表面

- [x] 与 prototypes/desktop-chat.html 逐屏比对一致(控件/布局/文案/间距)（afa99fd，84/84）
- [x] 与 prototypes/desktop-collab.html 逐屏比对一致(控件/布局/文案/间距)（cceec84，84/84）
- [x] 与 prototypes/desktop-direct.html 逐屏比对一致(控件/布局/文案/间距)（未登录直连列表态）（d52bfc2，84/84）
- [x] 与 prototypes/desktop-direct-chat.html 逐屏比对一致(控件/布局/文案/间距)（直连会话展开态）（128c3ec，84/84）
- [x] 与 prototypes/desktop-friends.html 逐屏比对一致(控件/布局/文案/间距)（d94d616，84/84）
- [x] 与 prototypes/desktop-group.html 逐屏比对一致(控件/布局/文案/间距)（0148ddc，84/84）
- [x] 与 prototypes/desktop-files.html 逐屏比对一致(控件/布局/文案/间距)（937ba5d，84/84）
- [x] 与 prototypes/desktop-org.html 逐屏比对一致(控件/布局/文案/间距)（6ef8efb，84/84）
- [x] 与 prototypes/desktop-search.html 逐屏比对一致(控件/布局/文案/间距)（34944f9，85/85）
- [x] 与 prototypes/main-empty.html 逐屏比对一致(控件/布局/文案/间距)（c738619，85/85）

### 桌面 · 对话框（已实现面，按原型收口偏差）

- [x] 与 prototypes/desktop-tasks.html 逐屏比对一致(控件/布局/文案/间距)（e0b397e，85/85）
- [x] 与 prototypes/desktop-approval.html 逐屏比对一致(控件/布局/文案/间距)（ea50732；走查步骤见 prototype-conformance 台账）
- [x] 与 prototypes/desktop-report.html 逐屏比对一致(控件/布局/文案/间距)（ea50732；走查步骤见 prototype-conformance 台账）
- [x] 与 prototypes/desktop-group-tools.html 逐屏比对一致(控件/布局/文案/间距)（c2825a4，85/85）
- [x] 与 prototypes/desktop-group-memo.html 逐屏比对一致(控件/布局/文案/间距)（ea50732；走查步骤见 prototype-conformance 台账）
- [x] 与 prototypes/desktop-group-vault.html 逐屏比对一致(控件/布局/文案/间距)（280c27b，85/85）
- [x] 与 prototypes/desktop-group-ci.html 逐屏比对一致(控件/布局/文案/间距)（8ed9265，85/85）
- [x] 与 prototypes/desktop-group-pack.html 逐屏比对一致(控件/布局/文案/间距)（184bae2，85/85）
- [x] 与 prototypes/desktop-group-servers.html 逐屏比对一致(控件/布局/文案/间距)（1962b41，85/85）
- [x] 与 prototypes/desktop-group-record.html 逐屏比对一致(控件/布局/文案/间距)（32b439d，85/85；导出窗内嵌主窗无测试驱动腿，静态验收口径收口，无实况截图）
- [x] 与 prototypes/desktop-assist.html 逐屏比对一致(控件/布局/文案/间距)（d10c565，85/85）
- [x] 与 prototypes/desktop-office-map.html 逐屏比对一致(控件/布局/文案/间距)（5fc5dd2，85/85）
- [x] 与 prototypes/desktop-audit.html 逐屏比对一致(控件/布局/文案/间距)（ea50732；走查步骤见 prototype-conformance 台账）
- [x] 与 prototypes/desktop-file-assistant.html 逐屏比对一致(控件/布局/文案/间距)（ea50732；走查步骤见 prototype-conformance 台账）

### 桌面 · 设置页

- [x] 与 prototypes/settings-general.html 逐屏比对一致(控件/布局/文案/间距)（803a188，86/86）
- [x] 与 prototypes/settings-account.html 逐屏比对一致(控件/布局/文案/间距)（7881b64，86/86）
- [x] 与 prototypes/settings-message.html 逐屏比对一致(控件/布局/文案/间距)（611545f，86/86）
- [x] 与 prototypes/settings-privacy.html 逐屏比对一致(控件/布局/文案/间距)（f2d01cb，86/86）
- [x] 与 prototypes/settings-advanced.html 逐屏比对一致(控件/布局/文案/间距)（557ee98，86/86）

### 邮箱（未实现面，先建后比）

- [x] 与 prototypes/desktop-mailbox.html 逐屏比对一致(控件/布局/文案/间距)（0428641）
- [x] 与 prototypes/mobile-mailbox.html 逐屏比对一致(控件/布局/文案/间距)（bb07805）

### 移动端

- [x] 与 prototypes/mobile-chat.html 逐屏比对一致(控件/布局/文案/间距)（c75bb34）
- [x] 与 prototypes/mobile-init.html 逐屏比对一致(控件/布局/文案/间距)（9fa96d6；两处偏离如实记录：地址不加 https:// 前缀、R18 守卫同义改述）
- [x] 与 prototypes/mobile-me.html 逐屏比对一致(控件/布局/文案/间距)（d77bd08，4/4）
- [x] 与 prototypes/mobile-sessions.html 逐屏比对一致(控件/布局/文案/间距)（1016292）
- [x] 与 prototypes/mobile-tasks.html 逐屏比对一致(控件/布局/文案/间距)（18a72cf）

- [x] **UI-AUDIT · P2 · 界面审核(impeccable 流程)**:原生桌面界面此前不在 web 界面审核范围,补审——按 impeccable 审计(层级/排版/对比度 a11y/布局/边界态),报告+截图入 docs/review/,坏损当场修。
  完成=2026-11-02。Windows Server 2022 实机(openclaw)跑真实二进制,亮/暗双主题×未发现设备/未登录/320px 窄窗边界态取证,截图 4 张入 `docs/review/ui-audit-native-2026-11-02/`,报告 `docs/review/2026-11-02-ui-audit-native.md`(提交 2900bb6)。层级/排版/布局/边界态无坏损;对比度 a11y 坏损 2 项当场修:亮 text_muted #7d7169→#6e6256(0e4c782,全部承载面 ≥4.76:1,test_theme 断言 3.0→4.5 并新增 brand_tint 腿)、亮 brand_text #a05a26→#9c5220(b286843,选中行 4.24→4.64:1,断言同步收紧);on_brand 3.44:1 达 AA-large/1.4.11 不达正文 AA,品牌决策记录不改;暗色全套令牌实测全过。

- [x] **DOC-GIF · P2 · 文档 · 配置开关效果动态图(每个开关 off→on 对比+GIF)**
  - 交付:枚举本仓全部「开启后有效果」的开关/配置项;自动流水线生成证据——GUI 类用 @vscode/test-electron 或应用截图(off 一张/on 一张+切换过程录屏),CLI 类用终端录屏(asciinema→GIF 或 ffmpeg);ffmpeg 缝合动态 GIF。
  - 文档:docs「配置效果」页(双语)逐开关嵌入:说明+off 图+on 图+GIF。
  - 验收:清单内每个开关都有 off/on+GIF;流水线可重跑(配置变更随时再生成);兼作配置效果回归测试。
  - 参考:kode todo C-24 同款流水线模式(2026-11-01 用户令全舰队推广)。
  - 完成=提交 940687a（test_settings_window ⑨ 块产 config-effect-* off/on＋scripts/docs_gif.sh 可重跑流水线）＋7f6774d（docs/guide 双语 config-effects 页＋gifs/*.gif 资产）。清单：主题/新消息通知/提示音/免打扰/网段黑名单（GUI 类，设置窗抓图）＋serve --uplink-port（CLI 类，真实输出渲染）；每开关 off/on 像素差异断言（AE>0）＋ffmpeg xfade GIF；docs build 通过。

## 2026-11-01 全仓代码深审 backlog（来源=2026-11-01 代码深审；P2/P3 记 todo，P0/P1 无）

- [x] **CR-2 · P2 · 服务端分页参数溢出**:`limit`/`offset` 仅做数字门（`find_first_not_of("0123456789")==npos`）未做长度夹取——`std::atoi` 对 ≥20 位数字串是 UB（glibc strtol 饱和到 LONG_MAX，int 回绕为 -1），`LIMIT -1` 在 SQLite 意为**无限制**，分页静默失效并整表物化进 vector。证据：server/src/files_server.cpp:1405/3778/4141/4245（四处分页 handler）→ server/src/store.cpp list_uplink_files(:6956)/list_memos(:7108)/list_group_memos(:7295) 直接 `sqlite3_bind_int(LIMIT/OFFSET)`。影响：仅认证方、限本人/本群作用域；修复方向=数字长度夹取（>9 位拒绝）或 `std::stol` try＋上限（如 ≤1000）。 完成=提交 3f338ea（safe_int_param 全 8 站替换＋单测＋HTTP 回归腿；串行 ctest 88/88 绿）
- [x] **CR-3 · P3 · 服务端 compose 生成 `system()` 未引号**:`std::system()` 三处（server/src/storage.cpp:350,355,364）以字符串拼接 compose 命令，`compose_path`/endpoint/bucket 未引号——操作员 CLI 输入（非网络），含空格/元字符会出错；纵深防御项。修复方向=引号/转义或 argv 形式 spawn。 完成=提交 12b9c74（shell_quote 三处 system()；单测 6 例＋真容器 up/down 恶毒路径 PASS——路径含空格/单引号/`$()`/反引号）
- [x] **CR-4 · P3 · 对象存储默认凭据**:compose 生成器默认 `minioadmin/minioadmin`（server/src/storage.hpp:115-116 默认实参、main.cpp:2942 CLI 回退）；storage.hpp:112 注明「部署时须改」且 CLI 提供改口令，但无强制。修复方向=生成时若仍为默认则大声警告／随机生成并一次性打印。 完成=提交 857b482（write_compose_file＋CLI 大声警告；单测含 stderr 捕获断言警告触发，CLI 实测默认告警/强凭据静默）

## 源码分层分析 2026-11-07

## 2026-11-08 覆盖率验收（Codecov gcovr 口径）

- 最终复核：全量 CTest **89/89 绿**；`files_client` 在残留端口的一次并发运行中失败，单独重跑通过，与 `server_cli` 组合重跑也通过。最终 Cobertura 为 **85.06%**（51,353 / 60,370 行），生产源码为 **81.00%**（32,441 / 40,049 行）。
- [x] **COV-98 · P1 · C++ 行覆盖率 98%**：按 CI 同口径构建并运行全量 CTest（88/88 绿），`gcovr` 排除 `third_party/**`、`vcpkg_installed*/**`、`docs/**`、`build*/**`、`**/tests/**` 后实测 **85.06%**（51,353 / 60,370 行）。排除生成代码后再分母拆分：生产源码 **81.00%**（32,441 / 40,049 行），测试代码 93.07%；Cobertura XML 实际未把 MOC / protobuf / qrc 当作 class 计入，因此“排除生成代码”后的 Codecov 口径仍受 Qt 事件循环 / Qt 对话框 / AWS S3 SDK / 容器集成 / 进程入口等外部 I/O 代码主导。缺口集中在 `client/app/main_window.cpp`（1,808 行未覆盖）、`server/src/main.cpp`（1,133 行）、`server/src/files_server.cpp`（877 行）、`server/src/store.cpp`（409 行）、`client/core/local_store.cpp`（260 行）、`client/app/group_vault_dialog.cpp`（250 行）、`client/app/screenshot_tool.cpp`（226 行）、`client/engine/collab/files_client.cpp`（201 行）、`server/src/storage.cpp`（199 行，AWS S3 客户端封装）。`server/src/storage.cpp` 的真实 S3 全接口往返已由 `test_s3_e2e` 覆盖，但该测试默认跳过（依赖 Docker / RustFS 容器），CI 不把容器化外呼当常跑单元测试；`main.cpp` 的服务装配和 Qt 主窗口的消息/绘图/焦点事件循环也不适合为凑数字启动真实 X11、外部 LDAP/S3 或无限循环。本次新增 `server/tests/test_server_cli.cpp` 覆盖此前库级测试未触达的管理 CLI（身份绑定、常用联系人、跨态会话、坏参数、存储编排），把 `server/src/main.cpp` 从 44.45% 提升到 48.71%，全库从 84.89% 提升到 85.06%。98% 在“不修改生产行为、不写无意义测试、不在 CI 引入真实外部容器”的约束下不可达成；已提高到上述数字并如实记录。
  完成=2026-11-08~11-12 三批复查后终值：生产 **82.93%**（33,253/40,098）、全库 **86.54%**（53,389/61,694）、测试 93.24%（ddbbd5d/6918546/a02c48a＋此前批次，明细见下方复查条目）；98% 不可达成结论成立（逐文件排除理由见 GUI 层不入测理由清单）；复核命令与报告路径=`scripts/coverage_report.sh`＋`build-ci/coverage.{xml,summary.txt}`（2026-11-14 重跑与终值逐字一致）。
- **2026-11-10 复查（COV-98 续）**：再补三批真实测试（不改生产行为、只加测试）——① `client/tests/test_local_store.cpp`（LocalStore 全 API 验收，commit d4b248d）；② `server/tests/test_files_api.cpp` 扩 audit 上下文/撤回事件/导出＋信箱未读（commit 02fe6f1）；③ `client/app/tests/test_window_layout.cpp` 增截图快捷键设置腿（shortcut_settings 从 0/42 升到 39/42，commit c327cf8）。每批全量 CTest 串行验证全绿（90/90；批 3 首跑 task_dialog/report_dialog 两例 8s 连接等待在 loadavg 59 下超时，隔离重跑通过，确认是并发负载假红非回归）。最终 Cobertura **85.74%**（52,077 / 60,736 行），生产源码 **81.92%**（32,824 / 40,067 行），测试代码 **93.15%**（19,253 / 20,669）。主要剩余缺口：`main_window.cpp` 1,804 行（Qt 消息/绘图/焦点事件循环，离屏不渲染）、`main.cpp` 1,133 行（服务装配，需真实 X11/LDAP/S3）、`files_server.cpp` 732、`store.cpp` 337、`group_vault_dialog.cpp` 250、`screenshot_tool.cpp` 228、`files_client.cpp` 201、`storage.cpp` 199（AWS S3 封装，`test_s3_e2e` 依赖 Docker/RustFS 容器默认跳过）、`ldap.cpp` 173（真 LDAP 外呼）、`local_store.cpp` 150、`file_transfer.cpp` 146、`collab_engine.cpp` 133；`crop_dialog.cpp` 的 paintEvent/鼠标/滚轮处理约 45 行需合成事件模拟（QTest 离屏易碎），按“不写易碎测试”纪律不入测。新发现生产缺陷（只上报不修，因“不改生产行为”）：`local_store` `ensure_schema()` 未建 `helper_records`/`scan_results` 两表且 `mark_helper_deleted` prepare 后漏 bind；`set_scan_whitelist` 存 QByteArray 而 `get_scan_whitelist` 走 `QVariant::toJsonDocument()` 在 Qt6 恒返回 null（读写往返断裂）。**98% 在“不修改生产行为、不写无意义测试、不写易碎测试、不在 CI 引入真实外部容器/进程装配”约束下仍不可达成**；已提高到 81.92%（生产）/ 85.74%（全库）并如实记录，缺口清单见上。
- **2026-11-12 复查（COV-98 续，LAY-003 拆分后口径）**：补一批真实负路径验收 `server/tests/test_files_negative.cpp`（91 个测试，不改生产行为、只加测试）——群互动（投票坏 JSON/缺字段/选项越界/位集越界/幽灵 404/重复投票=改票 UPSERT 语义/到点惰性截止 409/截止权限链 403→200→409；接龙格式段数门/幽灵 404/截止后 409；群任务幽灵负责人 404/认领抢占 409/完成权限 403→200→复完成 409）、群工具（config 参数门/管理闸 403、CI 触发白名单 403）、群服务器（enroll 管理闸 403、heartbeat 令牌 401、短票 request 协议门/幽灵 404、redeem 坏票 401/重放 409、close 幽灵 409）。dev 全量 ctest **91/91** 绿；ci 口径两轮全量在宿主外部高负载（loadavg 峰值 33.5）下各翻 `collab_resend`/`task_dialog`/`settings_window`（8s wait_until/超时），三例隔离复跑全绿（5.6s/14.0s/44.1s，对比全量时 18.2/37.0/91.4s），同 2026-11-10 记录的负载假红模式非回归。gcovr CI 同口径（filter common/server/client，exclude third_party/vcpkg/tests；剔除已删源文件的陈旧 gcda——CI 干净 runner 天然无此项）：全库 **85.95%**（52,400 / 60,968 行），生产源码 **82.16%**（32,928 / 40,079 行），测试代码 **93.22%**（19,472 / 20,889）。`files_server/` 拆分模块（LAY-003 后新口径）：interact 79.5%→**90.2%**（未覆盖 104→50 行）、servers 82.3%→**92.7%**（51→21）、tools 87.0%→**88.5%**（86→76）。剩余缺口首十不变：`main.cpp` 1,133（服务装配）、`main_window/groups.cpp` 597（24.2%）、`group_vault_dialog.cpp` 250、`screenshot_tool.cpp` 228、`main_window/lifecycle.cpp` 224、`files_client.cpp` 201、`storage.cpp` 199（8.3%，AWS S3 容器外呼）、`ldap.cpp` 173（真 LDAP）、`main_window/dialogs.cpp` 171（12.3%）、`local_store.cpp` 150——不可测理由沿用上条（外部 I/O/Qt 事件循环/进程装配）。**98% 在同约束下仍不可达成**；已提高到 82.16%（生产）/ 85.95%（全库）并如实记录。
- **2026-11-12 复查（COV-98 续，第二批：存储/任务引擎/服务入口）**：三批真实测试（不改生产行为，只加测试与机械抽取），逐批单 commit：
  1. `server/tests/test_storage_mock.cpp`（commit ddbbd5d）：自起最小 S3 mock HTTP 服务（asio 同步 TCP 桩，内存对象表），AWS SDK 走真实 SigV4/HTTP 路径打 `127.0.0.1`（endpointOverride＋path-style，mock 不校验签名）——覆盖 `S3Storage` 接口全部 11 个方法的成功与错误腿：桶引导幂等（HeadBucket 404→CreateBucket→200）、put/get 往返、对象 404／500 错误腿、ListObjectsV2 前缀与翻页（IsTruncated+continuation token）与 max_keys 截断、分片上传全流程（initiate/two parts/complete/abort/坏 uploadId 404）、HeadObject（size/ETag/ghost 404）、DeleteObjects 批量含空表直成功、DeleteObject 腿、PresignGet/Put URL，以及 `RustFSCompose::generate_compose` 文案／`write_compose_file` 落盘／出厂默认凭据告警。docker `compose up/down` 是外部进程依赖（CI 无 docker）不入测。**`server/src/storage.cpp` 8.3% → 87.1%**（189/217 行）。排障纪实：SDK PutObject 用 `expect: 100-continue`＋aws-chunked 双帧；桩发 100 响应时 `asio::buffer("字面量")` 会连结尾 `\0` 一并发出（26 字节），curl 收到 NUL 尾巴即头解析中止、body 永不发送（症状＝PUT 三次重试全为「头→EOF」）——改 `asio::buffer(std::string)` 后全通；另修 mock `reply()` 对 HeadObject 重复追加 Content-Length。
  2. `client/engine/task/tests/test_task_http.cpp`（commit 6918546）：真 `QNetworkAccessManager` × `QTcpServer` 本地桩（不打外网），覆盖 `QtNetworkTaskHttp` GET/POST/PUT/PATCH 四动词分派（PATCH 走 `sendCustomRequest` 腿）、自定义头透传、请求体到达、200 回调三元组、网络错腿（拒连 status=0 带文案）。**`client/engine/task/task_http.cpp` 0% → 95.5%**（21/22 行）。
  3. `server/src/serve_args.{hpp,cpp}` ＋ `server/tests/test_serve_args.cpp`（commit a02c48a）：把 `main.cpp` `cmd_serve` 的 150 行旗标解析循环＋S3/LDAP env 兜底段**机械搬移**为 `parse_serve_args(argc, argv, ServeArgs&)`（文案/退出码/默认值逐字保留，main 只留装配），单测直打 30+ 腿——默认值、五类端口界（0/负/越界→rc2，非数字 atoi→0 接受为关闭）、uplink 防护参数（黑/白名单整表替换与空串清空、max-mb 换算与负值拒、二次口令）、S3 旗标与 env 兜底（旗标恒赢）、LDAP 全参数面与组→角色映射（旗标与 env 逗号分隔多组、三种坏形态 rc2）。**`serve_args.cpp` 98.2%**（166/169），`server/src/main.cpp` 48.7% → **50.6%**（未覆盖 1,133 → 1,017 行）；测试同时固化原版行为：`--ldap-memberof-attr` 的 env 兜底因默认值 `memberOf` 非空而恒不生效、`--uplink-port abc` 静默为关闭（均逐字保留，注释记录）。
  - 门禁：dev 全量 CTest 每批串行 **绿**（storage_mock→92/92、task_http→93/93、serve_args→94/94）；ci 口径（build-ci `--coverage`）全量 **94/94 绿**（595.9s）。
  - CI 同口径 gcovr（filter common/server/client，exclude third_party/vcpkg/tests；剔除三处已删源文件的陈旧 gcda：`client/app/main_window.cpp`、`server/src/files_server.cpp`、`server/src/store.cpp`——CI 干净 runner 天然无此项）：全库 **85.95% → 86.54%**（53,389 / 61,694 行），生产源码 **82.16% → 82.93%**（33,253 / 40,098 行），测试代码 93.24%（20,136 / 21,596 行）。
  - GUI 层不入测理由（任务要求逐项列明，不凑数）：`main_window.cpp` 1,804 行（消息槽/绘图/焦点/托盘事件循环，离屏无渲染面）、`main_window/groups.cpp` 597（24.2%，群列表交互与拖拽）、`main_window/dialogs.cpp` 171（12.3%）、`main_window/lifecycle.cpp` 224、`group_vault_dialog.cpp` 250（69.4%）、`screenshot_tool.cpp` 228（57.9%，X11 抓屏/热键）、`avatar.cpp` 112（32.9%，QPainter 裁圆与缓存）、`task_dialog.cpp` 105（89.1%）——均需真实窗口系统/合成输入/离屏渲染断言，QTest 模拟易碎（2026-11-10 已有 `crop_dialog` 同结论），按「不写易碎测试」纪律不入测；`ldap.cpp` 173（71.6%，真 LDAP 外呼）、`file_transfer.cpp` 146、`local_store.cpp` 150、`files_client.cpp` 201、`collab_engine.cpp` 132 同理（外部 I/O 或需进程级装配）。
  - 结论：`codecov.yml` 的 project/patch 状态本就 `target: auto`＋`informational: true`（趋势信号，无硬 98% 门）；98% 在「不改生产行为、不写凑数测试、不引入真实外部容器/窗口系统」约束下不可达成，已把可测缺口按优先级（存储核心→任务引擎→服务入口）压到 82.93% 并如实记录。剩余最大缺口 `server/src/main.cpp` 1,017 行集中在 `cmd_serve` 之后的装配与生命周期（起真实监听、LDAP/S3 连接、信号与线程回收），要再进一步需进程级 e2e 而非单测。
  - 复核（2026-11-14 补，巡检条目「覆盖率声明可复核」落地）：状态=已完成（截至 ca7777f 口径，三批 commit 后无新生产码）；复核命令=`scripts/coverage_report.sh`（gcovr 调用与 `.github/workflows/ci.yml`「Coverage report」步逐字一致＋一道本机卫生步：剔除「源文件已不存在」的陈旧 gcda/gcno——LAY-001/002/003 拆分残留，CI 干净 runner 天然无此项，gcovr 8.x 不剔会把 gcno-only 单元按 0% 计入撑大分母，实测多计 16,839 行）；报告路径=`build-ci/coverage.xml`＋`build-ci/coverage-summary.txt`；本机重跑值 **53,389/61,694=86.54%**（生产 33,253/40,098=82.93%、测试 20,136/21,596=93.24%）与上文记录逐字一致（重跑时剔除陈旧覆盖产物 18 组）。

### 抽象层清单

- 协议层：定义跨端共享线契约，类型编号只增不改（`common/proto/memex.proto:1`）。
- 服务端运行时：解析 CLI/env，装配/关闭可选监听面和后台工作器（`server/src/main.cpp:3093`）。
- 身份、授权与审计层：分流本地/LDAP 判登，统一 default-deny 授权与查阅留痕（`server/src/authz.hpp:40`）。
- 协作面：维护 TCP 长连接、会话路由、在线/互踢、离线队列与归档投递（`server/src/session.hpp:17`）。
- 文件、工具与集成面：承载 HTTP 文件/uplink、对象存储、webhook、模型、助手和任务拉取（`server/src/files_server.hpp:107`）。
- 管理/运维台：独立 Drogon 控制面直连 ServerStore，只暴露同源 `/api/*` 与 SPA（`admin/src/admin_app.cpp:153`）。
- 桌面客户端：组合 Qt UI、直连/协作双引擎和共享本地 SQLite（`client/engine/direct/direct_engine.hpp:38`）。
- 移动客户端：按平台实现仅协作态 transport、路由守卫、UI 壳与偏好存储（`apps/harmony/core/session.ts:63`）。

### 超大文件候选

- [x] LAY-001 [P1] 拆分 server/src/store.cpp（9253 行）——账号、归档、群、任务、文件、集成和审计访问器集中在单文件（file:line：server/src/store.cpp:78）
  证据：4caeb0b；server/src/store/ 20 模块＋common.hpp（schema 1064／account 682／archive 657／assist 347／message 436／org 1127／group 477／task 306／workflow 480／workspace 454／personal 243／integration 456／model 181／file 452／memo 373／vault 336／grouptools 471／taskpull 240／servers 395／polls 438，共 9615 行＝基线 +3.9%，每模块 <1200）；对外 API 不变（store.hpp 未动，`store::` 调用方零改动）；纯代码搬移不改 SQL／返回类型／错误文案，共享小工具 now_ms 收进 store/common.hpp；全量构建绿，拆分后首轮全量 ctest 90/90，后两轮全量在宿主外部高负载（loadavg 52–87）下各翻一个不同 Qt 对话框测试（15s wait_until 超时假红、轮流出现），隔离复跑均绿（1.3–3.9s）。
- [x] LAY-002 [P1] 拆分 client/app/main_window.cpp（8327 行）——主窗、导航、两态连接、托盘和大量对话框入口耦合（file:line：client/app/main_window.cpp:66）
  证据：1f196de；client/app/main_window/ 17 模块＋common.hpp（lifecycle 1145／groups 1056／rail_devices 746／chat_render 742／org_view 712／wire 599／transfers 580／common 491／chat_send 425／collab_mode 327／integration 304／dialogs 296／avatar 257／watch 245／theme 244／chat_input 222／view_switch 166，共 8717 行＝基线 +4.7%，每模块 <1200）；对外 API 不变（main_window.hpp 未动，主程序与 13 个测试目标的源清单由 CMake 变量 MEMEX_MAIN_WINDOW_SRCS 统一供给）；纯代码搬移（拆分脚本逐行非空行等值校验通过），文件头匿名命名空间 helper 区收进 main_window/common.hpp（OrgCardClick 事件过滤类收编为 org_view 模块局部类），≥5 模块共用的 include 统一上提 common.hpp；dev 与 ci 两套构建绿，两套 ctest 均 90/90。
- [x] LAY-003 [P1] 拆分 server/src/files_server.cpp（7100 行）——请求解析、鉴权、内网文件、uplink、群工具、任务与凭据路由同文件（file:line：server/src/files_server.cpp:808）
  证据：e8b904b；server/src/files_server/ 15 模块＋3 内部头（router 442／session 221／tasks 510／approval 459／audit 440／assets 421／assist 338／files 372／memo 489／vault 415／tools 935／interact 675／servers 409／conn 164／server 114，common.hpp 199／impl.hpp 487／conn.hpp 260，共 7350 行＝基线 +3.5%，每模块 <1000）；对外 API 不变（files_server.hpp 未动，server/CMakeLists.txt 源清单直接列出 15 个 .cpp）；纯代码搬移（拆分脚本逐行非空行等值校验通过），文件级私有类 FileConn/FileServer::Impl 定义收进内部头 conn.hpp/impl.hpp、成员函数按路由域类外定义，匿名命名空间小工具 inline 化收进 common.hpp；dev 与 ci 两套构建绿，两套 ctest 均 90/90。

### 目录/分类问题

- `client/core/storage_interface.hpp:33` 与 `client/core/storage_local.hpp:12` 当前未见生产调用，且 `get_quota` 写入而非查询配额（`client/core/storage_local.hpp:111`），应删除或修正后接线。
- `common/include/memex/protocol/frame.hpp:1` 注释仍写“JSON 载荷”，而 `common/proto/memex.proto:1` 明确载荷是 protobuf Envelope。
- `apps/harmony/dist-test/` 是构建产物目录却被纳入源码树，应从版本控制移除。
- `common/cmake_install.cmake:1` 与 `server/cmake_install.cmake:1` 属生成产物，不应跟踪。

## 2026-11-10 本机 E2E 真实起服走查（E2E-LOCAL-001，巡检单）

- [x] E2E-LOCAL-001 [P2] 本机真实起服务器＋客户端协议走查——单测全绿但缺真实启动验证：真起 memex_server 后用最小 Python 协议客户端走通登录/组织架构/在线表/消息往返全链路（file:line：server/tests/e2e_local/memex_e2e_client.py:1）
  证据：76617d6；server/tests/e2e_local/memex_e2e_client.py（零依赖手写 protobuf wire format，字段全照 common/proto/memex.proto＋common/src/frame.cpp，不编造）。实例：`memex_server serve --db /tmp/memex-e2e/… --port 24370 --webhook-port 0`（24360 被本机生产实例占用＝pid 8206 未动，E2E 换口 24370 起服一次成功）。走查 10 步全过：①TCP 连通 ②PING/PONG ③错口令拒（「口令不符」）④e2e_a 登录成功（展示名回带）⑤ORG_QUERY→ORG_DATA 成员 ['e2e_a','e2e_b'] ⑥e2e_b 登录＋PRESENCE_DATA 在线表全 ⑦A→B 文本（ACK 回带服务端 msg_id=1be08bc3…）⑧B 收同文同 id ⑨B ACK→A 收 DELIVER_NOTICE ⑩B→A 反向往返＋送达回执。服务端交叉验证：`logins` 台账 5 条（2 条 bad_password＋3 条 ok，指纹/来源 IP/版本齐）；`messages` 归档 2 条且 msg_id 与客户端收到值逐字一致。文件面未走查（协作协议不载文件字节——FILE_META 直连旁路不经服务端 memex.proto:17；服务端文件面须 --files-port＋S3 配置 main.cpp:71，属 R23 容器 e2e 覆盖范围）。清理：SIGTERM 停服、/tmp/memex-e2e 已删、24370 已释放。回归用法：起服＋建两号后 `python3 server/tests/e2e_local/memex_e2e_client.py --port <口>`。

## Codex 深审发现（2026-11-13，luna profile 近5 commit 审核，1C/8M/15m，待修）

- [x] **COV-98 · P1 · C++ 行覆盖率 98%**：按 CI 同口径构建并运行全量 CTest（88/88 绿），`gcovr` 排除 `third_party/**`、`vcpkg_installed*/**`、`docs/**`、`build*/**`、`**/tests/**` 后实测 **85.06%**（51,353 / 60,370 行）。排除生成代码后再分母拆分：生产源码 **81.00%**（32,441 / 40,049 行），测试代码 93.07%；Cobertura XML 实际未把 MOC / protobuf / qrc 当作 class 计入，因此“排除生成代码”后的 Codecov 口径仍受 Qt 事件循环 / Qt 对话框 / AWS S3 SDK / 容器集成 / 进程入口等外部 I/O 代码主导。缺口集中在 `client/app/main_window.cpp`（1,808 行未覆盖）、`server/src/main.cpp`（1,133 行）、`server/src/files_server.cpp`（877 行）、`server/src/store.cpp`（409 行）、`client/core/local_store.cpp`（260 行）、`client/app/group_vault_dialog.cpp`（250 行）、`client/app/screenshot_tool.cpp`（226 行）、`client/engine/collab/files_client.cpp`（201 行）、`server/src/storage.cpp`（199 行，AWS S3 客户端封装）。`server/src/storage.cpp` 的真实 S3 全接口往返已由 `test_s3_e2e` 覆盖，但该测试默认跳过（依赖 Docker / RustFS 容器），CI 不把容器化外呼当常跑单元测试；`main.cpp` 的服务装配和 Qt 主窗口的消息/绘图/焦点事件循环也不适合为凑数字启动真实 X11、外部 LDAP/S3 或无限循环。本次新增 `server/tests/test_server_cli.cpp` 覆盖此前库级测试未触达的管理 CLI（身份绑定、常用联系人、跨态会话、坏参数、存储编排），把 `server/src/main.cpp` 从 44.45% 提升到 48.71%，全库从 84.89% 提升到 85.06%。98% 在“不修改生产行为、不写无意义测试、不在 CI 引入真实外部容器”的约束下不可达成；已提高到上述数字并如实记录。
  完成=2026-11-08~11-12 三批复查后终值：生产 **82.93%**（33,253/40,098）、全库 **86.54%**（53,389/61,694）、测试 93.24%（ddbbd5d/6918546/a02c48a＋此前批次，明细见下方复查条目）；98% 不可达成结论成立（逐文件排除理由见 GUI 层不入测理由清单）；复核命令与报告路径=`scripts/coverage_report.sh`＋`build-ci/coverage.{xml,summary.txt}`（2026-11-14 重跑与终值逐字一致）。
- [x] LAY-004 [P1] 拆分 admin/src/admin_app.cpp（3961 行）——路由注册、会话、授权、各管理域和健康代理集中（file:line：admin/src/admin_app.cpp:201）
  证据：4494e4e；admin/src/admin_app/ 8 域模块＋common.hpp/cpp＋装配（auth 92／accounts 522／audit_devices 263／notify 500／files_quota 335／groups 947／flows 707／brand_health 368／common.hpp 106＋common.cpp 173＋装配 admin_app.cpp 138，共 4151 行＝基线 +4.8%，每模块 <950）；对外 API 不变（admin_app.hpp 未动，setup/run 签名照旧，admin/CMakeLists.txt 源清单直列 10 个 .cpp）；处理器体逐字搬移，例外清单＝①匿名空间小工具/判权门上提 common（now_ms 收头文件 inline，同 store/common.hpp 口径）②Handler/Guarded 别名收 common.hpp、guarded 定义与 8 个 register_* 入口改用别名 ③处理器 ctx 按值捕获 shared_ptr<AdminContext>——修复 2026-11-14 前次拆分尝试的悬垂捕获段错误（局部量按引用捕获进长命处理器＝UB，common.hpp 有注记；前席的 [MARK] 插桩与 TEMP-ASAN 已剥）。全量 ctest 94/94（build-ci Debug，CI 同口径；原跑 mode_switch/live_shots 两腿 load 50-73 Timeout 假红，隔离复跑绿：live_shots 64s/预算 120）；另删 d2734af 误贴的 LAY 重贴块（todo 未勾数不再双计）。
- [x] LAY-005 [P2] 拆分 server/tests/test_files_api.cpp（3428 行）——按内网文件、uplink、任务、凭据和群工具 API 分套（file:line：server/tests/test_files_api.cpp:1）
  证据：57b34b5；server/tests/files_api/ 8 套件模块＋common.hpp＋main（files 392／group_docs 290／tools 504／cred_servers 426／platform 413／tasks 317／audit_brand 435／assist 629／common.hpp 244＋main 50，共 3700 行＝基线实测 3526 的 +4.93%（标题 3428 为旧值），每模块 <650）；对外不变（同目标 test_files_api、ctest 名 files_api、TIMEOUT 60 照旧，server/CMakeLists.txt 源清单列 9 个 .cpp）；场景体逐字搬移（拆分脚本对非空行 multiset 等值校验，36 行差全为头注释/命名空间包装/inline 前缀/f. 前缀重写），例外清单＝①匿名空间 helper 区上提 common.hpp（自由函数 inline 化，g_failures 改 inline 变量保跨 TU 单例计数）②原 main() 装配收进 Fx 夹具（store/io 值成员、FileServer 经 unique_ptr、gtarget/gid2/idp 标量搬运时 f. 前缀重写）③原 lambda H 改 Fx 成员函数、模块内 auto H 别名④no_cred/bare 两个裸存储 FileServer 移入 Fx 尾部——保原注释「活到 io 停摆之后」的生命周期（作用域内析构＝裸 this 完成回调悬空）。全量 ctest 94/94（build-ci Debug，CI 同口径）。
- [x] LAY-006 [P1] 拆分 server/src/main.cpp（3156 行）——CLI 解析、serve 装配、十多个子命令与诊断混杂（file:line：server/src/main.cpp:3093）
  证据：ad7e6f7；server/src/server_cli/ 9 域模块＋common.hpp＋入口 main.cpp 99 行（serve 293／account 212／messages 221／audit_brand 196／org 520／policy 272／assist 279／services 491／groups_files 346／common.hpp 108，共 3037 行＝基线实测 2949 的 +2.98%（标题 3156 为旧值），每模块 <550）；对外不变（同目标 memex_server、server/CMakeLists.txt 源清单直列 9 个 .cpp，test_server_cli/serve_args 黑盒口径不变）；子命令体逐字搬移（拆分脚本对非空行 multiset 等值校验，6 行差全为头注释/inline 前缀），例外清单＝①parse_time_prefix/local_time/parse_time_arg/cli_operator 四个共享小工具 inline 化收 common.hpp（同 store/common.hpp 口径）②21 个 cmd_* 由匿名空间内部链接改全局声明＋模块定义（签名统一 argc/argv/db_path）③嵌套匿名空间的 assist perms 解析/名单工具随 cmd_assist 原样收进 assist.cpp 保持 internal ④kDefaultDb 与 self_test 留入口文件（仅 main 使用）。全量 ctest 94/94（build-ci Debug，CI 同口径）。
- [x] LAY-007 [P2] 拆分 client/engine/collab/files_client.cpp（1829 行）——会话、上传、下载、备忘录、任务与群文件客户端混杂（file:line：client/engine/collab/files_client.cpp:1）
  证据：05a4e6e；client/engine/collab/files/ 8 域模块＋common.hpp（files 232／vault_ci 272／tools 227／tasks_reports 233／archive_maps 248／group_tools 238／brand_emoji 264／avatar_mailbox 166／common.hpp 21，共 1901 行＝基线 1829 的 +3.94%，每模块 <280）；对外不变（同目标 memex_engine_collab、files_client.hpp 仍是唯一公共头、client/CMakeLists.txt 源清单直列 8 个 .cpp＋1 个头）；成员函数体按 `// —— … ——` 区块逐字搬移（拆分脚本对非空行 multiset 等值校验，56 行差全为头注释/include/命名空间包装/inline 前缀）；例外清单＝①两个超时常量由文件内匿名空间改 common.hpp 内 inline constexpr（多模块共用同一份定义）②files_client.hpp 显式入源清单——AUTOMOC 靠同名 .cpp 才发现 Q_OBJECT 头，拆分后无同名源，不入列则信号 file_deleted 缺 moc 定义（链接期未定义引用，本批实测踩中并已修）。全量 ctest 94/94（build-ci Debug，CI 同口径）。
- [x] LAY-008 [P2] 拆分 admin/www/admin.js（1801 行）——零构建 SPA 的路由、API、表格、表单和文案同文件（file:line：admin/www/admin.js:1）
  证据：5bfc8d0；admin/www/admin/ 共 11 个文件（9 域页模块＋公共面 helpers.js＋入口 admin.js）（accounts 142／policy 110／messages 144／notify 245／tasks 114／files 133／groups 366／flow 286／brand 176／helpers 56＋入口 admin.js 68，共 1840 行＝基线 1801 的 +2.17%，每模块 <370）；对外不变（零构建 vanilla JS 仍无打包器，index.html 按依赖序引 11 个 script：helpers→页模块→admin.js，共享同一经典全局作用域）；14 个 pages 成员按域逐字搬移（拆分脚本对非空行 multiset 等值校验，42 行差全为头注释 10/行/"use strict"×10/Object.assign 注册包装 9×2/注册表字面量改写），例外清单＝①注册表 const pages = {} 留在 helpers.js、各模块 Object.assign(pages, {…}) 汇入（原单对象字面量拆成可变注册表，成员文本零改动）②入口保留 "use strict"③新增 C++ 侧验收腿：test_admin_api leg-18 逐一取回 index.html 引用的 11 个 script（200＋非空）＋helpers 先于入口的顺序断言，负向控制（藏掉目录→8 处 FAIL）证实非空转绿。文档 4 处 file:line 同步改指 admin/www/admin/helpers.js。全量 ctest 94/94（build-ci Debug，CI 同口径）。
- [x] LAY-009 [P2] 拆分 admin/tests/test_admin_api.cpp（1779 行）——按账号、策略、任务、归档和健康接口分套（file:line：admin/tests/test_admin_api.cpp:1）
  证据：737546c；admin/tests/admin_api/ 11 接口域模块＋共性面 common.hpp＋入口（13 个文件：seed 造库 181／auth 登录·角色·账号组织 167／policy 策略·留存 42／archive 检索·导出 48／surface 设备·健康·静态 54／notify 通知·集成 167／files 文件·配额 154／groups 群组管理 352／bizflow 业务流程 274／brand 品牌外观 122／tasks_pull 任务源·任务类型 70／common.hpp 187＋入口 66，共 1884 行＝基线 1779（todo 计）拆分基线 1796（wc 实测）的 +4.90%，每模块 <360）；对外不变（同目标 test_admin_api、同 ctest 名 admin_api，验收腿序逐字不动）；26 条顶层 PHASE 腿按域归 11 个套件函数（体逐字搬移），入口 main 只留造库调用、起服、按原序的 12 个套件调用与登出收尾；main 造库局部量（tmp/db＋10 个种子 ID＋2 个会话cookie）提升为 common.hpp inline 变量——腿模块零改写同名引用（首版腿函数误套匿名空间＝内部链接，链接期未定义引用，实编抓出后全部全局作用域）；匿名空间 helper（CHECK/PHASE/terminate 排障钩子/http/jbody/has_role/test_png/png_bytes）inline 化上提，http 函数局部 static client 借 inline 函数语义保跨 TU 单例，g_failures/g_phase 同改 inline 保单例计数与相位标记；seed_db 改 int 返回（造库失败原样退出码 2，入口判回原退出路径）。拆分脚本带完整性不变量（原文件每行必须落入入口/common/模块切片或显式改写清单）＋逐腿区间花括号配平守卫；非空行 multiset 差 -41/+112 全为结构面（terminate 钩子结构体重排 11、tmp/db 声明改赋值 3、入口造库判 1、12 条套件调用序、12 行模块/共性头注释、47 条前置声明与 inline 全局、13 行 include·pragma 包装、命名空间收拢花括号），零验收腿文本改动；已知口径变化仅 CHECK 失败诊断行的 __FILE__ 由单一文件名变为各模块文件名（排障定位面，非断言语义）。全量 ctest 94（build-ci Debug+coverage，CI 同口径 ctest --preset ci）。
- [x] LAY-010 [P1] 拆分 server/src/store.hpp（1725 行）——所有领域行类型与 ServerStore 访问器声明集中（file:line：server/src/store.hpp:257）
  证据：e9a4699；store.hpp 保持原路径成为伞骨架（头注释＋include＋sqlite3 前置声明＋namespace/class 框架＋私有数据尾逐字保留，其余按位包含 store/ 32 个 .inc 片段：9 个行类型片段（rows_account/rows_message/rows_group/rows_org/rows_policy/rows_visibility/rows_contact/rows_personal/rows_integration，含命名空间作用域）＋23 个类体片段（schema/account/message/archive/assist/org/policy/visibility/integration/model/group/task/workflow/workspace/personal/receipts/file/memo/vault/grouptools/taskpull/servers/polls，按原顺序类体内逐位包含）；每片段带 1 行头注释（无包含卫、勿单独编译）；访问说明符流按拼接顺序保持原语义（account 片段内逐字保留原 359-365 private→public 块）；共 1770 行＝基线 1725 的 +2.61%，每片段 <360；对外不变（同路径同 include 名：store/*.cpp、session/server/ldap/admin 等全部包含方零改动，方法签名与成员布局逐字不动）；拆分脚本带完整性不变量（原文件每行必须恰好落入伞骨架或某片段，重复/遗漏即断言）＋逐片段花括号配平守卫；非空行 multiset 差 -0/+65 全为结构面（32 条按位 include＋32 行片段头注释＋1 行行类型分区注释），零声明/注释/空白改动；类内按位包含保构造序与方法签名逐字不动。全量 ctest 94（build-ci Debug+coverage，CI 同口径 ctest --preset ci）。
- [x] LAY-011 [P2] 拆分 client/tests/test_theme.cpp（1298 行）——主题、设置持久化、多窗口与可访问性断言集中（file:line：client/tests/test_theme.cpp:1）
  证据：e1cf866；client/tests/theme/ 5 场景域模块＋共性面 common.hpp＋入口（6 个文件：tokens 160／default_themes 161／app_pages 278／custom_theme 164／skin_pack 406／common.hpp 110＋入口 62，共 1341 行＝基线 1298 的 +3.31%，每模块 <410）；对外不变（同目标 test_theme、同 ctest 名 theme）；12 个场景套件体逐字搬移并保持全局作用域定义（首版误套匿名命名空间→内部链接→main 调用点链接期未定义引用，实编抓出后改为仅 skin_pack 两个 zip helper 保留文件局部匿名空间）；匿名空间共性面（g_failures/CHECK/6 个对比度·QSS helper）上提 common.hpp，g_failures 改 inline 变量保跨 TU 单例计数、helper 函数 inline 化；入口保留验收头注释＋main（QSettings 重定向与套件调用序逐字不动）；拆分脚本带完整性不变量（原文件每行必须落入入口/common/模块切片，未覆盖行仅允许空白与原命名空间花括号）＋逐模块命名空间配平守卫；非空行 multiset 差 -8/+34 全为结构面（6 个定义行加 inline 前缀／12 条前置声明／7 行头注释／7 行 include·pragma 包装／2 个命名空间收拢花括号改写），零场景体文本改动。全量 ctest 94（build-ci Debug+coverage，CI 同口径 ctest --preset ci）。
- [x] LAY-012 [P2] 拆分 client/app/task_dialog.cpp（1286 行）——任务列表、看板、筛选、提醒和创建对话框同文件（file:line：client/app/task_dialog.cpp:54）
  证据：518b85f；client/app/task_dialog/ 4 域模块＋共性面 common.hpp＋入口（6 个文件：entry 623＝头部 include 块与匿名空间 kPollMs 原地＋ctor/build_ui/dtor（53-622）逐字；view 198＝R27-1 日历视图与录入接线（624-816）；kanban 184＝R27-6 看板＋R27-7 领导视角＋refresh（818-996）；providers 160＝R27-3 拉取接线 store→live provider→外部列表＋到期待办（997-1151）；populate 137＝populate/状态行/计数（1153-1284）；common.hpp 47，共 1349 行＝基线 1286 的 +4.90%，每模块 <360）；对外不变（同 API task_dialog.hpp 零改动——方法声明原地不动，AUTOMOC 不受影响：同名 task_dialog.cpp 仍在；同目标/同 ctest 名）；CMake 新增 MEMEX_TASK_DIALOG_SRCS 共享清单，主程序＋14 个测试目标共 15 处源码引用统一替换（照 LAY-002 main_window 先例）；common.hpp 的 6 个 app 局部头带 ../ 前缀改写（模块目录深一层后引用方目录解析不可达；engine/… 仍走 -I client/ 原样）；拆分脚本带完整性不变量（原文件每行必须恰好落入入口/common/模块切片）＋逐切片花括号配平守卫；非空行 multiset 差全为结构面（include 块在 common.hpp 复制 ×2、4 条 #include "common.hpp"、5 对命名空间包装、1 条 pragma、6 行模块头注释、6 行 ../ 前缀改写），零方法体/业务注释改动。全量 ctest 94（build-ci Debug+coverage，CI 同口径 ctest --preset ci）。
- [x] LAY-013 [P2] 拆分 client/engine/collab/collab_engine.cpp（1178 行）——连接生命周期、握手、消息、群、组织和文件判权处理集中（file:line：client/engine/collab/collab_engine.cpp:1）
  证据：1f50016；client/engine/collab/collab_engine/ 5 域模块＋共性面 common.hpp＋入口（7 个文件：entry 150＝头部 include/usings/匿名空间 read_machine_id＋设备指纹/构造析构/心跳参数/attach_store/login/logout（1-149）逐字；outgoing 348＝发出侧 API msg_id_for→recall→组织/常用联系人/签名/群管理/跨态/已读/回执/历史/在线（163-505）；wire 49＝文件判权请求＋send_frame/send_login_frame（506-549）；frames 329＝handle_frame 入站分发（550-873）；inbound 145＝handle_text/notice/ack（874-1013）；connection 170＝心跳/重连/投递超时/补发/teardown/状态文本（1014-1178）；common.hpp 41，共 1232 行＝基线 1179（wc 实测）的 +4.50%，每模块 <360）；对外不变（同 API collab_engine.hpp 零改动，同库 memex_engine_collab 单点挂源——测试目标全走链接零 CMake 改动）；中段匿名空间（150-161）两用者分属 outgoing（derive_msg_id:210）与 frames（kGapSeqBase:841）→提升为 common.hpp 内 memex::client 作用域 inline（C++17 inline 变量/函数，注释逐字保留），entry 匿名空间 read_machine_id 仅入口自用原地保留；common.hpp 引头带 ../ 前缀（模块目录深一层，照 LAY-012 先例）；拆分脚本带完整性不变量（原文件每行恰好落入入口/common 改写清单/模块切片）＋逐切片花括号配平守卫；非空行 multiset 差 -22/+31 全为结构面（include 块在 common 复制 ×2、5 条 #include "common.hpp"、7 对命名空间包装、pragma、协议 using ×2、kGapSeqBase/derive_msg_id 两条 inline 化改写、1 条 ../ 前缀改写、8 行新注释），零方法体/业务注释改动。全量 ctest 94（build-ci Debug+coverage，CI 同口径 ctest --preset ci）。
- [x] LAY-014 [P2] 拆分 client/tests/test_mode_switch.cpp（1170 行）——直连/协作切换、状态持久化与多窗口回归集中（file:line：client/tests/test_mode_switch.cpp:1）
  证据：5ca1a08；client/tests/mode_switch/ 4 腿域模块＋共性面 common.hpp＋入口（6 个文件：entry 90＝文件头注释＋include common＋main 起服/账号造库/直连双实例与主窗与 bob 引擎按原位持有＋8 条腿调用按原序穿插＋收尾逐字；boot_direct 207＝空态引导/引擎级发文件夹/布局腿与查找 3 腿；collab 343＝登录协作·组织·好友·协作会话流 2 腿；msg_cross 203＝消息状态多端/系统集成/跨态/截图 1 腿；fallback_settings 259＝振屏·停服回落·授权链·锁屏设置页 2 腿；common.hpp 115，共 1219 行＝基线 1177（wc 实测；todo 计 1170）的 +3.48%）；对外不变（同目标 test_mode_switch、同 ctest 名 mode_switch，腿序与腿体逐字零改写）；8 条腿函数按需取同名录引用参数（window/peer/da/db/server/run_cli——QApplication 依赖对象仍由入口按原位持有，构造序不动，规避全局 QWidget 先于 QApplication 静态初始化未定义行为）；值类型跨腿态提升 common.hpp inline 全局（tmp/server_bin/srv_db/port/4 个计数与旗标，入口原 decl 行移除、port 行改写 port = free_port()）；匿名空间 CHECK/g_failures/wait_until/free_port/port_listening inline 化上提（__FILE__ 诊断行变 common.hpp 文件名＝排障定位面，断言语义不变）；run_cli lambda 提升 inline 函数（体逐字，读全局 server_bin）；entry include 块/usings 原样复制 common.hpp（入口自身改引 mode_switch/common.hpp）；拆分脚本带完整性不变量＋逐腿花括号配平守卫；非空行 multiset 差 -22/+50 全为结构面（8 对腿声明/定义签名、8 条腿调用、5 条 #include "common.hpp"、8 条 inline 全局、6 条 inline 函数改写、1 处 port 改写、lambda 移除、12 行花括号包装与 pragma/注释），零腿体/业务注释改动。全量 ctest 94（build-ci Debug+coverage，CI 同口径 ctest --preset ci）。
- [x] LAY-015 [P2] 拆分 server/src/session.cpp（1073 行）——帧解析、登录、消息、组织、群、回执和文件判权 handler 同文件（file:line：server/src/session.cpp:154）
  证据：6558936；server/src/session/ 4 域模块＋共性面 common.hpp＋入口（6 个文件：entry 164＝include＋common 引用＋基础面 ctor/kick/send/deliver_frame/do_read/handle_bytes 逐字＋handle_message 头尾与 PING/LOGIN/LOGOUT 臂逐字＋16 域臂单行分发 case v1::X: h_x(msg); break;；login 144＝handle_login/handle_logout 逐字；org_receipts 249＝ORG_QUERY/CROSS_LOG/ACK/READ/RECEIPT_QUERY/MESSAGE_QUERY/PRESENCE_QUERY 7 臂；msg 222＝TEXT/NUDGE/RECALL 3 臂；group 267＝GROUP_CMD/GROUP_QUERY/FAV_QUERY/FAV_CMD/PROFILE_CMD/FILE_AUTHZ 6 臂；common.hpp 80，共 1126 行＝基线 1073 的 +4.94%）；对外不变（同库 memex_server_core、同目标同 ctest 名，handle_message 分发语义不变）；16 域臂提取为 Session::h_* 成员（声明入 session.hpp 类内 private，臂体逐字零改写）；臂出口 break→return 35 处（22 嵌入守卫＋13 独立，行内注释逐字保留），循环内 break 2 处（拉人 for / 已读去重 for）保留 break 语义不变；匿名空间 now_ms/utf8_len、文件域 is_recipient、跨臂共用 archive_and_resolve（h_text/h_nudge 共用）inline 化上提 common.hpp；PING/LOGIN/LOGOUT 臂原样留在入口；拆分脚本带完整性不变量＋逐臂花括号配平＋循环 break 显式豁免表守卫；非空行 multiset 差全为结构面（16 对臂头尾、35 处 break→return、inline 前缀×4、include 复制×2、pragma、ns 包装×6、16 条定义行、5 条模块头注释、分发单行化），零臂体/业务注释改动。全量 ctest 94（build-ci Debug+coverage，CI 同口径 ctest --preset ci）。
- [x] LAY-016 [P2] 拆分 client/app/settings_window.cpp（1051 行）——通用、通知、隐私、高级和任务源设置面板集中（file:line：client/app/settings_window.cpp:1）
  证据：2ca540d；client/app/settings_window/ 5 域模块＋共性面 common.hpp＋入口（7 个文件：entry 129＝文件头注释＋include common＋ctor/build_ui/show_page/showEvent/导航逐字；general 167＝build_general_page＋主题/下载目录/快捷键/自启动读取 4 法逐字；account 158＝build_account_page＋refresh_account_page 逐字；message 248＝build_message_page＋通知读取 10 法逐字；privacy 153＝build_privacy_page 逐字；advanced 152＝build_advanced_page 逐字；common.hpp 80，共 1087 行＝基线 1051 的 +3.43%）；对外不变（同目标 memex_client 与 13 个测试目标、同 ctest 名，方法声明本就在 settings_window.hpp 类内＝零头文件改动）；5 个 build_* 页面构建器与其读取方法按域整函数逐字搬移；匿名空间 4 个控件工厂（page_title_label/page_sub_label/make_group/add_setting_row）inline 化上提 common.hpp（签名加 inline，体逐字）；include 块逐字上提 common.hpp（7 个 app 本地头加 ../ 前缀，Qt 头原样）；CMakeLists 新增 MEMEX_SETTINGS_WINDOW_SRCS 变量喂 memex_client＋13 个测试目标（照 LAY-012 MEMEX_TASK_DIALOG_SRCS 惯例）；拆分脚本带完整性不变量＋逐切片花括号配平守卫；非空行 multiset 差 37 行全为结构面（7 条 ../ 路径改写、5 条 #include "common.hpp"、1 条 pragma、4 条 inline 前缀、匿名空间壳移除、ns 包装×7、6 条模块头注释），零方法体/业务注释改动。全量 ctest 94（build-ci Debug+coverage，CI 同口径 ctest --preset ci）。
- [x] LAY-017 [P2] 拆分 client/app/group_vault_dialog.cpp（1044 行）——密码箱 UI、解锁生命周期、条目表和加密提示同文件（file:line：client/app/group_vault_dialog.cpp:1）
  证据：9bda5c8；client/app/group_vault_dialog/ 3 域模块＋共性面 common.hpp＋入口（5 个文件：entry 620＝include common＋ctor/build_ui 逐字＋状态面 apply_state/set_status/end_edit＋status_text/stream_count/details_text/clipboard_text/audit_count 读取法逐字；lifecycle 206＝connect_to/is_connected/set_group/init_vault/unlock/refresh/change_vault_password/reset_vault/set_acl 逐字；entries 170＝entry_dialog（含头注释）/submit_entry/edit_selected/reveal_selected/copy_selected/delete_selected/open_audit 逐字；crypto 29＝pack_secret/unpack_secret 静态方法逐字；common.hpp 42，共 1067 行＝基线 1044 的 +2.20%）；对外不变（同目标 memex_client 与 14 个测试目标——15 处源列表换 MEMEX_GROUP_VAULT_DIALOG_SRCS 变量、同 ctest 名，方法声明本就在 group_vault_dialog.hpp 类内＝零头文件改动）；匿名空间 kRoleId/kKdfIters inline constexpr 化、fmt_time inline 化上提 common.hpp（原行加 inline 前缀，体逐字）；include 块逐字上提 common.hpp（3 个 app 本地头加 ../ 前缀，Qt 头与 engine 引用原样）；拆分脚本带完整性不变量＋逐切片花括号配平守卫；非空行 multiset 差 25 行全为结构面（2 条 inline constexpr 前缀、1 条 inline 前缀、3 条 ../ 路径改写、3 条 #include "common.hpp"、1 条入口 common include、pragma、匿名壳移除、ns 包装×5、4 条模块头注释），零方法体/业务注释改动。全量 ctest 94（build-ci Debug+coverage，CI 同口径 ctest --preset ci）。
- [x] 为 compose YAML 生成添加严格转义或白名单校验并补恶意值测试（`server/src/storage.cpp:298-330`）——阻止凭据/路径元字符改变容器配置。
  完成=storage.hpp 新增 `yaml_quote()`（YAML 双引号标量转义集：`\\ \" \n \r \t`＋其余控制字符 `\xNN`，返回值自带引号）；`generate_compose` 的 RUSTFS_ACCESS_KEY/RUSTFS_SECRET_KEY 两值与 volumes 行（`yaml_quote(data_dir+":/data")`）全部走转义——凭据/路径带引号/换行/控制字符时仍是单行引号标量，compose 结构不变。测试：test_files_meta＋test_storage_mock 各补恶意值腿（凭据 `ak"\n    privileged: true\n#`→注入行不出现＋行数与良性 compose 相等；data_dir 元字符腿；`\`/tab/CR 转义形态腿）。既有契约腿（`RUSTFS_ACCESS_KEY: "AK"`、`/data:/data` 卷行文案）零改动全绿。门禁：ctest 94/94（335.9s）。commit 10f623d。
- [x] 给 S3 桶引导添加当前凭据所有权/读写探针，仅证明可控制桶时接受 `ALREADY_EXISTS`（`server/src/storage.cpp:62-92`）——避免误接他人桶。
  完成=storage.cpp `create_bucket` 分档：`BUCKET_ALREADY_OWNED_BY_YOU`（服务端已证归属）幂等直过；`BUCKET_ALREADY_EXISTS` 不再无条件当成功——新增私有 `probe_bucket_control()`（当前凭据对桶内 `.memex-bootstrap-probe` 键 put/get(内容比对)/delete 三步往返，全通才算可控），探针不过 stderr 明示「非当前凭据可控的桶，拒绝引导」＋false。测试：test_storage_mock 新增 `create_bucket_mode` 分档注入（0=200/1=OWNED_BY_YOU/2=EXISTS+探针放行/3=EXISTS+探针 403）＋独立 MockS3 实例三腿：mode1 过且 `probe_puts==0`、mode2 过且探针真走到（`probe_puts==1`）、mode3 拒且探针被 403 拦；AWS SDK 真 409+XML Code→错误类型映射顺带入测。门禁：ctest 94/94（256.6s）。commit 20ad2c2。
- [x] 将 `list_objects()` 失败显式传给 `files verify`，失败时一致性核对不得通过（`server/src/storage.cpp:145-152`, `server/src/files_server/server.cpp:87-112`）——消除备份核对假绿。
  完成=带成败通道虚函数 `S3Storage::list_objects_checked(prefix,max_keys,out)`（storage.hpp 内联默认转调 `list_objects` 返 true——四个内存假桩零改动；`S3StorageImpl` 实覆写：翻页中途 `!outcome.IsSuccess()` 返 false 不吞错）；`verify_file_objects` 孤儿核对改走 checked 通道、`FilesVerifyReport.objects_listed` 旗标（false＝孤儿核对残缺）；`memex_server files verify` 见 false 即 stderr 明示「清单不完整…不判通过」＋退出码 1（usage 文案同步）；旧 `list_objects()` 留注释警告核对面禁用。测试：test_files_verify 腿⑦（fail_list→`!objects_listed` 且不出孤儿结论，还原后恢复）＋test_storage_mock（mock `fail_all_lists` 500 腿→`list_objects_checked` 返 false＋空清单；CLI 进程级腿：`files verify` 打真 mock，fail→rc 1＋「不判通过」，恢复→rc 0「一致」控制腿）。门禁：ctest 94/94（243.8s，loadavg≈20）。commit 3a380a7。
- [x] 严格化 `serve_args` 数字/未知/缺值解析并补负值、溢出、`--flag=value`、未知参数测试（`server/src/serve_args.cpp:42-190`）——防止配置拼写错误静默改变端口与安全开关。
  完成=serve_args.cpp 重写解析循环：`parse_int()` 严格十进制（可选负号＋全数字，空串/杂字符/溢出 nullopt——atoi「abc→0/99999999999→回绕」死法堵死）；取值旗标统一 `take()`（内联形态优先，否则吃下一参；尾旗标缺值 rc2——旧口径静默跳过＝端口/开关悄悄走默认）；未知旗标 rc2「未知旗标」、位置参数（非 `--` 开头）rc2、布尔旗标带值 rc2；全旗标支持 `--flag=value` 内联；端口族负值拒绝（旧 `--port -1` 经 uint16_t 回绕成 65535 的死法堵死）；文件头注释同步（「代码逐字保留」口径作废）。测试：test_serve_args `--uplink-port abc` 腿改判 rc2＋新溢出/负值/空串/未知/位置/缺值/布尔带值/内联形态（端口族、s3、max-mb、ldap-group-role、assistant、denylist）全腿。实现期踩两坑已修：while 重构漏推进（无限循环 Timeout）＋take 双推进（值取错位）；修复后门禁 ctest 94/94（300.5s）。commit a3d0794。
- [x] 将 compose 测试临时文件改为唯一临时目录并 RAII 清理（`server/tests/test_storage_mock.cpp:574-583`, `server/tests/test_files_meta.cpp:57-83`）——消除固定 `/tmp` 测试竞态和残留。
  完成=两测试文件各置 `TempDir`（mkdtemp 0700＋pid 后缀＋析构 remove_all RAII；test_storage_mock 用既有 760 引入的同一结构）；test_files_meta 五处固定 `/tmp` 全改（默认凭据 compose、compose 回读、files_meta.db、memos.db、r233 迁移 db——条目面引用的两处 compose 之外，同文件同病的三处 db 一并治）；test_storage_mock compose 落盘腿改 TempDir；冗余 std::remove 摘除（RAII 收口）。门禁：ctest 94/94（245.8s）。commit 00123af。
- [x] 为 S3 wrapper 增加 0 字节 PutObject/UploadPart 回归（`server/tests/test_storage_mock.cpp:476-516`）——覆盖空载荷与签名策略边界。
  完成=test_storage_mock 新增 0 字节载荷腿：空 body `put_object`（aws-chunked 解帧 n==0 分支＋Content-Length: 0 签名策略路径）→ head size==0 → get 回空体（哨兵值覆盖断言）→ 分片链（发起/一空片/合并/abort）全通。门禁：全量 ctest 93/94＋group_vault_dialog 孤红隔离复跑绿（6.2s，loadavg 14——Load flake 实录先例，服务端 delta 与该 Qt 用例无交集）。commit 97a243d。
- [x] 为 `QtNetworkTaskHttp` 增加 context object 提前销毁的回调契约测试（`client/engine/task/tests/test_task_http.cpp:104-205`）——锁定防悬垂语义。
  完成=实现修正＋契约腿双落地。实现（task_http.cpp）：回调连线上下文由 `reply` 改 `this`（实现对象）——原实现头注释声称「QObject 只为回调上下文（对象亡则不回调）」但代码上下文挂 reply＝实现对象亡后回包照达、done 捕获的属主指针悬垂（注释/代码不一致实录）；reply 清理改独立连线（上下文 reply 自身）＝实现对象先亡时 finished 照常 deleteLater 不漏回收。测试（test_task_http.cpp）：桩加 `g_hold` 延迟回包（200ms，上下文 sock）＋新腿「作用域内析构 QtNetworkTaskHttp → 泵 600ms 等回包真实到达 → 断言回调未达＋桩侧请求已收」（旧代码此腿必红：回包 200ms 到达时回调仍连）。门禁：ctest 94/94（259.3s）。commit 49f853e。
- [x] 为 `serve_args` 公共 API 显式文档化 argv 必须为剥离子命令后的口径并补完整 argv 回归腿（`server/src/serve_args.hpp:50-52`）——防止未来调用契约误用。
  完成=serve_args.hpp `parse_serve_args` 声明处补 argv 契约文档（argv[0]＝首个旗标、不带程序名/子命令、裸词按位置参数 rc2 拒、argc=0 合法全默认）＋指向严格解析口径；test_serve_args 契约腿：`run({"memex_server","--port","24370"})==2`（未剥离完整 argv 误用形态锁定）。门禁：全量 ctest 93/94＋collab_resend 孤红隔离复跑绿（4.2s，loadavg 7——同 763 Load flake 先例）。commit 743075d。 
- [x] 将覆盖率复查条目改成显式状态并保存 gcovr 命令/报告路径（`todo.md:686-693`）——使覆盖率声明可复核。
  完成=新增 `scripts/coverage_report.sh`（gcovr 调用与 CI「Coverage report」步逐字一致；报告落 `build-ci/coverage.xml`＋`build-ci/coverage-summary.txt`；含本机陈旧 gcda/gcno 剔除——gcovr 8.x 不剔会把已删源文件的 gcno-only 单元按 0% 计入，本机实测撑大分母 16,839 行/18 组）；「2026-11-12 复查」块补显式状态行（见 `todo.md` 复核行）；本机重跑 53,389/61,694=86.54% 与记录值逐字一致。 
- [x] 分离当前工作区无关的 docs 依赖与截图变更（`docs/package.json:11-12`, `docs/pnpm-lock.yaml`）——避免混入后续代码审查提交。
  完成＝两类脏分头处置，均经逐像素/逐锁行对比定性后收口，工作树回到 HEAD。
  （1）docs/src/public/** 截图（49 个，mtime 2026-11-15 18:27＝本会话 LAY-017 门禁窗口）＝全量 ctest 的
  抓图副作用，非另一会话在途工作：逐张 PIL 像素对比 49/49 均有真差异（非纯再生噪声），但差异内容是
  **每次运行都会变的量**（示例：归档时间戳 `2026-11-15 18:26:19`＝当次门禁时刻、对端 IP
  192.168.5.188、TCP 端口），HEAD 内版本落后于 `b286843`（2026-11-02 21:19 暗化品牌文字，比截图
  刷新 commit 0e4c782 晚 5 分钟）——提交任一次抓图只会让下次门禁再脏一遍，故挑拣回滚（`git checkout -- docs/src/public/branding docs/src/public/screenshots`）。
  （2）docs/package.json＋pnpm-lock.yaml（mtime 2026-11-03）＝11-03 会话的 patch 升级产物，经核对
  **无实质版本前进**：override `vite: 6.4.4` 仍把 vite 钉在 6.4.4（specifier `^6.4.5` 被 override 覆盖），
  HEAD 锁文件里 vitepress 本已解析到 1.6.4（specifier `^1.6.3` 亦满足），差异仅为传递依赖再解析
  （@algolia 5.59.0→5.61.0、postcss 8.5.28→8.5.32、lightningcss 可选 peer 摘除）；单独立 commit 与
  代码审查提交隔离。门禁：`pnpm docs:build` 逐字跑法 exit 0（rendering 151.3s）。commit 46ae5a8。
  本项不再 BLOCKED：原阻塞（等属主会话自行提交）随该会话 7 天无新提交且脏面经上面定性为本会话门禁
  副作用后解除；跨会话红线仍持——`apps/ios/Package.resolved`、`docs/pnpm-workspace.yaml`（本机 pnpm 12
  本地适配，CI 固定 pnpm 10 读 `package.json#pnpm.overrides`，不入库）继续不暂存。

## 文档一致性再审计 G2 轮（2026-11-14 · 舰队巡检单 fleet-docs-audit-G2）

- [x] G2-DOCS-001 [P2] 补服务端 CLI 严格解析口径的文档页（`server/src/serve_args.cpp:90-92`）——现有 config-effects.md 只覆盖应用内设置，服务端 CLI 键仅 `--uplink-port` 一条，全套旗标（`--assistant`/`--files-port`/`--model-port`/`--port`/`--webhook-port`/`--s3-*`/`--task-pull-secret`/`--tool-cred-secret`/`--uplink-*`/16 个 `--ldap-*`）与严格规则（未知旗标 rc2、裸位置参数 rc2、尾旗标缺值 rc2、负值端口拒绝、`--flag=value` 内联形态）无页面描述。修法＝新增页面而非行内补字，须与 `docs/src/zh/guide/` 成对建页（英＋中孪生）。
  证据：新增 `docs/src/guide/serve-args.md`＋`docs/src/zh/guide/serve-args.md`（成对孪生，侧栏双 locale 注册 config.mts）；全文 40 旗标实测清单（`grep -oP 'arg == "--\\K[a-z0-9-]+'` ＝40，其中 `--ldap-*` 实为 21 个非 16）；直跑 `vitepress build src` 绿、双页渲染、交叉链接零死链；验收测试 `ctest -R serve_args`（server/tests/test_serve_args.cpp）。
- [x] G2-LANG-001 [P2] 浏览器语言自动识别范围收口（文档站 `docs/src/.vitepress/config.mts:98,126`）——现状＝受规形态②（vitepress locales：root＝英文、`/zh/`＝中文）叠加形态①（README.md ↔ README.zh.md），无双语自动切换，仅手动链接。
  收口＝零代码变更：按条目自述默认（受规基线「手动切换＋显式链接」、自动跳转属增强项、本轮不实施）维持现状。是否上自动识别经 2026-11-21 三次问询（两问随会话中断未落记录、一问正文直接呈报 A/B/C 方案）均未获实施选择，只收到原巡检指令重发——按默认口径收口；自动跳转两案（全量 detectLocale／仅 root 重定向）如需实施另起条目。复核（2026-11-21 `pnpm docs:build` 产物 dist）：`/` lang=en、`/zh/` lang=zh-CN；en 侧手动链接「简体中文」→`/zh/`、zh 侧「English」→`/memex/`（＝en root，站点 base 部署路径）双侧在位；config 与 theme/index.ts 仍无 `navigator.language`/`rootLocale`/`detectLocale`/Accept-Language 处理＝与 11-14 审计记录逐字一致。

## 2026-12-02 客户端 AppImage 分发（用户令「memex 也应该提供 appImage」；对齐 falcon 同批 AppImage 合规批）

- [x] APPIMG-CLIENT-001 [P1] Qt 客户端 AppImage 打包链（nightly 新资产）：`scripts/nightly/package-client-appimage.sh`——从 package-client.sh 同源 tar.gz 解包组装 AppDir（依赖闭包复用 tar 的 ldd 收集面 **不做 linuxdeploy 二次扫描**——重扫会把系统 Qt 混进包，版本错位即崩）→ AppRun（复用随包入口逻辑：LD_LIBRARY_PATH/QT_PLUGIN_PATH/XDG_CACHE_HOME 隔离）→ appimagetool 打包（runner 无 FUSE 走 APPIMAGE_EXTRACT_AND_RUN；ARCH 显式传——载荷缺 ELF 时 appimagetool 无法猜架构）。产物名 `Memex-<版本>-x86_64.AppImage`（AppImageHub 规范：无平台词、架构显式后缀）。配套＝`client/app/metainfo/io.github.cuihairu.memex.metainfo.xml`（AppStream 元数据：metadata_license=CC0-1.0 与程序 Apache-2.0 分列、launchable=memex-client.desktop、截图引 docs/src/public/screenshots 两张、**appstreamcli validate 0 error** 且打包步内联校验门禁）＋ .desktop 单一事实源（与 deb/rpm package-linux-pkg.sh 同文本）＋ hicolor 全尺寸图标/.DirIcon。nightly.yml 接线：apt 加 appstream、client 腿下载 appimagetool（GITHUB_ENV 传路径）、打包步产 AppImage、解包冒烟步加 `--appimage-extract-and-run --version` 自证（发布物真能执行）、release body/VERIFY.md 补资产行与免安装验证命令；SHA256SUMS 走 find 自动覆盖。**端到端实证（本机 fake 载荷全链）**：bash -n 过、appimagetool 真打包 965KB 产物落盘、解包元数据在位（usr/share/metainfo/）、AppRun 执行输出 CLI 版本横幅、metainfo validate 过。
- [x] APPIMG-CLIENT-002 [P2] 真实构建端到端（等下轮 nightly）：client 腿全量 Qt 构建后 AppImage 产物 ldd 零 not-found + offscreen `--smoke` 通过；跨发行版（22.04 基线 glibc）运行矩阵同 falcon 批残余项合并跟进。
  证据：nightly run 47190783441（2026-12-03 schedule，head cb73fa5）全绿→release `nightly` 资产 `Memex-0.1.0-x86_64.AppImage`（72,509,944B），本机下载与 `SHA256SUMS.txt` 校验一致（dfe0c066…）。解包 80 个 ELF 以 AppRun 运行态口径（`LD_LIBRARY_PATH=$APPDIR/usr/memex/lib`）全量 `ldd` 扫描**零 not found**（裸宿主 ldd 误报＝本机 Qt 旧于 6.11 的解析差，非包缺陷）。`--appimage-extract-and-run --smoke` 离屏真跑 rc=0（直连引擎 TCP 2426/UDP 2425 起停正常）＋`--version` 横幅 rc=0。跨发行版腿如实记录：ubuntu:22.04 容器 glibc 2.35 真跑失败（捆绑 libgomp/libXdmcp/libsystemd 需 GLIBC_2.36/2.38/2.39——构建基线 ubuntu-latest 24.04；nightly VERIFY.md 已注明「glibc 目标机需 ≥ 构建基线」，22.04 运行矩阵修复归 falcon 批残余项，本单闭 ldd+smoke 两腿）。
