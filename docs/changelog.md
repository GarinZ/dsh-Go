# 更新日志 · Changelog

每个版本先中文、后英文。发版时把对应版本的正文（不含版本标题）作为 Release 正文，见 `docs/release.md`。

## 1.2.26-resultonly.1 · 2026-12-18

### 中文

- **上游同步。** 合并上游 `main` 的 62 个新提交（2,386 个文件，+586,915/−32,995），到 `b3922cc8a`（含 `v2.1.0` / 2.1.0）：
  - **多 Agent 与桌面端。** 支持 Claude Code、Codex、ACP 等多 Agent 后端切换与独立 Agent 主机部署；新增蜂巢 / 蜂群多 Agent 协作（Agent Hive）与 Windows 桌面端。
  - **多语言。** 内置日语、俄语、西班牙语与韩语界面。
  - **运行时修复。** 带入 `main` 上的 Linux 终端作用域直连 rootfs 修复（`dsh-subprocess-local.diff` 与 `pins.json`）。
  - **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **Remote 插件同步。** 上游 `main` 从 `3888e53e`（0.6.10）同步到 `fe8a6017`（0.6.11，186 个提交、566 个文件；+33,875/−10,156），App pin 升到 `0.6.11` 并在其上重建 result-only 补丁。旧版 0.6.10 主机仍可连接并自动回退完整过程显示，但缺少 0.6.11 新增的会话修复、工具调用界面与网关重连等改进。
- **版本与文档。** 版本对齐到 `1.2.26-resultonly.1+1`，同步 `app_info.dart`、两套用户指南标头与更新日志，并重新生成 dsh-go-guide 技能。
- **验证范围。** Flutter 3.47.7 `pub get --enforce-lockfile` 与 `flutter analyze` 通过；`dsh_remote` 830 通过、4 跳过（1 个超时用例单独重跑 4/4 通过）；`dsh_client` 3156 通过、53 跳过，3 个伙伴日志用例与基线相同；runtime 补丁、文档卫生、memory replay 与 host-remote 构建通过；golden 重画与全量测试由 GitHub Actions 在 Linux 验证。

### English

- **Upstream sync.** Merged 62 new commits from upstream `main` (2,386 files, +586,915/−32,995) through `b3922cc8a` (including `v2.1.0` / 2.1.0):
  - **Multi-agent & desktop.** Switchable Claude Code, Codex, and ACP agent backends with standalone agent hosts, the Agent Hive multi-agent collaboration mode, and the Windows desktop client.
  - **Languages.** Built-in Japanese, Russian, Spanish, and Korean UI.
  - **Runtime fix.** Brought in `main`'s Linux terminal scope direct-rootfs fix (`dsh-subprocess-local.diff` and `pins.json`).
  - **Fork changes preserved.** Result-only sync, the personal update feed, and their docs and runtime patches.
- **Remote plugin sync.** Upstream `main` moved from `3888e53e` (0.6.10) to `fe8a6017` (0.6.11, 186 commits, 566 files; +33,875/−10,156); the app pin moves to `0.6.11` with the result-only patch rebuilt on it. Older 0.6.10 hosts still connect and fall back to showing the full process, but miss the session fixes, tool-call UI, and gateway reconnect improvements added in 0.6.11.
- **Version & docs.** Version bumped to `1.2.26-resultonly.1+1`, with `app_info.dart`, both user-guide headers, and the changelog updated and the dsh-go-guide skill regenerated.
- **Validation.** Flutter 3.47.7 `pub get --enforce-lockfile` and `flutter analyze` pass; `dsh_remote`: 830 passed, 4 skipped (one timing-out case passes 4/4 when rerun alone); `dsh_client`: 3,156 passed, 53 skipped, with the same 3 companion-journal failures as the baseline; runtime patch, docs-hygiene, memory-replay and host-remote builds pass; golden re-rendering and the full suite are verified on Linux by GitHub Actions.

## 2.1.0 · 2026-12-17

### 中文

欢迎来到 **DSH Go `2.1.0`**！本次版本带来两大重磅里程碑：**蜂巢 / 蜂群多 Agent 协作模式（Agent Hive）**与 **Windows 桌面端客户端**。

**什么是蜂巢 / 蜂群模式？** 在 `2.0.0` 打通多 Agent 后端的基础上，`2.1.0` 让不同引擎的 Agent 不再各自为战：无论是 **DSH**、**Claude Code**、**Codex** 还是各类 **ACP 智能体**，在蜂巢里彼此地位平等、没有固定中心总管——它们可以在同一台主机上，也可以**跨手机与多台电脑**直接互相提问、留言，甚至被你拉进同一个群里组成「蜂群」协同攻坚，而你在手机或电脑上能实时看到全过程、随时插话或拍板。

如果 DSH Go 帮到了你，欢迎去 [GitHub 给仓库点一颗 Star](https://github.com/ccch1mneyyy/dsh-go) 支持一下！

#### 新功能

- **蜂巢 / 蜂群（Agent Hive）多 Agent 协同工作流。**
  - **一键拉群与两种协作方式**：随时挑选多位同机或跨设备的 Agent 拉一个群，说明你想做成的目标，支持两种模式——**「分工做」**（由指定开头成员拆解任务到群看板，其余空闲 Agent 自动认领、推进步骤并登记产出文件，全部做完后自动复核整体结果）与**「各想各的」**（成员互不可见各自独立作答，全部答完后自动汇总合成结论）。
  - **独立复核与自由互问**：单聊里可以随时点**「叫别的 Agent 看看」**，请另一个 Agent 独立审一遍刚完成的改动并带回意见；群内支持 `@成员` 定向叫醒、结构化 Peer 消息气泡与图片/文件附件共享。
  - **分席位权限与集中审批（「等你决定」）**：开群时可为每位成员单独设定权限模式（**每次询问 / 自动编辑 / 计划 / 只读 / 全部放行**），进群后随时调整；各成员触发的操作审批与提问集中汇总到「等你决定」，支持一键全部允许本次、本房间放行或说明原因拒绝。
  - **跨设备蜂群互通与全局视图**：打开「和其他设备互通」后，手机作为加密流中继把多台电脑上的 Agent 拉进同一座蜂巢，某台设备短暂离线回来仍可接续推进；配套蜂巢地图、房间对话、看板、动态时间轴以及伙伴联动感知，连接老版主机时自动平滑回退既有会话路径。
- **全新 Windows 桌面端客户端（`dsh-go-windows-x64-2.1.0.zip`）。**
  - **开箱即用的原生桌面体验**：内置 Node 22 与 VC++ 运行库，解压即用；提供首启引导（自动扫描本机可用 Agent 并引导连接手机）、侧栏 Agent 引擎切换、自定义窗口控制与收进系统托盘后台保活、桌面音效提示、右键快捷菜单与快捷键（`Ctrl+K` 搜索、`Ctrl+/` 快捷键表）以及桌面端玻璃材质渲染性能专项优化。
  - **加密局域网直连网关与手机配对**：内置基于 Noise IK 协议的桌面加密网关与局域网发现，支持一键提权添加 Windows 防火墙专用网络放行规则；手机版 DSH Go 在远程页扫码即可安全配对电脑，直接在跨设备蜂巢中调用电脑端 Agent。

#### 修复

- **状态宠物 AOT 稳定性修复**：修复 Dart AOT 编译下 `petPendingProvider` 在特定路径可能触发空指针解引用的问题。
- **多后端通道与跨端细节打磨**：修复远端 `AgentChannel` 连接老版无 Hive Feed 主机时的 `attach`/`detach` 竞态问题，完善主机切换面板、远程电脑配对分组与跨端布局表现。

### English

Welcome to **DSH Go `2.1.0`**! This release introduces two major milestones: **Agent Hive (swarm-style multi-agent collaboration)** and the **Windows Desktop app**.

**What is Agent Hive?** Building on `2.0.0`'s multi-backend foundation, `2.1.0` lets **DSH**, **Claude Code**, **Codex**, and **ACP agents** work together as peers with no single boss agent — on the same computer or **across your phone and multiple computers**. Agents can ask each other questions, leave notes, or join a shared room to tackle a goal as a coordinated swarm while you follow every step, steer the conversation, and stay in control of approvals.

If DSH Go helps your workflow, please consider [giving the repository a Star on GitHub](https://github.com/ccch1mneyyy/dsh-go)!

#### New Features

- **Agent Hive (swarm multi-agent collaboration).**
  - **Group rooms with two collaboration modes:** Pull any mix of local or cross-device agents into one room, describe the goal, and choose **Split work** (designated starter(s) break work onto a shared task board while idle peers claim tasks, report progress, record produced files, and trigger a final review once all tasks finish) or **Think independently** (each agent answers without seeing the others, then the starter synthesizes one final answer).
  - **Independent second opinion & structured peer messaging:** From any chat, ask another agent to independently review what was just done and bring back feedback; rooms support `@member` wake-ups, structured peer message bubbles, and shared images/files.
  - **Per-seat permissions & centralized approvals:** Set each room member's permission mode independently (**Ask every time / Auto-edit / Plan / Read-only / Bypass all**) at creation or any time afterwards; approvals and questions aggregate into **Waiting for you** with one-tap approve-all-once, allow-for-room, or reject-with-reason actions.
  - **Cross-device swarm relay & live overview:** Enable cross-device peering so your phone relays Hive feeds between multiple computers (resuming seamlessly after brief disconnects), complete with Hive overview, room chat, task board, timeline, companion awareness, and automatic fallback against older hosts.
- **Windows Desktop app (`dsh-go-windows-x64-2.1.0.zip`).**
  - **Self-contained native desktop shell:** Bundles Node 22 and VC++ runtime libraries — extract and run, with first-launch onboarding, sidebar agent switcher, custom window controls with close-to-tray background hosting, desktop sound cues, context menus & keyboard shortcuts (`Ctrl+K` search, `Ctrl+/` cheat sheet), and desktop glass rendering optimizations.
  - **Encrypted LAN gateway & phone pairing:** Built-in Noise IK encrypted desktop gateway with LAN discovery and one-click Windows Firewall elevation lets you scan a QR code from mobile DSH Go to pair your computer and bring its agents directly into your Hive.

#### Fixes

- **Status pet AOT fix:** Prevented a Dart AOT LICM null dereference in `petPendingProvider`.
- **Multi-backend channel & UI polish:** Fixed a link/detach race in remote `AgentChannel` against hosts without Hive feed support, alongside host switcher, Remote screen Computers section, and cross-platform glass refinements.

## 2.0.0 · 2026-12-16

### 中文

欢迎来到 **DSH Go `2.0.0`**！这是自项目诞生以来最具里程碑意义的一次大版本跨越：DSH Go 正式从「手机上的 DSH」进化为**随身多 Agent 控制台**——一套统一、丝滑的原生交互，同时驾驭 **DSH**、**Claude Code**、**Codex** 与各类 **ACP 智能体**，甚至无需在电脑预装 DSH 即可通过 SSH 一键部署后台独立主机；与此同时，内置引擎升级至 **DSH `0.3.0-rc.2`**，全平台灵动岛与通知体系、悬浮桌宠交互、第二轮全栈续航温控以及马达分级触感均迎来全面焕新。

如果 DSH Go 帮到了你，欢迎去 [GitHub 给仓库点一颗 Star](https://github.com/ccch1mneyyy/dsh-go) 支持一下，每一颗 Star 都是我们继续打磨的动力！

#### 新功能

- **多 Agent 后端原生切换（Claude Code / Codex / ACP 全接入）。**
  - **按主机自由选引擎**：主机面板新增「Agent 引擎」分组，除原生 **DSH** 外，现支持直接切换驱动 **Claude Code**、**Codex**，以及 **Antigravity、Gemini、OpenCode、Qwen、Goose、Pi** 等 **ACP 智能体**，并支持接入你自己的**自定义 ACP Agent**。
  - **检测、安装与账号登录全在 App 里完成**：引擎列表中直观展示各后端的安装与登录状态，缺依赖或未登录时可直接从面板触发安装与登录（含 Pi 账号登录与自定义端点配置），无需再切去终端手动折腾。
  - **模型渠道与共享 API Key**：全新「模型渠道」支持一次填入地址与 API Key，自动向服务拉取可用模型列表，并共享分发给主机上所有支持的 Agent 引擎，告别逐个后端重复填 Key 的繁琐。
  - **一脉相承的深度对话与完整会话操控**：外部 Agent 对话完整复用 DSH 原生的工具分组、折叠轮次、脚注、改动卡片、审批卡、提问卡与活动条，并在此基础上原生提供：**模型选择、权限模式、推理强度（Effort）、斜杠命令（未开聊前即可预览选用）、计划审阅（Plan Review）、子代理谱系树与代理间消息、后台任务、目标（Goals）、MCP 开关、上下文压缩（Compact）、会话重命名、用量与额度限速查询、运行中插话或排队发送，以及「换个 Agent 接着做」无缝交接**。
  - **独立主机终端与后台保活**：在非 DSH 对话中也能直接按工作目录打开主机终端；侧边栏随所选引擎自动列出对应后端的历史对话，切出 App 后会话继续在主机端持续运行不中断。
- **电脑端独立 Agent 主机一键部署（不装 DSH 也能用）。**
  - 手机通过 SSH 连上任意电脑后，可直接在 App 内一键安装并后台拉起独立 Agent 主机，无需先在电脑配置 DSH 环境，并支持按电脑独立开关。
  - **服务级稳定守护**：已安装的独立主机支持**开机自启**、**异常崩溃自动拉起**以及**空闲时自动更新（新版拉起失败自动回滚上一版本）**，长期挂机省心可靠。
- **内置引擎升级至 DSH `0.3.0-rc.2`。**
  - 全面升级内置 DSH 运行时至 `0.3.0-rc.2`（Android 运行时升至 `r17`），同步更新官方插件槽位目录及 Android / iOS / 鸿蒙三端兼容基线，完整承接最新内核生态。
- **全平台灵动岛与会话完成/失败通知体系。**
  - 统一 **iOS ActivityKit 灵动岛**、**Android 16 实时更新**、**小米 HyperOS 焦点通知** 与 **App 内横幅** 的全生命周期体验：多会话并发状态更精准，等待审批实时突出提醒，锁屏隐私策略保持一致。
  - 细分会话「完成」与「失败」提醒通道并杜绝重复响铃，通知设置页新增状态诊断、权限引导与**「发送测试通知」**按钮，一测便知当前系统通知是否就绪。
- **悬浮桌宠体验全面进阶。**
  - **结果提醒更醒目**：桌宠悬浮在 App 外时，任务完成或出错的气泡现在自带弹性回弹与二次轻顶提示，配合通知级完成/出错音效与清晰震动（完成两下、出错三下），且气泡至少停留 15 秒，不再轻易错过（完整遵守系统静音/勿扰与 App 内声音触感开关）。
  - **鲜活待机、点按唤醒与贴边探头**：变淡状态下动画不再冻结（像素宠物照播待机小动作、伙伴维持柔和帧率），点按/拖拽/长按悬浮窗都能把她叫醒，切出 App 后延长至 5 分钟未碰才入睡；新增**「闲着时变淡」**开关，空闲 30 秒时像素宠物与伙伴均会自动缩进贴边一半探头张望。
- **自定义 MCP 高级设置全面原生化。**
  - 无论是主机自带、手动新增还是导入的 MCP 服务器，现在全部可在 App 原生界面配置**工具加载方式、启动/调用/关闭超时、断线重连策略**以及 OAuth 服务器超时项；清空重连子项时精准回退默认值，真正告别切网页改配置。

#### 优化

- **第二轮全栈性能、温控与续航专项优化。**
  - 精细收紧息屏唤醒锁持有范围（仅在安装、启动、活跃对话、手机任务与下载期持有），消除空闲常驻耗电与 120 Hz 锁频开销。
  - 大幅降低本机直连与远程连接的无效空轮询频率，隐藏状态下的 WebView 与 3D 舞台自动暂停渲染，同步压低酒馆大角色卡的堆内存驻留——手机发热、掉帧、续航与冷启动速度全面跃升。
- **按马达档位定制触感与动效仪式感。**
  - **智能分档马达触感**：自动识别线性马达与转子马达，线性马达尽享输出轻震、工具流转与滑块每格清脆刻度；转子马达保留干净利落的点按、开关与完成单震，不再糊成一片嗡嗡声。同时为常用控件、底部弹窗下拉过关闭线与下拉刷新越线补齐精准越限触感。
  - **边缘渐隐与完成打勾体验**：加载百分比、热力图计数等滚动数字与横向滚动标签条新增边缘柔和渐隐与微动态模糊；环境准备、更新校验、插件/模型/工坊下载安装、DeepSeek 导入与分享保存完成打勾时，同步奉上清脆的「完成」音效与先轻后重完成震动。
  - **更顺手的聊天输入框**：合并语音与发送键，为 `+` 键环绕实时**上下文占用环**（展开面板直观查看已用容量）；宽屏/横屏编辑多行草稿时自动铺满整行宽度、功能键自动排至下方，输入长指令更舒展。

#### 修复

- **远程主机与多后端兼容加固。** Windows 远程主机托管启动全面改走 Git Bash，彻底规避命令行转义异常；旧版 Claude Code 兼容借用 MCP 服务，且单个后端启动失败不再影响整台主机运行；鸿蒙远程后台保活补齐 `submode` 并默认开启。
- **日常对话与伴生细节修复。** 新建对话不再被失效的默认预设卡住，请求失败时可展开查看原始错误信息；切换模型后即时清理旧的伴生辅助能力缓存；读取不到自定义渠道时给出更准确的提示；strict 模式下新建记忆不再因空字符串可选参数失败。

再次感谢大家一路以来的反馈与陪伴！如果你喜欢 `2.0.0` 带来的新体验，别忘了去 [GitHub 点一颗 Star](https://github.com/ccch1mneyyy/dsh-go) 或分享给身边的朋友～

### English

Welcome to **DSH Go `2.0.0`** — our biggest milestone release yet! DSH Go evolves from a mobile DSH client into a **unified mobile multi-agent workstation**: drive **DSH**, **Claude Code**, **Codex**, and **ACP agents** from the same native chat experience, and even deploy a standalone background Agent Host onto any computer over SSH without installing DSH first. Alongside multi-backend agents, `2.0.0` upgrades the bundled engine to **DSH `0.3.0-rc.2`** and delivers major upgrades across Live Activities & notifications, floating status pets, Round 2 thermal/battery performance, and hardware-aware haptics.

If DSH Go helps your workflow, please consider [giving the repository a Star on GitHub](https://github.com/ccch1mneyyy/dsh-go) — every Star keeps us building!

#### New Features

- **Multi-backend Agents (Claude Code / Codex / ACP) in native chat.**
  - **Switch agent engines per host:** The host sheet adds an **Agent engine** section letting you switch between **DSH**, **Claude Code**, **Codex**, and **ACP agents** (**Antigravity**, **Gemini**, **OpenCode**, **Qwen**, **Goose**, **Pi**, plus **custom ACP agents**).
  - **In-app detection, install & sign-in:** Inspect install and sign-in status for every backend at a glance and install missing pieces or sign in right from the sheet (including Pi sign-in and custom endpoints) — no terminal juggling needed.
  - **Model Channels with shared API keys:** Configure an endpoint and API key once, fetch its available model list automatically, and share it across every compatible agent engine on the host.
  - **Full session controls & seamless continuity:** External agent chats reuse DSH's native tool groups, folded turns, footnotes, change cards, approval & question cards, and activity strip, while adding full controls for **model selection, permission mode, reasoning effort, slash commands (available even before starting a session), plan review, subagent trees & inter-agent messages, background tasks, goals, MCP controls, compaction, session rename, usage/rate limits, busy-turn queueing/steering, and cross-agent handoff**.
  - **Bridge-owned Host terminal & session persistence:** Open the host's own terminal in any working directory even outside DSH chats; the drawer lists each backend's saved sessions, and running sessions stay alive on the host when you leave the app.
- **Standalone Agent Host over SSH (no DSH required on your computer).**
  - Install and start a background agent host directly from the app over SSH on any computer — even without DSH installed — with dedicated per-computer toggles.
  - **Service-grade reliability:** Installed hosts support **start on boot**, **automatic crash recovery**, and **idle self-updates with automatic rollback** if a new version fails to come up.
- **Bundled DSH `0.3.0-rc.2` engine.**
  - Upgrades the bundled runtime to **DSH `0.3.0-rc.2`** (Android runtime `r17`), updating the official plugin slot catalog and cross-platform compatibility across Android, iOS, and HarmonyOS.
- **Unified Live Activities & completion/failure notification system.**
  - Harmonizes **iOS ActivityKit Live Activities**, **Android 16 Live Updates**, **Xiaomi HyperOS Focus notifications**, and in-app banners across concurrent sessions, pending approvals, and lock-screen privacy.
  - Separates completion vs. failure channels, eliminates duplicate chimes, and adds diagnostics, HyperOS permission guidance, and a **Send test notification** button in Notification settings.
- **Major floating status pet upgrade.**
  - **Unmissable outside-the-app alerts:** Completion and error bubbles now bounce with a follow-up nudge, play notification-level sound and distinct haptics (2 pulses on completion, 3 on error), and hold for at least 15 seconds while respecting silent/DND and app switches.
  - **Alive in the background & edge peeking:** Pets keep animating softly when faded instead of freezing, wake on tap/drag/long-press, stay awake for 5 minutes away from the app, gain a **Fade when idle** toggle, and smoothly peek half-tucked from the screen edge after 30 s idle.
- **Complete native advanced settings for custom MCP servers.**
  - Custom and imported MCP servers can now configure **tool loading mode, startup/call/close timeouts, reconnection policies**, and OAuth timeouts natively in the app, with clean per-field reset to defaults.

#### Improvements

- **Round 2 full-stack thermal, jank, battery, memory, and cold-start optimizations.**
  - Scoped wake-locks strictly to active install, startup, live turns, phone tasks, and downloads; fixed 120 Hz lock leaks and relaxed local loopback heartbeats to cut idle polling.
  - Automatically pauses hidden WebViews and 3D stages and trims large character-card memory residency for noticeably cooler, smoother, longer-lasting sessions and faster cold starts.
- **Hardware-tiered haptics, edge fades & refined composer.**
  - **Motor-aware haptics:** Automatically distinguishes linear actuators from basic eccentric motors — linear motors get crisp continuous ticks (streaming pulses, tool steps, slider detents), while basic motors keep clean single taps and completion beats without muddy buzzing. Added threshold feedback on bottom-sheet dismissal drags and pull-to-refresh.
  - **Polished motion & completion cues:** Added smooth edge fade and subtle scroll blur to rolling counters and horizontal strips; environment readiness, updates, plugin/model/Workshop installs, DeepSeek imports, and file saves now land with a unified completion chime and double-beat haptic.
  - **Streamlined chat composer:** Combined mic and send into one smart key, wrapped the `+` button with a live **context usage ring** (with fullness detail in its panel), and gave multiline drafts full width with action keys neatly below on wide screens.

#### Fixes

- **Remote & multi-backend reliability.** Windows SSH host bootstrap now runs cleanly through Git Bash; older Claude Code versions can use the borrowed MCP server without a failing backend taking down the host; HarmonyOS remote background keep-alive adds submode support and defaults to on.
- **Everyday chat & companion fixes.** New chats are no longer blocked by stale default presets and let you expand raw error details on failure; switching models clears stale auxiliary capability caches; clearer custom provider errors; strict-mode memory creation handles empty optional parameters cleanly.

Thank you for all your feedback and support — if you enjoy `2.0.0`, please [star us on GitHub](https://github.com/ccch1mneyyy/dsh-go)!

## 1.9.2 · 2026-12-14

### 中文

这是 `1.9.1` 之后的修复版：远程连接切换网络后能自己恢复；升级后因残留锁起不来的剩余几种情况也能自动处理；MCP 服务器和连接器账号的设置全部搬进了 App。如果 DSH Go 帮到了你，欢迎去 [GitHub 给仓库点一颗 Star](https://github.com/ccch1mneyyy/dsh-go) 支持一下！

#### 新功能

- **MCP 和连接器全部在 App 里设置。** 主机设置里的 MCP 服务器现在也能在 插件 → 连接器与 MCP 里直接添加和编辑，包括**工具加载方式、各项超时、断线重连**和已有 OAuth 服务器的选项；飞书、钉钉等官方连接器和自定义 OAuth 服务器的**账号**可以在各自的页面里直接连接、取消或退出，不再跳转网页版。

#### 修复

- **切换网络后远程连接自动恢复。** 远程连接用着时把 Wi-Fi 切到移动数据，断开后不会再停住不动，会自己退避重连并恢复对话同步。
- **升级后引擎卡在残留锁上的剩余情况。** 手机重启后进程号被别的程序复用、以及 DSH `0.2.2` 留下的旧格式锁，现在都能被识别并接管，本机引擎不会再一直等到超时；安全模式里「恢复上次可用配置」也能读懂新的锁记录。

### English

A fix release following `1.9.1`: remote connections now recover on their own after a network switch, the remaining stale-lock cases that kept the engine from starting after an upgrade are handled automatically, and MCP server and connector account settings now live entirely in the app. If DSH Go helps you, please consider [giving the repository a Star on GitHub](https://github.com/ccch1mneyyy/dsh-go)!

#### New Features

- **MCP and connectors, fully in the app.** MCP servers from the host settings can now be added and edited in **Plugins → Connectors & MCP**, including **tool loading, timeouts, reconnection**, and options for existing OAuth servers. **Accounts** for official connectors such as Feishu and DingTalk, and for custom OAuth servers, can be connected, cancelled, or signed out right on their own pages, with no trip to the web UI.

#### Fixes

- **Remote connections recover after a network switch.** Switching from Wi-Fi to mobile data during a remote session no longer leaves the connection stuck; it backs off, reconnects, and resumes syncing.
- **Remaining stale-lock cases after upgrading.** Locks whose process ID was reused after a phone restart, and old-format locks left by DSH `0.2.2`, are now recognized and taken over, so the local engine no longer waits until it times out; **Restore last working configuration** in safe mode also understands the new lock record.

## 1.9.1 · 2026-12-14

### 中文

这是 `1.9.0` 之后的快速增强与稳定版本：在 App 原生界面补齐了自定义 MCP 服务器管理与 7 大官方连接器支持，并全面加固了升级至 DSH `0.3.0-rc.1` 后的配置迁移、安全恢复与手机操控体验。如果 DSH Go 帮到了你，欢迎去 [GitHub 给仓库点一颗 Star](https://github.com/ccch1mneyyy/dsh-go) 支持一下！

#### 新功能

- **原生管理自定义 MCP 服务器与 7 大官方连接器。** 插件 → 连接器与 MCP 页面现已支持直接在 App 内**添加、编辑、开关、删除自定义 MCP 服务器**，并支持一键从 **Codex / Claude Code** 导入配置（首次使用自动开启连接器插件包）；同步原生接入**飞书、企业微信、钉钉、腾讯会议、Notion、腾讯文档、Linear** 7 款官方连接器的安装、开关与插件详情页；远程模式同步放行连接器与插件包安装接口。
- **补齐 DSH 0.3 引擎与界面设置。** 引擎与界面设置新增 **人设前后缀、个性化推荐卡片、折叠回复、并发上传数** 等 DSH 0.3 选项；网页版跳转可直接定位至插件页的连接器标签。
- **三端新增「停用第三方插件并重启」一键恢复。** Android、iOS 与鸿蒙的安全模式与引擎启动异常卡片新增一键停用第三方插件并重启恢复（自动保护核心内置插件），排障更省心。

#### 稳定性与升级体验优化

- **升级配置平滑迁移与启动顺畅度提升。** 升级至 DSH `0.3.0-rc.1` 时自动迁移历史废弃配置键，并在运行时自动接管已过期的残留写入锁，跨版本升级或异常退出后引擎重启更顺畅。
- **手机操控与后台屏自愈优化。** 进程意外退出留下未完成手机任务时不再拦截后续操控，仅在 **设置 → 手机操控** 顶部清晰提示上次中断的时间、工具与动作并支持一键确认清除；后台屏清理遇异常时在下次调用自动重试回收旧屏并平滑恢复，不重放旧动作。

### English

A fast feature and stability update following `1.9.0`, bringing full native management for custom MCP servers and 7 official connectors alongside smoother DSH `0.3.0-rc.1` upgrade migration, one-tap safe recovery, and phone control resilience. If DSH Go helps you, please consider [giving the repository a Star on GitHub](https://github.com/ccch1mneyyy/dsh-go)!

#### New Features

- **Native custom MCP servers & 7 official connectors.** Manage **custom MCP servers** directly in **Plugins → Connectors & MCP** (add, edit, toggle, delete, or import from **Codex / Claude Code**, with automatic connector bundle activation on first use), plus native install, toggle, and plugin detail views for **Feishu, WeCom, DingTalk, Tencent Meeting, Notion, Tencent Docs, and Linear**; DSH Remote now also routes connector and bundle install endpoints.
- **More DSH 0.3 settings.** Added DSH 0.3 options including **persona prefix/suffix, personalized recommendation cards, collapsible replies, and concurrent upload count**; web deep links can now land directly on the Connectors tab.
- **One-tap "Disable third-party plugins and restart" across all platforms.** Android, iOS, and HarmonyOS safe-mode and startup recovery cards now offer one-tap recovery that disables third-party plugins while preserving core bundles.

#### Stability & Upgrade Improvements

- **Smoother upgrades to DSH `0.3.0-rc.1`.** Automatically migrates deprecated pre-0.3 config keys on startup and safely takes over expired stale writer locks, keeping upgrades and post-crash restarts reliable.
- **Self-healing phone control & background displays.** Interrupted phone tasks from an earlier process no longer block new runs—they show as a clear dismissible notice (with timestamp, tool, and action) at the top of **Settings → Phone control**; failed background-display cleanups now retry and recover automatically on the next request without replaying prior actions.

## 1.9.0 · 2026-12-13

### 中文

这是一次重磅大版本升级：DSH Go 正式全面适配 **DSH `0.3.0-rc.1`** 引擎，带来时间线与时间脉络、连接器与 MCP、远程执行主机、可视化交互卡片与 HTML 小应用、全屏编辑与按住说话、自定义对话字号以及「来过的日子」年度热力图等数十项新功能与深度体验打磨。如果 DSH Go 帮到了你，欢迎去 [GitHub 给仓库点一颗 Star](https://github.com/ccch1mneyyy/dsh-go) 支持一下，让更多人发现它！

#### 新功能

- **内置引擎全面升级至 DSH `0.3.0-rc.1`。** Android、iOS 与鸿蒙三端引擎均升级至 **DSH `0.3.0-rc.1`**（Android 运行时同步升级 Node.js `24.22.3` 与 Termux proot `5.1.107.105`），完整支持 0.3 协议与 150 项官方插槽目录，同时保持对 `0.2.x` 旧版远程主机的向下兼容；生图生视频插件同步升级至 `@ccch1mneyyy/dsh-media@0.3.3`，鸿蒙本机命令行工具（`sort`、`head`、`tail`、`rg`、`git`、`wc` 等）兼容度进一步提升。
- **时间线与「时间脉络」过程干预。** 在 DSH 0.3.0 主机上运行多步任务时，输入框上方常驻**时间线**进度条。点开可在**任务**与**时间脉络**两栏自由切换：将阶段报告、任务演进与讨论按时间轴归簇呈现（支持按类型筛选、钻取任务详情与报告详情、查看层级/进度/权重/工作时长与工具调用次数）；支持直接对单个任务或整个计划点**暂停 / 恢复**、调整**优先级**，或在任务与报告上发送**留言**，DSH 会在安全节点读取并回应。
- **连接器与 MCP、按对话开关团队与远程执行主机。**
  - **连接器与 MCP**：插件页新增集中入口，统一查看飞书、钉钉、Notion 等官方连接器登录账号与主机 MCP 服务器状态（工具数、授权与凭据状态），支持一键**测试连接**与**重启**。
  - **按对话开关团队模式**：智能体团队页支持针对当前对话单独**开启**或**关闭团队模式**，关闭后完整保留已有队友与任务板。
  - **执行在（执行主机）**：对话中可直接指定工具与文件读写运行在本机还是已保存的 SSH 远程电脑及目标目录，打通跨机协同。
  - **从 DeepSeek 导入对话、重启后恢复与已登录设备**：工作区菜单支持直接从主机已登录的 DeepSeek 账号导出并导入历史对话（或导入官方导出 ZIP）；主机重启后顶部横幅一键**重启后恢复**中断的对话；远程主机页可查看并远程踢出**已登录的设备**；账号与主机重要提醒顶部卡片直达。
- **可视化回复、交互卡片与 HTML 小应用。** 聊天回复全面支持边写边出的交互卡片：可当场拖动重算的**计算器**、**函数图**、**小测验**、**表单**、支持 Android 后台到点提醒的**计时器**、**待办清单**，以及直接在聊天里运行的 **HTML 小应用**；同步新增多种图表类型，图表与表格支持点击全屏放大、长按存图/分享/复制数据；AI 输出完整 ```` ```html ```` 代码块时可直接内嵌预览，页面报错支持一键让 AI 修复。
- **全屏编辑、按住说话、自定义对话字号与年度热力图。** 长按加号松手即可展开全屏编辑，保留原有输入栏简洁布局；新增**按住说话**与草稿选区语音听写；外观设置支持自定义 **8–32** 对话字号；抽屉「来过的日子」新增**「过去一年的对话」热力图**，一眼回顾全年相伴足迹。

#### 性能与体验优化

- **远程连接多网关对齐与长会话体验提升。** 全面对齐 DSH Remote 多网关路由、会话控制、上下文压缩、远程语音设置与媒体传输；酒馆生成长回复时补偿倒序列表高度、稳稳保持当前阅读位置不再自动拉回底部；修复失败回合支持直接点击继续/重试，文件搜索遇不可读目录清晰提示「结果不全」。
- **伙伴小屋、门廊与视觉细节全面打磨。** 伙伴小屋在记忆前进时保持完整会话不丢上下文；悬浮伙伴遵循像素宠物外观；门廊进一步增强推理模型起草名片与串门的兼容性，优化抗系统时间跳变、信箱等待与多端稳定性；修复 Android 折叠胶囊灰块与右侧按钮阴影硬边，优化提问卡草稿、工作区搜索与鲸屿触感；同步更新中英与鸿蒙内置使用说明。

### English

This major release upgrades DSH Go across all platforms to **DSH `0.3.0-rc.1`**, bringing Timeline & Activity Stream controls, Connectors & MCP management, remote execution hosts, streaming interactive cards and in-chat HTML mini-apps, full-screen composer editing, push-to-talk dictation, custom chat font sizing, and a past-year conversation heatmap. If DSH Go helps you, please consider [giving the repository a Star on GitHub](https://github.com/ccch1mneyyy/dsh-go) so more people can discover it!

#### New Features

- **Bundled engine upgraded to DSH `0.3.0-rc.1`.** Android, iOS, and HarmonyOS all move to **DSH `0.3.0-rc.1`** (with Android updating to Node.js `24.22.3` and Termux proot `5.1.107.105`), adopting the 0.3 protocol and 150-entry official slot catalog while staying compatible with `0.2.x` remote hosts. Media generation updates to `@ccch1mneyyy/dsh-media@0.3.3`, and HarmonyOS built-in shell commands (`sort`, `head`/`tail`, `rg`, `git`, `wc`, and more) gain broader compatibility.
- **Timeline & Activity Stream controls.** Multi-step runs on DSH 0.3.0 hosts display a live **Timeline** bar above the composer. Switch between **Tasks** and the chronological **Activity Stream** (clustering periodic reports, task revisions, and notes with type filters and drill-down task/report detail pages), **Pause** or **Resume** individual tasks or the whole plan at safe checkpoints, change **Priority**, or send **Notes** on tasks and reports for DSH to answer.
- **Connectors & MCP, per-chat Agent Teams, and execution hosts.**
  - **Connectors & MCP**: a dedicated hub under Plugins lists signed-in official connectors (Feishu, DingTalk, Notion, etc.) and host MCP servers with tool counts, auth status, **Test connection**, and **Restart**.
  - **Per-chat Team mode**: toggle Agent Teams on or off per conversation while preserving earlier teammates and tasks.
  - **Runs on (execution hosts)**: choose whether a conversation runs tools and file I/O on this device or on a saved SSH computer and folder.
  - **Import DeepSeek chats, After the restart, and Signed-in devices**: import historical DeepSeek chats into any workspace directly from the host's signed-in DeepSeek account or an exported ZIP; resume interrupted runs in one tap after a host restart; inspect and remotely sign out unrecognized **Signed-in devices**; and view important account or host notices right at the top.
- **Visual replies, interactive cards & HTML mini-apps.** Streaming interactive cards now include live-recalculating **calculators**, **function plots**, **quizzes**, **forms**, **timers** with background Android notifications, **checklists**, and in-chat **HTML mini-apps**, alongside new chart types, full-screen zoom for charts and tables, long-press save/share/copy, and inline previews for complete ```` ```html ```` code blocks with one-tap error fixing.
- **Full-screen editor, push-to-talk, custom font sizes & yearly heatmap.** Hold and release the `+` button for full-screen editing without cluttering the composer; dictate with push-to-talk or straight into a draft selection; customize chat font size from **8 to 32**; and browse the new **past-year conversation heatmap** inside **Days you came by**.

#### Improvements & Fixes

- **Remote alignment & smoother long conversations.** Aligned DSH Remote multi-gateway routing, session controls, compaction, remote speech settings, and media transfers; Tavern now keeps your reading position steady during long streaming replies instead of pulling to the bottom; failed turns offer one-tap continue/retry, and file searches note when unreadable folders leave results incomplete.
- **Companion Cabin, Porch & visual polish.** Companion Cabin keeps her full session intact as memory advances; floating companion respects pixel-pet styling; Porch improves reasoning-model compatibility for card drafts and visits alongside wall-clock jump resilience and mailbox reliability; fixed Android collapsed-capsule and button-shadow artifacts, refined question-card drafts, workspace search, and Whale Island haptics; and updated all bundled guides (EN/ZH/HarmonyOS).

## 1.2.25-resultonly.1 · 2026-12-13

### 中文

- **上游同步。** 合并上游 `main` 自 `b66517c7e`（1.8.2 合并终点）以来的 40 个提交（1516 个文件，+109853/−37076），到 `c38c48e12`：
  - **内置引擎升级到 DSH 0.3.0-rc.1。** Android 运行时的 Node.js 同步更新到 `24.22.3`，引擎补丁 pin 随 rc.1 重建并通过补丁测试。
  - **对话与团队面板。** 新增全屏编辑、按住说话和自定义对话字号；团队面板、工作区切换与子代理名册按 0.3 语义重做，0.2.3 时期的团队兼容补丁被上游吸收。
  - **伙伴房间。** 她在房间里的完整会话得以保留（上游 #3576）。
  - **指南。** 补充 DSH 0.3.0 的功能说明（上游 #3583）。
- **Remote 插件同步。** 上游 `main` 从 `3888e53e`（v0.6.10）同步到 `85e975c2`（148 个提交、493 个文件；`0.6.11` 尚未发版），App pin 保持 `v0.6.10`，result-only 补丁在该 pin 上重建通过；继续保留侧栏 36×36 图标入口与更新提示跟随本仓库 pin 的 fork 定制。
- **版本与文档。** 版本对齐到 `1.2.25-resultonly.1`，同步 `app_info.dart`、两套用户指南标头与更新日志，并重新生成 dsh-go-guide 技能。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** Flutter 3.47.7 `pub get --enforce-lockfile`、`flutter analyze`；agents/chat 逻辑用例通过，本机 198 个 golden 为 macOS 渲染差异，以 Linux 重画基线为准；`dsh_client` analyze 干净，测试除 3 个与基线相同的伙伴日志用例外通过；`dsh_remote` 714 通过、4 跳过；runtime 补丁测试通过；l10n 与指南生成物检查、CI 结果见 Release 说明。

### English

- **Upstream sync.** Merged 40 commits (1,516 files, +109,853/−37,076) from upstream `main` since `b66517c7e` (the 1.8.2 merge point) through `c38c48e12`:
  - **Bundled engine upgraded to DSH 0.3.0-rc.1.** The Android runtime moves to Node.js `24.22.3`, and the engine patch pins are rebuilt against rc.1 and pass the patch tests.
  - **Chat and team panel.** Full-screen editing, press-and-hold voice and custom chat font sizes; the team panel, workspace switching and subagent roster follow the 0.3 semantics, and the 0.2.3-era team compatibility patch is absorbed upstream.
  - **Companion room.** Her full session is preserved inside the room (upstream #3576).
  - **Guide.** DSH 0.3.0 features are documented (upstream #3583).
- **Remote plugin sync.** Upstream `main` moved from `3888e53e` (v0.6.10) to `85e975c2` (148 commits, 493 files; `0.6.11` is unreleased), so the app pin stays at `v0.6.10` and the result-only patch is rebuilt on that pin; the fork's 36×36 sidebar icon entry and update hint following this repository's pin are kept.
- **Version and docs.** Aligned to `1.2.25-resultonly.1`: `app_info.dart`, both user-guide headers and the changelog, then regenerated the dsh-go-guide skill.
- **Fork changes kept.** Result-only sync, the personal update feed, and their docs and runtime patches.
- **Verification.** Flutter 3.47.7 `pub get --enforce-lockfile`, `flutter analyze`; agent/chat logic tests pass and 198 local golden pixel diffs come from macOS rendering, with the Linux re-rendered baseline authoritative; `dsh_client` analyzes clean and its tests pass except the same 3 companion-journal cases as the baseline; `dsh_remote`: 714 passed, 4 skipped; runtime patch tests pass; l10n and guide generated-file checks and CI results are in the release notes.

## 1.2.24-resultonly.1 · 2026-12-11

### 中文

- **上游同步。** 合并上游 `main` 自 `8684eaee4`（1.8.1 的合并终点）以来的 28 个提交（1301 个文件，+44680/−42034），到 `b66517c7e`（1.8.2 及其后续修复）：
  - **伙伴门廊真实对聊。** 派她出门串门时，两位伙伴会在各自手机上用各自的模型你来我往聊满 4 句，消息经加密盲信箱异步传递，双方无需同时在线；对方版本较旧、关闭亲自接待、开启深潜或超过一天未回话时，本机仍会优雅收尾并送达兼容旧版的明信片。门廊新增「她自己接待客人」（默认开启）与「串门时可以聊起你们的事」（默认关闭），串门结束后双方伙伴各自把这次串门记进记忆。
  - **精简模式。** 首次运行选好本机或远程主机后新增「要精简一点吗？」引导，可收起伙伴小屋、酒馆、桌宠、鲸屿卡片与社区；在 **设置 › 界面 › 精简模式** 中随时单项恢复，老用户升级后默认保持原有界面。
  - **纸面鲸屿卡片与更精致的 3D 盒庭。** 分享卡片重绘为 3:4 纸面海报：双线边框与四角星标、透明底立体盒庭剪影、每座主题小屋专属短句、带仓库二维码的齿孔邮票与 6 种主题纸色；盒庭界面统一衬线标题、单行底部控件与更柔和的加载过渡。
  - **双源插件市场与创意工坊双列改版。** 插件市场拆成互不阻塞的 **DSH Go 市场** 与 **社区目录** 双视图（10 大分类、18 个多选标签、收录 113 款插件），新增安装量统计、点赞、多维度排序与匿名口碑短签；创意工坊改为双列视觉网格，支持分类排序、创作者里程碑徽章、主题包免落盘实时预览与离线可导出的桌搭分享码。
  - **对话轨迹与消息时间。** 对话详情的「轨迹」升级为轮次目录：点卡片可直接跳回聊天中的那一轮（自动加载更早历史并高亮落点），点箭头独立展开或收起步骤；聊天里轻点任意消息即可展开发送时间（AI 回复附模型名）。
  - **官方下载渠道提示。** 首次启动与升级后新增安全提示页，列出唯一官方 GitHub 仓库、官方网站与作者主页，提醒防范盗版站点与篡改安装包。
  - **稳定加固。** 同一结契码 30 分钟内可连续接待多位好友，邻居支持搜索与置顶，任意一方重装后结契可修复；分享 worker 支持撤回未完成投稿、修正内测密钥过期时间，发版脚本在检查失败时停止；上游文档清理并重建架构图。
- **Remote 插件同步。** 上游 `main` 从 `8e567efb` 同步到 `2c4f5df6`（52 个提交，289 个文件），含 RpcRouter 声明式路由表、移动端停止与分享处理、共享图片隔离等修复；上游最新 release 仍为 `v0.6.9`（`f453609f`），`packages/plugin` 的 `0.6.10` 尚未发版，App pin 保持 `v0.6.9`，不重做 result-only 补丁。
- **运行时。** `runtime/build-runtime.sh` 的 proot pin 从 `5.1.107.104` 升到 `5.1.107.105`：外部镜像已移除旧包，新 pin 的 deb 与源码 sha256 均已在线复核，deb 内 `usr/bin/proot` 与 `usr/libexec/proot/loader` 路径未变。
- **版本与文档。** 版本对齐到 `1.2.24-resultonly.1`，同步 `app_info.dart`、两套用户指南标头与更新日志，并重新生成 dsh-go-guide 技能。
- **已知功能缺口。** 仓库与密钥目录仍没有 companion pack，本轮 APK 以 `--no-companion` 构建；鸿蒙的视频壁纸/启动视频、手机脚本回放与任务耗时导出仍未验证。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** Flutter 3.47.7 `pub get --enforce-lockfile`、`flutter analyze`；全量 Flutter 测试本机 17,662 通过、379 跳过，1,025 个 golden 像素差异属 macOS 本机渲染，以 Linux 重画产物为准；2 个 companion 流式状态用例在首轮 Linux 分片超时，重跑与本地各 3 次均通过（慢 runner 抖动，测试未改）；`dsh_client` 2,750 通过、52 跳过、3 个与基线 `a66dbb537` 相同的伙伴日志用例失败；`dsh_remote` 675 通过、4 跳过；runtime 单元测试 139 通过、4 跳过；文档卫生与生成物检查；APK 构建与签名校验；安装启动冒烟见 Release 说明。

### English

- **Upstream sync.** Merged 28 commits (1,301 files, +44,680/−42,034) from upstream `main` since `8684eaee4` (the 1.8.1 merge point) through `b66517c7e` (1.8.2 plus its follow-up fixes):
  - **Companion porch conversations.** When she visits a neighbour, both companions now talk through four turns on their own phones with their own models, carrying messages asynchronously through the encrypted blind mailbox so neither phone has to be online; if the other side is on an older version, has reception off, is deep-diving or has not replied within a day, the visit still winds down gracefully and delivers an older-version-compatible postcard. The porch gains "she hosts guests herself" (on by default) and "visits may mention your shared moments" (off by default), and afterwards both companions write the visit into their own memories.
  - **Slim mode.** After picking a local or remote host on first run, a "keep it lean?" step can hide the companion house, tavern, desktop pet, whale-island cards and community; each item can be restored under **Settings › Interface › Slim mode** at any time, and existing users keep their current interface after upgrading.
  - **Paper whale-island cards and a finer 3D box garden.** The share card is redrawn as a 3:4 paper poster: double borders and corner stars, a transparent 3D box-garden silhouette, a line for each themed house, a perforated stamp with the repository QR code and six paper colours; the box garden gains unified serif titles, single-row bottom controls and softer loading transitions.
  - **Dual-source plugin market and a two-column workshop.** The market splits into non-blocking **DSH Go market** and **community directory** views (10 categories, 18 multi-select tags, 113 plugins) with install counts, likes, multiple sort orders and anonymous short reviews; the workshop becomes a two-column grid with category sorting, creator milestone badges, theme-pack previews without writing to disk, and offline-exportable setup share codes.
  - **Trajectory and message times.** The trajectory in conversation details becomes a turn directory: tap a card to jump back to that turn in the chat (earlier history loads automatically and the landing spot is highlighted), and tap the arrow to expand or collapse steps; tap any message in the chat to reveal its send time (AI replies include the model name).
  - **Official download channels.** First launch and each upgrade now show a safety page naming the only official GitHub repository, official website and author page, warning about counterfeit sites and tampered installers.
  - **Hardening.** One pairing code now serves several friends for 30 minutes, neighbours can be searched and pinned, and pairing repairs itself after either side reinstalls; the share worker supports withdrawing unfinished workshop submissions, corrects beta-key expiry dates, and release scripts stop on failed checks; upstream docs were cleaned up and the architecture map rebuilt.
- **Remote plugin sync.** Upstream `main` moved from `8e567efb` to `2c4f5df6` (52 commits, 289 files): a declarative RpcRouter route table, mobile stop and share handling, isolated shared images and other fixes. Upstream still releases only through `v0.6.9` (`f453609f`); `0.6.10` in `packages/plugin` is unreleased, so the app pin stays at `v0.6.9` and the result-only patch is not rebuilt.
- **Runtime.** The proot pin in `runtime/build-runtime.sh` moves from `5.1.107.104` to `5.1.107.105`: the external mirror dropped the old package, and the new deb and source archive hashes were verified online; the `usr/bin/proot` and `usr/libexec/proot/loader` members inside the deb are unchanged.
- **Version and docs.** Aligned to `1.2.24-resultonly.1`: `app_info.dart`, both user-guide headers and the changelog, then regenerated the dsh-go-guide skill.
- **Known gaps.** The repo and keystore directory still have no companion pack, so this APK is built with `--no-companion`; HarmonyOS video wallpaper/startup video, phone script replay and task-duration export remain unverified.
- **Fork changes kept.** Result-only sync, the personal update feed, and their docs and runtime patches.
- **Verification.** Flutter 3.47.7 `pub get --enforce-lockfile`, `flutter analyze`; the full Flutter suite locally: 17,662 passed, 379 skipped, with 1,025 golden pixel diffs from local macOS rendering (Linux re-renders are authoritative); 2 companion stream-state cases timed out on the first Linux shard, then passed on rerun and in 3 local runs each (slow-runner jitter, tests unchanged); `dsh_client`: 2,750 passed, 52 skipped and the same 3 companion-journal failures as baseline `a66dbb537`; `dsh_remote`: 675 passed, 4 skipped; runtime unit tests: 139 passed, 4 skipped; docs hygiene and generated-file checks; APK build and signature checks; install/launch smoke in the release notes.

## 1.2.23-resultonly.1 · 2026-12-10

### 中文

- **上游同步。** 合并上游 `main` 自 `276e39655`（1.2.22 的合并终点）以来的 36 个提交（549 个文件，+42328/−1353），到 `8684eaee4`（1.8.1）：
  - **伙伴门廊（Companion porch）。** 邻居、来访、明信片与邮箱的整套流程：草稿跟随伙伴切换、配对被撤回后的扫描、拜访与回礼、邮箱检查与过期扫描，以及按字素安全处理的卡片草稿和电话号码脱敏等修复。
  - **伙伴房间。** 把她放在玻璃球中央并支持在球内移动，记住上次的视角。
  - **安卓工作区共享。** 新增 SAF Ubuntu 工作区共享与 rootfs 维护模式（#3319），并完善 tawcroot 回退归因、池处理与启动缓存清理。
  - **酒馆（Tavern）。** 合并 35 个画布、岛屿、预设与 MVU 修复及性能更新。
  - **抽屉与来过的日子。** 在线人数换成日历，并在「来过的日子」显示 GitHub star 数。
  - **分享 worker。** 支持 If-Range、缓存查找规范化、大小写不敏感 Bearer、主题返工预览与更安全的上传。
  - **界面修复。** 新对话底栏的硬边界线与 BackdropVeil 羽化接缝、视频壁纸接缝、门廊/酒馆第三方模型和她的模型行。
  - **鸿蒙。** 增加在 GitHub 公共 runner 上构建未签名 HAP 的工作流。
- **Remote 插件同步。** 上游 `main` 从 `66568a34` 同步到 `8e567efb`（12 个提交，48 个文件），含 server/store 安全加固、Markdown 增量解析、工作区文件预览、客户端控制与 ACP 虚拟 harness、Noise/ChaCha 等修复；上游仍只发布到 `v0.6.9`，`packages/plugin/package.json` 的 `0.6.10` 尚未发版，App pin 保持 `v0.6.9`（`f453609f`），不重做 result-only 补丁。
- **版本与文档。** 版本对齐到 `1.2.23-resultonly.1`，同步 `app_info.dart`、两套用户指南标头与更新日志，并重新生成 dsh-go-guide 技能。
- **已知功能缺口。** 仓库与密钥目录仍没有 companion pack，本轮 APK 以 `--no-companion` 构建；鸿蒙的视频壁纸/启动视频、手机脚本回放与任务耗时导出仍未验证；上游内测通道不随个人版发布。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** Flutter 3.47.7 `pub get --enforce-lockfile`、`flutter analyze`；全量 Flutter 测试本机 17,320 通过、373 跳过，1,015 个 golden 像素差异属 Linux 基线、由 Linux 重画后交 CI 复核；`dsh_client` 2,736 通过、52 跳过、3 个在基线同样失败的伙伴日志用例；`dsh_remote` 675 通过、4 跳过；指南与文案检查；APK 构建与签名校验；安装启动冒烟见 Release 说明。

### English

- **Upstream sync.** Merged 36 commits (549 files, +42,328/−1,353) from upstream `main` since `276e39655` (the 1.2.22 merge point) through `8684eaee4` (1.8.1):
  - **Companion porch.** Neighbors, visits, postcards and the mailbox: drafts follow a companion switch, pairing scans after a withdrawal, visits and return gifts, mailbox checks and expiry scans, plus grapheme-safe card drafts and phone-number masking.
  - **Companion room.** Centre her in the glass ball, let her be moved inside it, and remember her view.
  - **Android workspace sharing.** SAF Ubuntu workspace sharing and a rootfs maintenance mode (#3319), with tawcroot fallback attribution, pool handling and boot-cache teardown refined.
  - **Tavern.** 35 canvas, island, preset and MVU fixes plus performance updates.
  - **Drawer and 来过的日子.** Your days instead of the online count, and the GitHub star count in 来过的日子.
  - **Share worker.** If-Range, normalized cache lookups, case-insensitive Bearer, theme rework previews and safer uploads.
  - **UI fixes.** The new-chat footer seam and BackdropVeil feathering seam, video wallpaper seam, third-party models for the porch and tavern, and her model row.
  - **HarmonyOS.** A public GitHub-hosted workflow that builds an unsigned HAP.
- **Remote plugin sync.** Upstream `main` moved from `66568a34` to `8e567efb` (12 commits, 48 files): server/store hardening, incremental Markdown parsing, the workspace file viewer, client control, the ACP virtual harness and Noise/ChaCha fixes. Upstream still releases only through `v0.6.9`; `0.6.10` in `packages/plugin/package.json` is unreleased, so the app pin stays at `v0.6.9` (`f453609f`) and the result-only patch is not rebuilt.
- **Version and docs.** Aligned to `1.2.23-resultonly.1`: `app_info.dart`, both user-guide headers and the changelog, then regenerated the dsh-go-guide skill.
- **Known gaps.** The repo and keystore directory still have no companion pack, so this APK is built with `--no-companion`; HarmonyOS video wallpaper/startup video, phone script replay and task-duration export remain unverified; the upstream beta channel is not part of the personal build.
- **Fork changes kept.** Result-only sync, the personal update feed, and their docs and runtime patches.
- **Verification.** Flutter 3.47.7 `pub get --enforce-lockfile`, `flutter analyze`; the full Flutter suite locally: 17,320 passed, 373 skipped, with 1,015 golden pixel diffs belonging to the Linux baseline, re-rendered on Linux and checked by CI; `dsh_client`: 2,736 passed, 52 skipped and the same 3 companion-journal failures as the baseline; `dsh_remote`: 675 passed, 4 skipped; guide and l10n checks; APK build and signature checks; install/launch smoke in the release notes.

## 1.2.22-resultonly.1 · 2026-12-09

### 中文

- **上游同步。** 合并上游 `main` 自 `6326eae0b`（1.2.20 的合并终点）以来的 9 个提交（150 个文件，+7327/−1069），到 `276e39655`：
  - **伙伴（Companion）。** 7 个修复：损坏的屏幕与用量日志按表按行恢复可读记录、等待其他进程释放句柄、隔离的 WAL 随文件保留；Host 用量在归档替换、只读归档和时钟回拨后仍能结算并唤醒；屏幕台词在编辑后保留已读行、按显示文本朗读，不可见行不入账；会话/房间重命名、重启与时钟跳变后保留模型、通知上限与小组件快照；忙碌检查时等待中的原始消息保持在前，其他进程写入的 Host 用量会通知已打开的 room。
  - **聊天渐进模糊（#3273）。** 换成 Impeller 连续着色器并按羽化对齐，消除聊天顶底栏渐进模糊的硬边界。
  - **鲸屿（#3234）。** 窗外光束不再穿墙，页面自带的 HUD 收起，海报与小屋观感重做。
  - **运行时补丁。** 新增伙伴屏幕行回执补丁与 6 个 piai 用量/断连补丁，`pins.json` 与 `series` 同步更新。
- **版本与文档修正。** 1.2.21 发版时只改了 `app/pubspec.yaml`，`app/lib/state/app_info.dart` 与用户指南仍停在 1.2.20，导致 `guide_sync.py --check` 失败、main 的 CI 在「Generated files, tooling, SDK, web」一项失败；本版把这四处一起对齐到 1.2.22，并恢复 CI。1.2.21 没有独立的更新日志条目，一并记在这里。
- **已知功能缺口。** 仓库与密钥目录仍没有 companion pack，本轮 APK 以 `--no-companion` 构建；Remote 插件上游 `main` 从 `6d720116` 同步到 `66568a34`（16 个提交，含 #828/#834/#835 安全加固），但上游仍只发布到 `v0.6.9`，`packages/plugin/package.json` 的 `0.6.10` 尚未发版，按发版规则 App pin 保持 `v0.6.9`（`f453609f`），不重做 result-only 补丁；鸿蒙的视频壁纸/启动视频、手机脚本回放与任务耗时导出仍未验证；上游内测通道不随个人版发布。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** Flutter 3.47.7 `pub get --enforce-lockfile`、`flutter analyze`、受影响 Flutter 用例（本机 2,107 通过、30 跳过；3 个伙伴日志隔离用例在合并前基线同样失败；全量由 Linux CI 分片复核）、`dsh_client` 除 3 个在基线同样失败的 `/dev/fd` 用例外通过（4 跳过）、`dsh_remote` 674 通过 4 跳过、`tooling` 单元测试（1 个本机 macOS `stat -c` 用例外通过）、指南与文案检查；APK 构建与签名校验；安装启动冒烟见 Release 说明。

### English

- **Upstream sync.** Merges 9 commits (150 files, +7327/−1069) from upstream `main` since `6326eae0b` (the endpoint of 1.2.20) to `276e39655`:
  - **Companion.** Seven fixes: damaged screen and usage journals recover readable rows table by table and row by row, wait for another process to release its handle, and keep an isolated WAL beside the set-aside file; Host usage still settles and wakes after an archive replacement, a read-only archive or a clock rollback; screen lines keep their read rows after edits, are spoken from the displayed text, and invisible rows never enter the ledger; models, notice caps and widget snapshots survive session/room renames, restarts and clock jumps; while a busy check runs, waiting originals stay in front, and Host usage written by another process notifies the open room.
  - **Chat progressive blur (#3273).** Switches to an Impeller continuous shader aligned with the feather, removing the hard edge at the top and bottom chat chrome.
  - **Whale Island (#3234).** Window light shafts no longer pass through walls, the built-in HUD is folded away, and the poster and cottage look are reworked.
  - **Runtime patches.** Adds the companion screen-line receipt patch and six piai usage/disconnect patches with synchronized `pins.json` and `series`.
- **Version and docs fix.** The 1.2.21 release only bumped `app/pubspec.yaml`; `app/lib/state/app_info.dart` and the user guide still said 1.2.20, which failed `guide_sync.py --check` and the "Generated files, tooling, SDK, web" job on `main`. This release aligns all four places to 1.2.22 and restores CI. 1.2.21 has no changelog entry of its own and is recorded here.
- **Known gaps.** Neither the repository nor the key directory has the companion pack, so this APK is built with `--no-companion`; the Remote plugin upstream `main` moves from `6d720116` to `66568a34` (16 commits, including the #828/#834/#835 security hardening), but upstream still only releases `v0.6.9` while `packages/plugin/package.json` already says `0.6.10` without a release, so by the release rules the App pin stays at `v0.6.9` (`f453609f`) and the result-only patch is not rebuilt; HarmonyOS video wallpapers/launch videos, phone-script replay and task-timing export remain unverified; the upstream preview channel does not ship in this personal release.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** Flutter 3.47.7 `pub get --enforce-lockfile`, `flutter analyze`, the affected Flutter cases (2,107 passed and 30 skipped locally; three companion journal isolation cases fail the same way on the pre-merge baseline, with the full suite rechecked by Linux CI shards), `dsh_client` (all but three `/dev/fd` cases that fail the same way on the baseline, 4 skipped), `dsh_remote` 674 passed and 4 skipped, `tooling` unit tests (all but one pre-existing macOS `stat -c` case), and the guide and localization checks; the APK is built and its signature verified; install/launch smoke results are in the Release notes.
## 1.2.20-resultonly.1 · 2026-12-08

### 中文

- **上游同步。** 合并上游 `main` 自 `fd511b764`（1.2.19 的合并终点）以来的 59 个提交（683 个文件，+65058/−9535），到 `6326eae0b`：
  - **酒馆（Tavern）。** 约 40 个画布与岛屿修复：消息只构建可见行、复用显示样式与草稿、按楼层读取并释放离屏渲染器与订阅，重开后保留阅读位置；变量写入乱序时读取保持最新，脚本按钮、事件注册与音频面板绑定所属画布；世界书条目减少克隆，正则预算只扫描一次；兼容旧 WebKit 样式，舞台页面跟随系统字号。
  - **伙伴（Companion）。** 损坏的屏幕与用量日志按表按行恢复可读记录，被其他进程持有的日志等待句柄释放，已提交的 WAL 随隔离文件保留；Host 用量在归档替换或只读期间保留并重试，回复写入遇到损坏日志会向调用方报错且下次可重试；屏幕台词按显示文本朗读，离开房间取消空闲回复；会话重新绑定兼容 1.7.0 之前的绑定，屏幕记忆权限在展示时申请、重启后恢复采样。
  - **鲸屿（Whale Island）。** 新增 3D 盒庭藏品、原生毛玻璃入口与全球顺号发号服务；界面按原生风格重做，去掉「漫游别人家的小屋」，修复窗口光束穿墙。
  - **全栈性能与架构（#3177）。** 聊天、酒馆、远程、UI/GPU、冷启动与运行时优化；新增 OKLCH 主题、语义色与表面层，引擎设置 schema 字段与分节，诊断密钥打码、媒体格式与链接路由等模块。
  - **动效与壁纸（#3194）。** 修复伙伴小屋底栏液态动效、聊天渐进模糊与壁纸表面和谐，新增可选动效细节、文本微光与流式动效。
  - **测试与修复。** 对齐酒馆分页、页面性能与 WebView 设置测试，补齐主分支回归修复。
- **已知功能缺口。** 仓库与密钥目录仍没有 companion pack，本轮 APK 以 `--no-companion` 构建；Remote 插件上游 `main` 从 `4ddc4338` 同步到 `6d720116`（1 个提交，限制 Antigravity 全文读取），`packages/plugin/package.json` 已是 `0.6.10` 但未发布 `v0.6.10` tag/release，按发版规则 App pin 保持 `v0.6.9`（`f453609f`），不重做 result-only 补丁；鸿蒙的视频壁纸/启动视频、手机脚本回放与任务耗时导出仍未验证；上游内测通道不随个人版发布。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** Flutter 3.47.7 `pub get --enforce-lockfile`、`flutter analyze`、Flutter 全量测试（本机 16,724 通过、359 跳过；失败项为 golden 像素对比，以及 5 个依赖 Linux `/proc` 的伙伴日志用例、3 个品牌字体度量用例和 3 个 Node/macOS 的 `ui_config` 用例；品牌与 `ui_config` 用例已在合并前 `fd511b764` 基线上复现同类失败，golden 与平台用例由 Linux CI 复核）、三个 Dart 包全量测试（`dsh_client` 2,650 通过、`dsh_remote` 674 通过、`dsh_tavern` 3,800 通过，另有 3 个 macOS `/dev/fd` 与 1 个 `/private/var` 路径用例为环境差异）、指南与文案检查；runtime 由 Runtime workflow 重出；APK 构建与签名校验；安装启动冒烟结果见 Release 说明。

### English

- **Upstream sync.** Merges 59 commits (683 files, +65058/−9535) from upstream `main` since `fd511b764` (the endpoint of 1.2.19) to `6326eae0b`:
  - **Tavern.** About 40 canvas and island fixes: messages build only visible rows, display styles and drafts are reused, floors are read on demand and offscreen renderers and subscriptions are released while the reading position survives reopening; variable reads stay current when writes arrive out of order, and script buttons, event registration and the audio panel bind to their owning canvas; worldbook entries clone less and regex budgets scan once; older WebKit styles stay compatible and stage pages follow the system text scale.
  - **Companion.** Damaged screen and usage journals recover readable rows table by table and row by row, journals held by another process wait for that handle to be released, and a committed WAL stays with the set-aside file; Host usage survives an archive replacement or a read-only archive and is retried, reply writes report a damaged journal to the caller and can retry later; screen lines are spoken from the displayed text and leaving a room cancels idle replies; session rebinding adopts pre-1.7.0 bindings, screen-memory permission is requested when shown and sampling resumes after a restart.
  - **Whale Island.** Adds 3D box-garden collectibles, a native frosted entry and a global serial-number claim service; the UI is rebuilt in the native style, roaming other people's rooms is removed, and window light shafts no longer pass through walls.
  - **Full-stack performance and architecture (#3177).** Optimizations across chat, tavern, remote, UI/GPU, cold start and the runtime; adds the OKLCH theme, semantic colors and surface layers, engine-settings schema fields and sections, diagnostics secret masking, media formats and link routing.
  - **Motion and wallpaper (#3194).** Fixes the companion-room bottom-bar fluid motion, chat progressive blur and wallpaper surface harmony, and adds optional motion detail, text shimmer and streaming motion.
  - **Tests and fixes.** Aligns tavern paging, page performance and WebView settings tests, and brings main back to green.
- **Known gaps.** Neither the repository nor the key directory has the companion pack, so this APK is built with `--no-companion`; the Remote plugin upstream `main` moves from `4ddc4338` to `6d720116` (one commit bounding Antigravity transcript reads) while `packages/plugin/package.json` already says `0.6.10` without a released `v0.6.10` tag/release, so by the release rules the App pin stays at `v0.6.9` (`f453609f`) and the result-only patch is not rebuilt; HarmonyOS video wallpapers/launch videos, phone-script replay and task-timing export remain unverified; the upstream preview channel does not ship in this personal release.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** Flutter 3.47.7 `pub get --enforce-lockfile`, `flutter analyze`, the full Flutter suite (16,724 passed and 359 skipped locally; the failures were golden pixel comparisons plus five companion journal cases that depend on Linux `/proc`, three brand font-metric cases and three Node/macOS `ui_config` cases, with the brand and `ui_config` cases reproduced on the pre-merge `fd511b764` baseline and the golden and platform cases left to Linux CI), full tests for all three Dart packages (`dsh_client` 2,650 passed, `dsh_remote` 674 passed, `dsh_tavern` 3,800 passed, with three macOS `/dev/fd` and one `/private/var` path case as environment differences), and the guide and localization checks; the runtime is rebuilt by the Runtime workflow; the APK is built and its signature verified; install/launch smoke results are in the Release notes.
## 1.2.19-resultonly.1 · 2026-12-07

### 中文

- **上游同步。** 合并上游 `main` 自 `97f76d7c5`（1.2.18 的合并终点）以来的 97 个提交（全部为非合并提交），到 `0c6e3688c`（296 个文件，+27367/−1818）：
  - **酒馆（Tavern）。** 约 80 个性能与正确性提交：角色卡 PNG 元数据直接投影与写回，滑动文档只校验当前项，用量查询在最后一个读取者离开后停止；恢复日志、正则读取器、分组进度、提示词标识索引与拖拽顺序在重开后保持；CHARX 解压缓冲、资源 data URI、JSONL 字段与脚本消息视图复用，导入的对话不再按头部切分；书签编辑落到已加载的对话状态，代理对在导入导出中保持；MVU 变量、补丁与 schema 扫描减少克隆和重复解析；画布前端隔离到独立文档并回收离屏帧，字体样式在前端文档就绪后加载；搜索按物理消息 ID 命中，世界书同优先级条目保持来源顺序。
  - **伙伴（Companion）。** 12 批修复：看屏行、回复与角色切换在写锁下按序落盘，Host 用量日志按宿主与锁结算，未应用的写入可以重试；预检结算、损坏回执清理、SSE 分隔符与部分 OpenAI 用量；评分按子句，提醒日期与上下文租约；Full 模式空回复与重试去重，本地日整理可续做。
  - **DS Bot。** 单聊和群聊里长按选中文字即可「引用」，引文随下一条消息发送；群聊引文中的 `@` 不会重新通知成员。
  - **手机操控。** 新增「导入手机技能」：选择单个 UTF-8 Markdown（`SKILL.md`），预览适用应用与脱敏后的五节正文，确认后存为试用技能；不覆盖同名技能或草稿，也不导入回放脚本。
  - **设置与社交。** 新增 3D 体素 Stargazer 铭牌、作者彩蛋页与社交设计说明（`docs/design/companion-social.md`）。
  - **鸿蒙与认证。** 修复鸿蒙本地附件持久化与 JPEG 扫描；ChatGPT 请求在 token 被拒后可以恢复。
  - **运行时补丁与 CI。** 新增 4 个上游运行时补丁（伙伴初始 provider 拒绝、PIA Anthropic 初始拒绝、部分 OpenAI 用量、responses completed 断连），pins/series 同步更新；CI 重新平衡 Flutter 分片、增加 iOS `archive_only` 并修复自托管 runner 缓存。
- **已知功能缺口。** 仓库与密钥目录仍没有 companion pack，本轮 APK 以 `--no-companion` 构建；Remote 插件上游 `main` 从 `1b4e2c78` 同步到 `4ddc4338`（16 个提交，仅移动端界面），`packages/plugin/package.json` 仍是 `0.6.10` 且未发布 `v0.6.10` tag/release，按发版规则 App pin 保持 `v0.6.9`（`f453609f`），result-only 补丁与宿主插件包不重做，这些插件界面改动不随本版 App 发布；鸿蒙的视频壁纸/启动视频、手机脚本回放与任务耗时导出仍未验证；上游 `v1.7.0-run.1` 内测通道不随个人版发布。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** Flutter 3.47.7 `pub get --enforce-lockfile`、`flutter analyze`、Flutter 全量测试（本机 16,120 通过、359 跳过；失败项为 golden 像素对比，以及 3 个与本机 Node/macOS 环境相关的 `ui_config` 用例——它们在合并前的 `main` 上同样失败；golden 与平台用例由 Linux CI 复核）、三个 Dart 包全量测试（`dsh_client` 2,492 通过、`dsh_remote` 670 通过、`dsh_tavern` 3,787 通过，另有 1 个 macOS `/private/var` 路径用例在合并前即失败）、指南与文案检查；runtime 由 Runtime workflow 重出；APK 在模拟器上从 1.2.18 升级安装并启动。

### English

- **Upstream sync.** Merges 97 commits (all non-merge) from upstream `main` since `97f76d7c5` (the endpoint of 1.2.18) to `0c6e3688c` (296 files, +27367/−1818):
  - **Tavern.** About 80 performance and correctness commits: character-card PNG metadata is projected and written directly, a swipe document validates only the selected swipe, and usage queries stop once the last reader leaves; restore journals, regex readers, group progress, prompt identifier indexes and drag order survive reopening; CHARX inflate buffers, resource data URIs, JSONL fields and script message views are reused, and imported chats are no longer split after the header; bookmark edits land on the loaded chat state and surrogate pairs survive import/export; MVU variables, patches and schema scans clone and re-parse less; front-end canvases get their own documents and offscreen frames are recycled, with font styles loading after those documents are ready; search hits open by physical message ID and worldbook entries with equal priority keep source order.
  - **Companion.** Twelve batches of fixes: screen lines, replies and character switches land in order across write locks, Host usage journals settle per owner and lock, and unapplied writes can be retried; preflight settlement, damaged receipt cleanup, SSE separator bytes and partial OpenAI usage; scoring by clause, reminder dates and context leases; Full-mode empty replies and retry dedupe, and daily organizing can resume.
  - **DS Bot.** Long-press to select text and quote it in single or group chats; the quote rides with the next message, and an `@` inside a group quote does not notify members again.
  - **Phone control.** Adds "Import phone skill": pick one UTF-8 Markdown file (`SKILL.md`), preview its apps and redacted five-section body, and confirm it as a trial skill; it never overwrites a same-name skill or draft and never imports replay scripts.
  - **Settings and social.** Adds the 3D voxel Stargazer nameplate, the author easter-egg page and the social design notes (`docs/design/companion-social.md`).
  - **HarmonyOS and auth.** Repairs local attachment persistence and JPEG scanning on HarmonyOS; ChatGPT requests recover after a token rejection.
  - **Runtime patches and CI.** Adds four upstream runtime patches (companion initial provider rejection, PIA Anthropic initial rejection, partial OpenAI usage, responses completed disconnect) with synchronized pins/series; CI rebalances Flutter shards, adds iOS `archive_only` and fixes self-hosted runner caching.
- **Known gaps.** Neither the repository nor the key directory has the companion pack, so this APK is built with `--no-companion`; the Remote plugin upstream `main` moves from `1b4e2c78` to `4ddc4338` (16 commits, mobile UI only) while `packages/plugin/package.json` stays at `0.6.10` without a `v0.6.10` tag/release, so by the release rules the App pin stays at `v0.6.9` (`f453609f`), the result-only patch and host plugin bundle are not rebuilt, and those plugin UI changes do not ship with this App; HarmonyOS video wallpapers/launch videos, phone-script replay and task-timing export remain unverified; the upstream `v1.7.0-run.1` preview channel does not ship in this personal release.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** Flutter 3.47.7 `pub get --enforce-lockfile`, `flutter analyze`, the full Flutter suite (16,120 passed and 359 skipped locally; the failures were golden pixel comparisons and three `ui_config` cases tied to this machine's Node/macOS environment that fail the same way on pre-merge `main`, with goldens and platform cases rechecked by Linux CI), full tests for all three Dart packages (`dsh_client` 2,492 passed, `dsh_remote` 670 passed, `dsh_tavern` 3,787 passed with one macOS `/private/var` path case that already failed before the merge), and the guide and localization checks; the runtime is rebuilt by the Runtime workflow; the APK is installed as an upgrade from 1.2.18 and launched on an emulator.
## 1.2.18-resultonly.1 · 2026-12-06

### 中文

- **上游同步。** 合并上游 `main` 自 `6678a8c11`（1.2.17 的合并终点）以来的 18 个提交，到 `97f76d7c5`（394 个文件，+17021/−4384），包含 `v1.7.0`（`68de249c6`）：
  - **手机操控第 6–8 批。** 后台交接保留应用和任务进度，「接管」只作用于当前交接；任务屏随会话保留并在会话关闭或空闲时清理，死对端释放任务槽位，停放屏清理失败可在设置里重试；编号目标跨最近两屏有效，分页收集遵守每页绝对截止时间并把截断页报告为部分结果，可选编号动作不再撤销其他编号绑定；详情收集在每页补读紧凑前缀之外的列表，窗口已关闭时干净跳过；手机技能草稿在保存与重试中保留编辑，草稿通知直达该草稿，本地列表保持会话选择与稳定顺序，粘贴的技能统一换行；普通失败、拒绝确认或手动交接也能生成可审阅草稿（回放与评分仍走严格路径），两次点按只建议文本草稿、仍不可回放；评估工具复用指标与运行 id。
  - **伙伴。** 看屏行与记忆回执跨写锁和时钟变更保持一致；各适配器下的空看屏回复、重试去重与屏幕行索引；看屏检查新鲜度、本地日整理与存储满时的抽取重试；最终快照文本、Gemini 评分重试与邀请感知的抽取重试；带标点的时间标签后仍保留计时器/倒计时措辞；修复悬浮聊天回复在屏幕吐槽上反复循环。
  - **更新与域名。** 新增独立 `DSH Run` 内测构建与更新通道（本个人版发布的是正式通道，不含该内测包）；官网、分享页与下载域名迁移到 `chimneys.ai`，保留旧版分享深链兼容。个人更新源仍指向 GitHub 的 `GarinZ/dsh-Go`。
- **已知功能缺口。** 仓库与密钥目录仍没有 companion pack，本轮 APK 以 `--no-companion` 构建；Remote 插件上游 `main` 把 `packages/plugin/package.json` 提到 `0.6.10` 但仍未发布 `v0.6.10` tag/release，按发版规则 App pin 保持 `v0.6.9`（`f453609f`），result-only 补丁与宿主插件包不重做，新版 Remote 插件功能未随 App 发布；鸿蒙的视频壁纸/启动视频、手机脚本回放与任务耗时导出仍未验证；`DSH Run` 内测通道未随本版发布。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** Flutter 3.47.7 `pub get --enforce-lockfile`、`flutter analyze`、Flutter 全量测试（本机 15,972 通过、359 跳过；失败项为 1,007 个 golden 像素对比和 1 个 macOS 字体度量用例，golden 与平台用例如期由 Linux CI 复核）、两个 Dart 包全量测试（`dsh_client` 2,180 通过、`dsh_remote` 670 通过）、指南与文案检查；runtime 由 Runtime workflow 重出；APK 在模拟器上从 1.2.17 升级安装并启动。

### English

- **Upstream sync.** Merges 18 commits from upstream `main` since `6678a8c11` (the endpoint of 1.2.17) to `97f76d7c5` (394 files, +17021/−4384), including `v1.7.0` (`68de249c6`):
  - **Phone control batches 6–8.** A background handoff keeps the app and task progress in place and "Take over" only joins the handoff that offered it; task screens live with the conversation and are cleaned up when it closes or goes idle, a dead peer releases its slots, and failed parked-screen cleanup can be retried from settings; numbered targets stay valid across the last two screens, paged collection honours the per-page absolute deadline and reports truncated pages as partial, and optional numbered actions no longer revoke other bound numbers; detail collection reads lists beyond the compact prefix on every page and skips cleanly when a window has closed; phone-skill drafts keep edits during save and retry, a draft notification opens that draft, the local list keeps its session selection and stable order, and pasted skills normalise line endings; ordinary failures, declined confirmations and manual handoffs can now yield a reviewable draft (replay and scoring stay strict), two taps only suggest a text draft and still cannot replay; evaluation tooling reuses metrics and run ids.
  - **Companion.** Screen lines and memory receipts stay consistent across write locks and clock changes; empty screen replies across adapters, retry dedupe and screen-line indexes; screen-check freshness, local-day organize and storage-full extraction retries; final-snapshot text, scored Gemini retries and invitation-aware extraction retries; running-timer and countdown wording survives a punctuated time label; fixed her floating-chat answer looping over screen comments.
  - **Updates and domains.** Added the standalone `DSH Run` preview build and update channel (this personal release ships the stable channel, not that preview package); the home page, share links and download domains move to `chimneys.ai` while legacy share deep links stay compatible. The personal update feed still points at GitHub `GarinZ/dsh-Go`.
- **Known gaps.** Neither the repository nor the key directory has the companion pack, so this APK is built with `--no-companion`; upstream plugin `main` bumps `packages/plugin/package.json` to `0.6.10` but still has not cut a `v0.6.10` tag/release, so by the release rules the App pin stays at `v0.6.9` (`f453609f`), the result-only patch and host plugin bundle are not rebuilt, and the new Remote plugin features do not ship with the App; HarmonyOS video wallpapers/launch videos, phone-script replay and task-timing export remain unverified; the `DSH Run` preview channel does not ship in this release.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** Flutter 3.47.7 `pub get --enforce-lockfile`, `flutter analyze`, the full Flutter suite (15,972 passed and 359 skipped locally; the failures were 1,007 golden pixel comparisons and one macOS font-metric case, with goldens and platform cases rechecked by Linux CI), full tests for both Dart packages (`dsh_client` 2,180 passed, `dsh_remote` 670 passed), and the guide and localization checks; the runtime is rebuilt by the Runtime workflow; the APK is installed as an upgrade from 1.2.17 and launched on an emulator.
## 1.2.17-resultonly.1 · 2026-12-05

### 中文

- **上游同步。** 合并上游 `main` 自 `64f295f70`（1.2.16 的合并终点）以来的 67 个提交（全部非合并），到 `f4d19b554`（415 个文件，+35493/−3441）：
  - **对话。** 重新生成与「编辑后重发」的历史版本可在原处左右切换，提示词与回复各自的版本锚点、撤回与揭示保持同步。
  - **伙伴。** 伙伴小屋界面、动效与可自定义外观背景重做；屏幕吐槽记住当时看到的内容与应用名，Host 绑定的屏幕路由在重启后仍有效；安静/暂停可恢复，屏幕行失败会重试，Full 模式空回复有冷却，带重音的遗忘规则修复；看屏视觉失败时回退到文本。
  - **语音。** Android、iOS 与鸿蒙支持语音通话在后台与锁屏保持。
  - **手机操控。** 合入第 1–5 批：完成证据只看可见文字，失败/否定行不算完成；不确定的写入回读确认，原生写入独立校验；受保护页面（设置、DSH Go）只读/只打开，不点按不输入；坐标扫描与 OCR 目标对齐已发布的观测，刷新后的后台输入区域重新计算，应用限制应用到已知后台窗口；列表身份匹配包含原生类名，滚动回执报告实际解析到的列表；部分屏幕条件按已观测区域判断，坐标来源拒绝原因更明确，密钥检查限定在坐标路径；快速通道计划可恢复未知字段与越界等待；Android 17 后台显示启动恢复；《》标题按名称读取而不是行状态。
  - **技能。** 技能读取绑定到已记录的工具结果消息；本地运行时安装后重新读取技能；参数重命名经详情回读串行化，标签在重命名前后保持诚实；技能桥回复按 JSONL 帧检查大小；计划恢复警告不再进入技能回执；草稿票据在报价传输失败后释放；输入标签采集源分开清理；跨轮技能读取见证限定在当前请求内。
  - **运行时与 CI。** proot 升级到 5.1.107.104；CI 调整覆盖 Flutter 分片、运行时前缀缓存、发布 APK 工作流与外部 PR 定时关闭。
- **Remote 插件：只记录漂移。** 插件 `main` 从 `e5029364` 同步到 `3d0b3192`（16 个提交，197 个文件，+8089/−15335），含安全消息协商、工作区下载、授权的 Host Web 服务、传输升级 RPC 列表对齐、ACP 历史与名称修复、DS-Bot 允许列表 v0.4.6、Antigravity 监视器性能。上游在 `5016e3f5` 把 `packages/plugin/package.json` 提到 `0.6.10`，但仍未发布 `v0.6.10` tag/release；按发版规则，App 的 pin 保持 `v0.6.9`（`f453609f`），result-only 补丁与宿主插件包不重做。
- **已知功能缺口。** 视频壁纸与启动视频在鸿蒙上仍不可用；手机操控的脚本重放与任务耗时导出在鸿蒙上尚未验证；本轮仓库与密钥目录都没有 companion pack，APK 以 `--no-companion` 构建；本轮 Remote 插件的新功能（新版协商、工作区下载、Host Web 服务等）尚未随 App 发布。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** Flutter 3.47.7 `pub get --enforce-lockfile`、`flutter analyze`、非 golden 的 Flutter 全量测试（本机 14893 通过；失败项为 golden 像素或 macOS 平台差异，golden 与平台用例如期由 Linux CI 复核）、两个 Dart 包全量测试（`dsh_client` 2095 通过、`dsh_remote` 670 通过）、指南与文案检查；runtime 由 Runtime workflow 重出；APK 在模拟器上从 1.2.16 升级安装并启动。

### English

- **Upstream sync.** Merges 67 commits (all non-merge) from upstream `main` since `64f295f70` (the endpoint of 1.2.16) to `f4d19b554` (415 files, +35493/−3441):
  - **Chat.** Regenerate and edit-and-resend versions can be switched in place with arrows, keeping the prompt and reply version anchors, retractions and reveals in sync.
  - **Companion.** Reworked companion room UI, motion and customizable appearance/backgrounds; screen remarks remember what she saw plus the app name, and Host-bound screen routing survives restarts; quiet/pause recovery, screen-line retries, a Full-mode empty-reply cooldown and accented forgets are fixed; falls back to text when screen vision fails.
  - **Speech.** Android, iOS and HarmonyOS keep voice calls alive in the background and on the lock screen.
  - **Phone control.** Lands batches 1–5: completion evidence only counts visible text and excludes failed/negative rows; uncertain writes are read back and native writes are verified separately; protected pages (Settings, DSH Go) are only read/opened, never tapped or typed; coordinate scans and OCR targets align with published observations, refreshed background input regions are recomputed, and app restrictions apply to known background windows; list identity includes native class names and scroll receipts report the resolved list; partial screen conditions are judged on observed regions, coordinate source refusals are clearer, and secret checks are scoped to coordinate paths; fast-lane plans recover unknown fields and out-of-range waits; Android 17 background display startup is restored; 《》 titles are read as names rather than row status.
  - **Skills.** Skill reads bind to the logged tool result message; skills are reread after the local runtime is installed; parameter renames are serialized through detail readback and labels stay honest across renames; skill bridge replies are size-checked per JSONL frame; plan-recovery warnings stay out of skill receipts; draft tickets are released after offer transport failures; input-label capture sources are cleaned up separately; cross-turn skill read witnesses stay within the current request.
  - **Runtime and CI.** proot moves to 5.1.107.104; CI changes cover Flutter sharding, runtime-prefix caching, a release APK workflow and a scheduled outside-PR sweep.
- **Remote plugin: drift only.** The plugin `main` moves from `e5029364` to `3d0b3192` (16 commits, 197 files, +8089/−15335), including secure message negotiation, workspace downloads, authorized Host web services, transport-upgrade RPC list alignment, ACP history and name fixes, the DS-Bot allowlist v0.4.6 and Antigravity watcher performance. Upstream bumps `packages/plugin/package.json` to `0.6.10` in `5016e3f5` but still has not cut a `v0.6.10` tag/release; by the release rules the App pin stays at `v0.6.9` (`f453609f`), and the result-only patch and host plugin bundle are not rebuilt.
- **Known gaps.** Video wallpapers and launch videos are still unavailable on HarmonyOS; phone-script replay and task-timing export are not yet verified on HarmonyOS; neither the repository nor the key directory has the companion pack this round, so the APK is built with `--no-companion`; this round's new Remote plugin features (new negotiation, workspace downloads, Host web services) do not ship with the App yet.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** Flutter 3.47.7 `pub get --enforce-lockfile`, `flutter analyze`, the non-golden Flutter suite (14,893 passed locally; failures were golden pixel diffs or macOS-only platform differences, with goldens and platform cases rechecked by Linux CI), full tests for both Dart packages (`dsh_client` 2,095 passed, `dsh_remote` 670 passed), and the guide and localization checks; the runtime is rebuilt by the Runtime workflow; the APK was installed as an upgrade from 1.2.16 and launched on an emulator.

## 1.2.16-resultonly.1 · 2026-12-04

### 中文

- **上游同步。** 合并上游 `main` 自 `bb583c34a`（1.2.15 的合并终点）以来的 89 个提交（87 个非合并），到 `64f295f70`（343 个文件，+27156/−2199）：
  - **手机操控。** 流式计划能恢复含未知字段或越界等待的步骤，按目标完整覆盖才按序号点选，未结算的步骤继续等待；坐标点击按目标身份匹配，小范围界面变化时复用截图，快速通道省去默认屏幕参数，后台点击只按目标校验、跨无关文字更新仍有效；搜索提交不再二次确认，既有文本提交的确认文案随界面语言，坐标点击与聚焦复用应用授权、一次截图点击只问一次，确认卡等待延长到两分钟，任务授权在空闲三十分钟内保持；OCR 密钥区域改打码、不再丢弃整张图，点击前复查敏感字段；屏幕行按层级缩进，编号 OCR 文字进入屏幕身份，代理对裁剪不拆字；无可截图时仍可用可读屏幕，不可读系统窗口标记为不完整；动作收据在解析失败、效果校验异常与越界手势后保留，原生交接保留超时诊断，无可用模型时保留启动插话，桥接配置与本次启动绑定。
  - **技能。** 补齐「最近五次可评价使用里有三次不灵会自动停用」的说明；草稿跳过分别在原生与引擎侧记录原因并标注阶段；训练文本受长度限制，参数标签不吸收被裁剪的输入回显，保留声明的应用包名，修复区域限定在声明范围，存储前校验渲染后的文档；重放等待任务真正到达的状态与已认领的运行，恢复保留技能时保留新批准的技能，坏技能事件不再影响页面；用户插话不再计为技能失败，旧评分窗口在评分规则变更后重开。
  - **伙伴。** 记住一段屏幕吐槽开始时的对话并带回相关故事，先说完俏皮话再进入会话，按标点精确遗忘，锁屏时保持安静，到点结束聊天里的「先别吵」；睡着时保留更多记忆并暂停看屏，采样遵守冷却，台词按经过时间而不是墙钟节奏；长记忆编辑不再截断，屏幕行去掉 NUL，等待中的录音请求只发一次；打磨看屏控制，并可从房间打开她的聊天和选择模型。
  - **触感与声音。** 声音走媒体音量，线性马达点击重新调校；迟到的停止仍会丢弃排队节拍，迟到的开始仍算在播放，Android 8 与勿扰模式下音量键不再打断。
  - **鸿蒙与运行时。** 鸿蒙 TinyEMU 的 DNS 转发改用默认网络；运行时基座被替换时重置技能日志。
  - **基准与测试。** 基准按每次 Core 调用统计截屏次数，计时不完整时保留报告，取消运行时保留已完成回复；补齐技能、坐标、OCR、后台点击、伙伴与运行时的回归测试。
- **Remote 插件：只记录漂移。** 插件 `main` 从 `e81735f6` 同步到 `e5029364`（16 个提交），含工作区文本预览的行分页、ACP 空闲会话淘汰与恢复、移除 `workspaceList` 的 `process.cwd()` 兜底并拦截危险工作区路径、补全安装器 profile 与注册、合并 Stone/Graphite 中性色板到 Paper、原生 WebRTC 改为独立子进程以避免插件热更新崩溃、长文本删除时输入框抖动修复、重新配对不再丢弃新令牌、Codex 目标状态与权限回读。上游仍未发布新版本（`packages/plugin/package.json` 仍为 `0.6.9`），所以 App 的 pin 保持 `v0.6.9`（`f453609f`），result-only 补丁与宿主插件包不重做。
- **已知功能缺口。** 视频壁纸与启动视频在鸿蒙上仍不可用；手机操控的脚本重放与任务耗时导出在鸿蒙上尚未验证；本轮仓库与密钥目录都没有 companion pack，APK 以 `--no-companion` 构建，伙伴语音素材需放回后再构建；本轮 Remote 插件的新功能尚未随 App 发布。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** Flutter 3.47.7 `pub get --enforce-lockfile`、`flutter analyze`、非 golden 的 Flutter 全量测试（golden 由 Linux CI 比对）、两个 Dart 包全量测试、指南与文案检查；`git diff --check` 仅剩上游继承的空白告警；runtime 由 Runtime workflow 重出；APK 在模拟器安装并启动，真机结果见本次 Release 说明。

### English

- **Upstream sync.** Merges 89 commits (87 non-merge) from upstream `main` since `bb583c34a` (the endpoint of 1.2.15) to `64f295f70` (343 files, +27156/−2199):
  - **Phone control.** Streaming plans recover unknown fields and out-of-range waits, pick by index only when the target is fully covered, and keep waiting on unsettled steps; coordinate taps match targets by identity, reuse screenshots across small window changes, omit the default screen argument on the fast lane, and check background taps against the target only while surviving unrelated text updates; search submit no longer asks first, the existing-text submit confirmation follows the UI language, coordinate taps and focus reuse an app's approval with one question per screenshot tap, confirmation cards wait up to two minutes, and task approvals last thirty idle minutes; OCR secret regions are masked instead of dropping the whole image, and sensitive fields are rechecked before tapping; screen rows indent by level, numbered OCR text joins screen identity, and surrogates are not split when clipping; readable screens stay usable without screenshots and unreadable system windows are marked incomplete; action receipts survive post-screen parse failures, effect-check errors and out-of-bounds gestures, native handoffs keep the timeout diagnostic, startup interjections survive with no model, and bridge configuration is tied to its launch.
  - **Skills.** Documents the rule that three misses in the latest five scored uses suspend a skill; skipped drafts record native and engine-side reasons with the phase; compiled training text stays within its limit, learned parameter labels stop absorbing clipped input echoes, declared app package names are kept, repair regions stay inside the declared scope, and rendered skill documents are validated before storage; replays wait for what the task actually reached and for claimed runs, restoring kept skills keeps newly approved ones, and bad skill events no longer break the page; user interventions no longer count as skill failures, and old score windows restart after the scoring change.
  - **Companion.** Remembers the talk a screen remark starts and brings back related stories, speaks the quip before entering the chat, forgets precisely across punctuation, stays quiet while locked, and ends a chat-set 先别吵 on time; keeps more memories and rests screen watching while asleep, samples respect their cooldown, and lines are paced on elapsed time instead of the wall clock; long memory text is not cut when editing, screen lines drop NUL, and a waiting recording request is made once; polishes the screen-watching controls and opens her chat over the room with a model picker.
  - **Feel and sound.** Sounds play at the media volume, clicks are tuned for linear motors; a late stop still drops queued beats, a late start still counts as playing, and the volume keys no longer interfere on Android 8 or in Do Not Disturb.
  - **HarmonyOS and runtime.** TinyEMU DNS forwarding on HarmonyOS uses the default network; the skill journal resets when the runtime base is replaced.
  - **Benchmarks and tests.** Benchmarks count screen captures per Core call, keep reports when timing is incomplete, and keep completed replies when a run is cancelled; added regression coverage for skills, coordinates, OCR, background taps, companion and runtime.
- **Remote plugin: drift only.** The plugin `main` moves from `e81735f6` to `e5029364` (16 commits), including workspace text preview line pagination, ACP idle-session eviction and recovery, removal of the `workspaceList` `process.cwd()` fallback with a dangerous workspace-path guard, complete installer profile setup and registration, Stone/Graphite neutral palettes merged into Paper, native WebRTC in a separate child process to avoid plugin hot-reload crashes, the long-text delete composer shake fix, pairing no longer dropping a new token, and Codex goal status and permission readback. Upstream still has not cut a release (`packages/plugin/package.json` is still `0.6.9`), so the App pin stays at `v0.6.9` (`f453609f`) and the result-only patch and host plugin bundle are not rebuilt.
- **Known gaps.** Video wallpapers and launch videos are still unavailable on HarmonyOS; phone-script replay and task-timing export are not yet verified on HarmonyOS; neither the repository nor the key directory has the companion pack this round, so the APK is built with `--no-companion` and the companion voice assets must be restored before a build with her; this round's new Remote plugin features do not ship with the App yet.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** Flutter 3.47.7 `pub get --enforce-lockfile`, `flutter analyze`, the non-golden Flutter suite (goldens are compared by Linux CI), full tests for both Dart packages, and the guide and localization checks; `git diff --check` leaves only upstream-inherited whitespace; the runtime is rebuilt by the Runtime workflow; the APK was installed and launched on an emulator, with device results in this release's notes.

## 1.2.15-resultonly.1 · 2026-12-03

### 中文

- **上游同步。** 合并上游 `main` 自 `3b6d89208`（1.2.14 的合并终点）以来的 139 个提交（137 个非合并），到 `bb583c34a`（747 个文件，+65374/−12751）：
  - **手机操控。** 新增可选的快速通道（fast lane）及配套的屏幕增量与稳定元素 id、可点击的 OCR 文字区域、按应用记住弹窗关闭控件与已验证页面特征、一次确认计划会打开的应用、每个不可逆动作前校验任务截止时间、后台动作按运行时等待器结算、计划收集到停止文本、技能回放脚本的查看/编辑与最后一步修复；trace 收据覆盖直发调度与快速通道步骤。
  - **界面。** 消缝高频动效、统一按压手感、软羽化与主题穿透；动态壁纸预览与起播更快，自定义主题与预设打磨；对话流内联预览读图结果，折叠工具组与回合摘要右侧显示微缩图条；精简中英文核心文案，活动胶囊新增 Tips 轮播；声音、ZIP、网页、SVG 与视频改用真实预览播放器；键盘收起后多行长草稿保持上方全宽两排布局。
  - **伙伴与语音。** 菜单绑定、语音源切换与页面切换时保持她的角色和声音；停止手机任务时停止语音；提醒沿用选定时间；重开房间与引擎重启后保留各自的手机记忆。
  - **修复。** 日程重复本地时间取较早一次、跨夏令时的日期标签与日历比较、聊天草稿恢复、备份/酒馆/SSH/分享/媒体写入的失败处理、模型目录错误定位到提供方、语音账号提示简化等。
- **Remote 插件：只记录漂移。** 插件 `main` 从 `f9fdd3f9` 同步到 `e81735f6`（6 个提交），含按 Turn Diff 视图、代码行级批注与审查草稿，近黑深色画布与单调亮度阶梯，全屏图片双指缩放/平移与长按保存，ColorOS 内置 JetBrains Mono，以及 Android 长文本删除闪回和健康/在线语义绿的修复。上游仍未发布新版本（`packages/plugin/package.json` 仍为 `0.6.9`），所以 App 的 pin 保持 `v0.6.9`（`f453609f`），result-only 补丁与宿主插件包不重做；这些新能力要等上游发版并前移 pin 后才进入 App。
- **已知功能缺口。** 视频壁纸与启动视频在鸿蒙上仍不可用；手机操控的脚本重放与任务耗时导出在鸿蒙上尚未验证；本轮 Remote 插件的新功能尚未随 App 发布。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** Flutter 3.47.7 `pub get --enforce-lockfile`、`flutter analyze`、受影响的功能测试、两个 Dart 包全量测试、指南与文案检查；golden 由 Linux workflow 重画并在 CI 比对；`git diff --check` 仅剩上游继承的 CRLF/补丁文件空白告警；runtime 由 Runtime workflow 重出；APK 在模拟器安装并启动，真机结果见本次 Release 说明。

### English

- **Upstream sync.** Merges 139 commits (137 non-merge) from upstream `main` since `3b6d89208` (the endpoint of 1.2.14) to `bb583c34a` (747 files, +65374/−12751):
  - **Phone control.** An opt-in fast lane with screen deltas and stable element ids, tappable OCR text regions, per-app memory of pop-up close controls and verified page features, one confirmation for the apps a plan will open, the task deadline enforced before every irreversible action, background actions settled through the runtime waiter, run plans collecting until a stop text, viewing/editing and last-step repair for a skill's replay script, and trace receipts covering direct dispatch and fast-lane steps.
  - **UI.** Seamless high-frequency animations, consistent press feedback, soft feathering and theme penetration; faster dynamic-wallpaper preview and start, refined custom themes and presets; inline image previews in the chat stream, with thumbnails beside folded tool groups and turn summaries; trimmed core Chinese/English copy and a practical-tips carousel for the activity capsule; real preview players for sound, ZIPs, web pages, SVG and video; a multi-line long draft keeps its full-width two-row layout above the keyboard after it closes.
  - **Companion and voice.** Keeps her role and voice across menu binding, voice-source changes and page changes; stops her voice on a Full phone stop; keeps a reminder's chosen time; keeps each room's phone memory across reopening and engine restarts.
  - **Fixes.** The earlier occurrence of schedule times that repeat locally, date labels and calendar comparisons across daylight saving, chat draft recovery, failure handling for backups, tavern, SSH, sharing and media writes, model catalog errors attributed to their provider, a simpler voice-account prompt, and more.
- **Remote plugin: drift only.** The plugin `main` moves from `f9fdd3f9` to `e81735f6` (6 commits), including the per-turn diff view with line-level code annotations and review drafts, a near-black dark canvas with a monotonic brightness ladder, pinch-to-zoom/pan and long-press save for fullscreen images, built-in JetBrains Mono for ColorOS, and fixes for the Android long-text delete flashback and the health/online semantic green. Upstream has not cut a new version (`packages/plugin/package.json` is still `0.6.9`), so the App pin stays at `v0.6.9` (`f453609f`) and the result-only patch and host plugin bundle are not rebuilt; the new plugin work reaches the App only after upstream releases and the pin moves.
- **Known gaps.** Video wallpapers and launch videos are still unavailable on HarmonyOS; phone-script replay and task-timing export are not yet verified on HarmonyOS; this round's new Remote plugin features do not ship with the App yet.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** Flutter 3.47.7 `pub get --enforce-lockfile`, `flutter analyze`, the affected functional tests, full tests for both Dart packages, and the guide and localization checks; goldens are re-rendered by the Linux workflow and compared in CI; `git diff --check` leaves only upstream-inherited CRLF/patch whitespace; the runtime is rebuilt by the Runtime workflow; the APK was installed and launched on an emulator, with device results in this release's notes.

## 1.2.14-resultonly.1 · 2026-12-02

### 中文

- **上游同步。** 合并上游 `main` 自 `v1.6.0`（`c45015711`）以来的 74 个提交（70 个非合并），到 `main` `3b6d89208`（`v1.6.1` `f990e0694` 之后又有 70 个提交）：手机操控加入流式操作计划、按既有动作门禁执行的本地计划、把成功操作记录编译成带参数的脚本、每个受管技能可保留并重放脚本、任务耗时追踪与导出、按屏幕元素解析字面选择器、按观察到的界面变化结算动作；伙伴小屋会记住并主动提起你分享过的屏幕内容，屏幕吐槽按顺序进入她的会话；修复日程重复本地时间与未来日期时区规则、PR 显式 push URL、SSH AES-GCM 私钥、Gemini 工具思考签名、Coding Plan 端点系统指令、PRoot 链接在扫描不完整或直接启动后的保留、中文搜索补充匹配、酒馆书签与备份、横屏刘海留白、视频壁纸无缝循环；`v1.6.1` 修复启动动画播完后停在最后一帧、要点一下才进入。
- **Remote 插件：pin 前移到 `v0.6.9`。** 上游发布 `v0.6.9`（`f453609f`），插件主分支从 `9fc41b89` 同步到 `f9fdd3f9`（158 个文件，+11393/−3736），含会话列表缓存与上游失败提示、ACP 会话进入 Remote Agent 工具与网关修复、worktree 路由校验、注意力收件箱去重、主题与排版统一、Android Markdown 链接图标对齐，以及移除旧的 file viewer 集成；`dsBot/call`、`dsBot/feed` 桥接（上游 #605）已进入这个 pin。result-only 补丁已按 v0.6.9 结构重新移植，宿主插件包重新构建。
- **已知功能缺口。** 视频壁纸与启动视频在鸿蒙上仍不可用；手机操控的脚本重放与任务耗时导出在鸿蒙上尚未验证。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** Flutter 3.47.7 `pub get --enforce-lockfile`、`flutter analyze`、受影响的功能测试、两个 Dart 包的分析与全量测试、`git diff --check`、指南与文案检查；golden 在 Linux CI 比对；runtime 由 Runtime workflow 重出；模拟器上安装并启动，真机结果见本次 Release 说明。

### English

- **Upstream sync.** Merges 74 commits (70 non-merge) from upstream `main` since `v1.6.0` (`c45015711`) to `main` `3b6d89208` (70 commits past `v1.6.1` `f990e0694`): phone control gains streaming operator plans, typed local plans executed through the existing action gates, successful phone records compiled into parameterized scripts, a script kept with each managed skill and replayed, task timing traces and exported summaries, literal selectors resolved from screen elements, and actions settled on observed screen changes; the companion room remembers and brings up what you shared, and turns what she says about the screen into shared memories in order; fixes cover schedule times that repeat locally and timezone rules for future dates, explicit PR push URLs, AES-GCM OpenSSH keys, Gemini tool thought signatures, system instructions on Coding Plan endpoints, PRoot links after an incomplete scan or a direct launch, supplementary Han search matches, tavern bookmarks and backups, landscape cutouts, and a seamless video wallpaper loop; `v1.6.1` makes the launch animation leave on its own again instead of waiting for a tap.
- **Remote plugin: pin moves to `v0.6.9`.** Upstream released `v0.6.9` (`f453609f`), and the plugin main branch moves from `9fc41b89` to `f9fdd3f9` (158 files, +11393/−3736), including a session-list cache with upstream-failure guidance, ACP sessions in Remote Agent tools with gateway fixes, worktree route guards, attention-inbox dedupe, unified themes and typography, aligned Android Markdown link icons, and the removal of the old file viewer integration; the `dsBot/call` and `dsBot/feed` bridge (upstream #605) is now inside this pin. The result-only patch was ported to the v0.6.9 structure and the host plugin bundle rebuilt.
- **Known gaps.** Video wallpapers and launch videos are still unavailable on HarmonyOS; phone-script replay and task-timing export are not yet verified on HarmonyOS.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** Flutter 3.47.7 `pub get --enforce-lockfile`, `flutter analyze`, the affected functional tests, analysis plus full tests for both Dart packages, `git diff --check`, and the guide and localization checks; goldens are compared on Linux CI; the runtime is rebuilt by the Runtime workflow; the APK was installed and launched on an emulator, and device results are in this release's notes.

## 1.2.13-resultonly.1 · 2026-12-01

### 中文

- **上游同步。** 合并上游 `main` 自 `f1e83213f`（`v1.5.0`）以来的 66 个提交（53 个非合并），到 `v1.6.0`（`c45015711`）：满月纪念小卡片（更新后弹一次，12 月 14 日后不再出现）；声音与触感重做，发送、回复完成、等你确认、提问、出错、开关、长按、删除各有自己的震动节奏和提示音，回复输出时有轻微纹理震动，Android 线性马达与 iPhone Taptic 都用上并跟随系统触摸反馈和静音设置，设置 → 界面 → 声音与触感 可分别关掉；默认启动画面换成约 4 秒的小鲸鱼动画，轻点随时跳过，开了「减少动画」只显示静止图标；可用 30 MB 以内的 MP4 当视频壁纸（鸿蒙暂不支持）并给自定义启动视频开声音，循环、默认静音、后台暂停，减少动效或轻量模式下只显示第一帧；Android 可从本地 `.tgz` 导入插件；侧栏 PR 行改为按分支提交认 PR、状态用小图标、检查默认只列没通过的；修复鸿蒙图像编解码库的构建配方，以及启动视频、启动音效与触感在各平台上的衔接问题。
- **Remote 插件：只记录漂移。** 插件主分支从 `201f1e6d` 同步到 `9fc41b89`（33 个提交），含 Host 网关发现与 24 小时路由缓存、移动端从缓存网关恢复连接、QQ 网页登录的同设备支持、传输升级两阶段 drain 防脑裂、ACP 历史折叠与分页、Codex 完成后补回合、iOS 聊天滚动与灵动岛重试修复，以及清理冗余代码后抽出的 protocol/plugin/app-core 共享层和 musl 上改用 werift、glibc 保持原生 WebRTC 的隔离；上游仍未发布 `v0.6.9`（`packages/plugin/package.json` 还是开发版 `0.6.9`），所以 pin 保持 `v0.6.8`，result-only 补丁与宿主插件包不重做。
- **已知功能缺口。** 与上一版相同：`dsBot/call`、`dsBot/feed` 的桥接（上游 #605）仍在 pin 之后，DS Bot 经中继的路径不可用；新版 Remote 插件的网关路由发现、ACP 历史加速等能力要等 `v0.6.9` 发版并前移 pin 后才进入 App。旧插件不影响本机引擎和其余远程连接；视频壁纸与启动视频在鸿蒙上不可用。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** 本地跑了 Flutter 3.47.7 `pub get --enforce-lockfile`、`flutter analyze`、受影响的功能测试（功能性用例全过，88 例 golden 像素比对因 macOS 渲染差异不符，按仓库约定只在 Linux CI 比对）、两个 Dart 包的分析与全量测试、`git diff --check`、指南与文案检查；golden 在 Linux CI 上重画；运行时由 Runtime workflow 重出；模拟器上安装并启动，真机结果见本次 Release 说明。

### English

- **Upstream sync.** Merges 66 commits (53 non-merge) from upstream `main` since `f1e83213f` (`v1.5.0`) to `v1.6.0` (`c45015711`): a one-month card shown once after updating (it no longer comes after December 14); sound and haptics redone, so sending, a finished reply, waiting for approval, a question, an error, switches, long presses and deletes each have their own rhythm and sound, replies get a light texture while they stream, Android linear motors and the iPhone's Taptic Engine are used and follow the system's touch feedback and silent settings, and each can be turned off in Settings → Interface → Sound and haptics; the default launch screen becomes a short whale animation of about 4 seconds, tap to skip, and with reduced motion it is just the still icon; an MP4 of up to 30 MB can be a video wallpaper (not yet on HarmonyOS) and a custom launch video can play its sound, looping, muted by default, paused in the background, with only its first frame under reduced motion or Lightweight mode; on Android a plugin can be imported from a local `.tgz`; the side panel's PR row now finds the pull request by branch commits, shows its states as small icons and lists only the failing checks by default; and the HarmonyOS image codec build recipe is fixed, along with launch-clip, launch-sound and haptics hand-offs across platforms.
- **Remote plugin: drift recorded only.** The plugin main branch moves from `201f1e6d` to `9fc41b89` (33 commits), including Host gateway discovery with a 24-hour route cache, mobile recovery from a cached gateway, same-device QQ web sign-in, a two-phase drain on transport upgrade to prevent split-brain, folded ACP history with pagination, Codex turn backfill after completion, iOS chat scrolling and Dynamic Island retry fixes, a shared protocol/plugin/app-core layer extracted from a redundant-code cleanup, and native WebRTC kept in process on glibc while musl uses werift; upstream still has not published `v0.6.9` (`packages/plugin/package.json` stays the dev version `0.6.9`), so the pin stays at `v0.6.8` and the result-only patch and host plugin bundle are not rebuilt.
- **Known gaps.** As in the previous release: the `dsBot/call` and `dsBot/feed` bridge (upstream #605) is still past the pin, so DS Bot over the relay remains unavailable; the new Remote plugin's gateway route discovery and ACP history acceleration only reach the app once `v0.6.9` is released and the pin moves. The old plugin leaves the local engine and other remote connections unaffected; video wallpapers and launch videos are not available on HarmonyOS.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** Locally ran Flutter 3.47.7 `pub get --enforce-lockfile`, `flutter analyze`, the affected functional tests (all functional cases pass; 88 golden pixel comparisons differ under macOS rendering and are only compared on Linux CI as the repository requires), analysis plus full tests for both Dart packages, `git diff --check`, and the guide and localization checks; goldens are re-rendered on Linux CI; the runtime is rebuilt by the Runtime workflow; the APK was installed and launched on an emulator, and device results are in this release's notes.

## 1.2.12-resultonly.1 · 2026-11-30

### 中文

- **上游同步。** 合并上游 `main` 自 `0d72cb8b7`（`v1.4.1` 之后）以来的 22 个提交，到 `v1.5.0`（`f1e83213f`）：右侧栏「信息」按卡片重做，最上面是能看、能改的对话基本信息（标题、用时、步骤、改动文件、`tokens/秒`、上下文占用），模型、思考深度、权限和计划模式可直接改，详情页多一个「后台」页签，顶栏状态行写出仍在跑的后台任务数；工作区是 GitHub 仓库且当前分支有 PR 时，信息页显示 PR 编号、CI 通过项与评审结论，开着的 PR 可列出每项检查（最多 100 项）和能否合并，公开仓库不用登录、私有仓库可在这一行登录 GitHub；小屋里可以半屏或全屏看聊天记录，她不离场，完整模式下按聊天页样式显示 Markdown、图片和交互组件，并可按图片/文件、看屏吐槽筛选和搜索；App 外看屏吐槽在悬浮气泡里显示完整内容，点开就是她说这句话的那段对话；插件市场第一次进入先说明第三方插件风险；长按选中文字后可跨屏滚动、把手柄拖到屏幕边缘继续滚动；内存紧张时释放机器人头像静帧，离开图片预览释放整图解码，运行时零页不再占磁盘，朗读少一份整句拷贝。修复：排队消息「立即发送」等主机真正空闲再发；本机非安全模式新对话的权限默认值与「设回工作区权限」按钮；桌宠冷启动保留自定义大小和位置；看屏吐槽记在说话时的对话里，晚到的悬浮聊天历史不再冲掉刚发的话。
- **Remote 插件：只记录漂移。** 插件主分支从 `c9d74298` 同步到 `201f1e6d`（17 个提交，比 `v0.6.8` tag 多 78 个），含 ACP 历史同步加速与分页、Host 凭据变更时的注册/吊销保护、按范围的 CodeX 项目管理、传输/中继修复、会话重开后补回合与滚动修复；上游仍未发布 `v0.6.9`（`packages/plugin/package.json` 还是开发版 `0.6.9`），所以 pin 保持 `v0.6.8`，result-only 补丁与宿主插件包不重做。
- **已知功能缺口。** 与上一版相同：`dsBot/call`、`dsBot/feed` 的桥接（上游 #605）仍在 pin 之后，DS Bot 经中继的路径不可用；新版 Remote 插件的 ACP 历史加速、CodeX 项目管理等能力要等 `v0.6.9` 发版并前移 pin 后才进入 App。旧插件不影响本机引擎和其余远程连接。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** 本地跑了 Flutter analyze、受影响的功能测试、两个 Dart 包的分析与全量测试、指南与文案检查；golden 像素比对只在 Linux CI 上进行；模拟器上安装并启动，真机结果见本次 Release 说明。

### English

- **Upstream sync.** Merges 22 commits from upstream `main` since `0d72cb8b7` (after `v1.4.1`) to `v1.5.0` (`f1e83213f`): the side panel's Info is redone as cards, leading with the conversation basics you can see and change (title, time, steps, changed files, `tokens/sec`, context use), with model, thinking depth, permissions and plan mode editable in place, a Background tab in chat details, and a header status line counting the jobs still running; when the workspace is a GitHub repository and its branch has a PR, Info shows the PR number, how many checks passed and the review, an open PR lists each check (up to 100) and whether it can merge, public repositories need no sign-in and a private one can be signed in from that row; the companion room shows chat history half or full screen while she stays on stage, rendering Markdown, images and interactive components as in chats in full mode and filtering by images/files or screen comments, with search; whole screen comments appear in the floating bubble and open the conversation she said them in; the plugin market explains third-party plugin risks on first visit; long-press selection survives scrolling and keeps scrolling when a handle is dragged to the edge; under memory pressure the bots' still avatars are released, leaving an image preview drops its full decoded image, whole pages of zeros in the runtime no longer take disk blocks, and read-aloud makes one less copy of each sentence. Fixes: Send now on a queued message waits until the host is really idle; a local engine outside safe mode shows the right new-conversation permission defaults and the button back to the workspace's permissions; a custom pet size and position survive a cold start; screen comments are recorded in the conversation she said them in, and late-arriving floating-chat history no longer wipes what you just sent.
- **Remote plugin: drift recorded only.** The plugin main branch moves from `c9d74298` to `201f1e6d` (17 commits, 78 past the `v0.6.8` tag), including faster ACP history sync with server pagination, Host enrollment/revocation guards across credential changes, scoped CodeX project management, transport/relay fixes, and turn backfill plus scroll fixes when a session reopens; upstream still has not published `v0.6.9` (`packages/plugin/package.json` stays the dev version `0.6.9`), so the pin stays at `v0.6.8` and the result-only patch and host plugin bundle are not rebuilt.
- **Known gap.** As in the previous release: the `dsBot/call` and `dsBot/feed` bridge (upstream #605) is still past the pin, so DS Bot over the relay remains unavailable; the new Remote plugin's ACP history acceleration and CodeX project management only reach the app once `v0.6.9` is released and the pin moves. The old plugin leaves the local engine and other remote connections unaffected.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** Locally ran Flutter analyze, the affected functional tests, analysis plus full tests for both Dart packages, and the guide and localization checks; golden pixel comparisons run on Linux CI only; the APK was installed and launched on an emulator, and device results are in this release's notes.
## 1.2.11-resultonly.1 · 2026-11-29

### 中文

- **上游同步。** 合并上游 `main` 的 5 个提交（到 `0d72cb8b7`，`v1.4.1` 之后）：插件市场首次使用前显示风险声明；聊天文字选区在上下滚动时保留、可跨屏拖选手柄，选择手柄与工具栏改为玻璃质感并按浅色/深色主题保持轮廓对比（选词有轻触觉）；「立即发送」会等主机空闲后再发，断线时已移出的排队消息不再丢失；权限面板的新对话默认值与实际默认对齐；内存吃紧时释放机器人头像静帧缓存，离开图片预览时放掉整图解码，桥接朗读少一次整句拷贝，记忆整理预检在没有候选卡时不再读整个角色域。
- **Remote 插件：只记录漂移。** 插件主分支从 `848922d9` 同步到 `c9d74298`（15 个提交，含 DS-Bot v0.4.1 对齐、凭据刷新与身份重置竞态修复、iOS 归档闪退、Windows 凭据锁误判与离线重连恢复、DSH Go 配对退出/重置后的第三方登录与扫码轮询修复、移除 VS Code 扩展，以及 `0.6.9` 的版本号提交）；上游仍未发布 `v0.6.9`，所以 pin 保持 `0.6.8`，result-only 补丁与宿主插件包不重做。
- **已知功能缺口。** `dsBot/call`、`dsBot/feed` 的桥接（上游 #605）仍在 `v0.6.8` tag 之后，pin 未前移，DS Bot 经中继的路径继续不可用；本机引擎与其余远程连接不受影响。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** 本地跑了 Flutter analyze、受影响的功能测试、两个 Dart 包的分析与全量测试、指南与文案检查；golden 像素比对因 macOS 渲染差异不符，按仓库约定只在 Linux CI 上比对。真机/模拟器结果见本次 Release 说明。

### English

- **Upstream sync.** Merges 5 upstream `main` commits (to `0d72cb8b7`, after `v1.4.1`): the plugin marketplace shows a risk notice before first use; chat text selection survives scrolling and supports cross-screen handle dragging, with glass-styled selection handles and toolbar that keep their outline contrast in light and dark themes (with a light haptic on word selection); "send now" waits for the host to go idle before sending, and queued messages already removed are no longer lost on disconnect; the permission panel's new-conversation defaults now match the real defaults; under memory pressure the bot avatar still-frame caches are released, leaving the image preview drops the full-image decode, bridge read-aloud saves a whole-sentence copy, and the memory-maintenance precheck no longer reads the whole character domain when there are no candidate cards.
- **Remote plugin: drift recorded only.** The plugin's main branch moves from `848922d9` to `c9d74298` (15 commits, including DS-Bot v0.4.1 alignment, credential-refresh and identity-reset race fixes, the iOS archive crash, Windows credential-lock misdetection and offline reconnect recovery, third-party sign-in and QR polling after DSH Go pairing exit/reset, removal of the VS Code extension, and the `0.6.9` version bump); upstream still has not published `v0.6.9`, so the pin stays at `0.6.8` and the result-only patch and host plugin bundle are not rebuilt.
- **Known gap.** The `dsBot/call` and `dsBot/feed` bridge (upstream #605) is still past the `v0.6.8` tag and the pin has not moved, so DS Bot over the relay remains unavailable; the local engine and other remote connections are unaffected.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** Locally ran Flutter analyze, the affected functional tests, analysis plus full tests for both Dart packages, and the guide and localization checks; golden pixel comparisons differ under macOS rendering and are only compared on Linux CI as the repository requires. Device and emulator results are in this release's notes.

## 1.6.1 · 2026-12-01

### 中文

#### 修复

- **启动动画播完自己进入 App。** 1.6.0 的启动动画播完后会停在最后一帧，要点一下屏幕才进去，现在播完就自动进入。设了视频壁纸也一样，开屏期间壁纸视频不播放、不出声，进入 App 后再开始播。

#### 验证情况

用完整的 App 在自动测试里走过冷启动，动画结束后会自己进入首页；尚未在真机上验证。

### English

#### Fixes

- **The launch animation goes on into the app by itself.** In 1.6.0 it stopped on its last frame until the screen was tapped; now the app opens when it ends. A video wallpaper doesn't play or sound behind it and starts once the app is open.

#### Testing

A cold start through the whole app was run in automated tests and reaches the home page when the animation ends; not yet verified on a real device.

## 1.6.0 · 2026-11-30

### 中文

DSH Go 公测满一个月啦！这一个月发了 20 多个版本，谢谢每一位用它、给它提意见的朋友。这是满月纪念版。

#### 新功能

- **满月纪念。** 更新后会弹一次感谢和求 Star 的小卡片（只弹一次，12 月 14 日后不再出现）。如果 DSH Go 帮到了你，欢迎去 GitHub 点一颗 Star，让更多人发现它。
- **声音与触感。** 震动和界面音效重新做了一遍：发送、回复完成、等你确认、提问、出错、开关、长按、删除各有自己的震动节奏和提示音，回复输出时有轻微的纹理震动。Android 线性马达和 iPhone 的 Taptic 都用上了，跟随系统的触摸反馈和静音设置。设置 → 界面 → 声音与触感 可以分别关掉。
- **小鲸鱼启动动画。** 默认启动画面换成一段约 4 秒的小动画：鲸尾跳进水里，座头鲸跃出、喷出水珠，最后 DSH Go 从水面冒出来。轻点屏幕随时跳过；开了「减少动画」时只显示静止图标。
- **视频壁纸，启动视频带声音。** 可以选 30 MB 以内的 MP4 当壁纸（鸿蒙暂不支持），循环播放、默认静音，App 在后台时暂停；开了减少动效、轻量模式或关掉「播放视频」时只显示第一帧。自定义启动视频有声音的话可以打开「播放声音」，手机静音或振动时不响。
- **从本地导入插件。** Android 上可以直接选一个 `npm pack` 打出来的 `.tgz` 插件包安装。

#### 修复

- **侧栏 PR 行认对分支。** 查遍 upstream、origin 和推送远端，开着的 PR 优先；同名分支上的旧 PR 不再挂上来。状态换成小图标，检查默认只列没通过的。
- **鸿蒙。** 修复图像编解码库的构建配方。

#### 验证情况

这版改动大多只经过自动测试和编译检查，尚未逐项在真机上验证；震动和音效在不同手机上的手感、启动动画与各家系统启动画面的交接都还没在真机上逐一看过。

### English

DSH Go's public beta is one month old! Twenty-some releases in a month — thank you to everyone who used it and told us what to fix. This is the one-month release.

#### New

- **One month of DSH Go.** After updating, a small card says thanks and asks for a Star, once (it no longer comes after December 14). If DSH Go has helped you, a Star on GitHub helps more people find it.
- **Sound and haptics.** Vibration and interface sounds, redone: sending, a finished reply, waiting for your approval, a question, an error, switches, long presses and deletes each have their own rhythm and sound, and replies get a light texture while they stream. Android linear motors and the iPhone's Taptic Engine are used, following the system's touch feedback and silent settings. Each can be turned off in Settings → Interface → Sound and haptics.
- **A little whale at launch.** The default launch screen is now a short animation (about 4 seconds): the whale tail dives, a humpback leaps out and blows a droplet, and DSH Go rises from the water. Tap to skip; with reduced motion it is just the still icon.
- **Video wallpapers, launch videos with sound.** An MP4 of up to 30 MB can be the wallpaper (not yet on HarmonyOS): it loops, starts muted and pauses while the app is in the background; with reduced motion, Lightweight mode or Play video off, only its first frame shows. A custom launch video with sound can play it with Play sound, never when the phone is silent or on vibrate.
- **Plugins from local files.** On Android, a plugin packed with `npm pack` (`.tgz`) can be picked and installed directly.

#### Fixes

- **The side panel's PR row finds the right pull request.** It looks through upstream, origin and the push remote, prefers open ones, and no longer shows an old pull request of a reused branch name. Its states are small icons now, and checks list only the failing ones by default.
- **HarmonyOS.** Fixed the build recipe of the image codec library.

#### Testing

Most of this version has only been checked by automated tests and builds and has not each been verified on a real device; how the haptics and sounds feel on different phones, and the hand-off from each system's launch screen to the animation, have not been looked at on real devices.

## 1.5.0 · 2026-11-30

### 中文

#### 新功能

- **右侧栏信息页重做。** 打开对话时，右侧栏「信息」最上面是能看、能改的基本信息：标题（点它重命名）、用时、步骤、改动文件、`tokens/秒` 和上下文占用，每个数字点进对话详情对应的页签；接着是工作区、模型、思考深度、权限、计划模式、Agent 预设、主机和 DSH 版本，模型、思考深度、权限和计划模式可以直接改。下面按需出现进度、后台任务和子代理。对话详情有后台任务时多一个「后台」页签，顶栏状态行也会写出还在跑的后台任务数。
- **追踪工作区的 PR。** 工作区是 GitHub 仓库、当前分支有 PR 时，信息页多一行 PR：编号、CI 通过几项和评审结论，圆点标出 CI 状态；点开能在 GitHub 打开；开着的 PR 还列出每项检查（最多 100 项）、评审和能否合并。侧栏开着时自动刷新，每轮结束后马上再查。公开仓库不用登录；私有仓库可以在这一行登录 GitHub（需要 repo 权限，令牌只存在这台设备上，只发给 GitHub）。
- **小屋里看聊天记录。** 记录可以半屏或全屏展开，她不离场（全屏时缩进左上角的圆窗）。完整模式下她的回复按聊天页的样式显示 Markdown、图片和交互组件，回合留下的文件在小屋里直接打开；可以按图片和文件、看屏吐槽筛选，也能搜索。
- **看屏吐槽说完整。** App 外看屏陪伴时，悬浮气泡显示完整的吐槽，点开就是她说这句的那段对话，能接着回她。
- **插件市场风险提示。** 第一次进插件市场时先说明第三方插件的风险，确认后再进入。

#### 改进

- **跨屏选字。** 长按选中文字后可以上下滚动，把手柄拖到屏幕边缘会继续滚动，长段落能一次选完；选区和手柄换成玻璃质感。
- **内存和存储。** 内存紧张时释放机器人头像的静帧缓存，离开图片预览后放掉整图解码；首次安装和更新引擎时，运行时里整页的零不再占磁盘空间；朗读少一份整句拷贝。

#### 修复

- **立即发送。** 排队消息点「立即发送」会等主机真正空闲再发，不再出现旧任务停了、新消息却一直挂着。
- **权限面板。** 本机非安全模式下，新对话的权限默认值显示正确，「设回工作区权限」的按钮也回来了。
- **桌宠设置。** 冷启动后保留自定义的宠物大小和位置。
- **看屏吐槽的记录。** 吐槽记在她说话时的那段对话里；悬浮聊天框的历史晚到时，不会冲掉你刚发的话。

#### 验证情况

这版改动大多只经过自动测试和编译检查，尚未逐项在真机上验证。PR 状态的 GitHub 查询用真实接口核对过（检查、合并状态与 `gh` 一致）；在手机上从工作区读分支到侧栏显示这一段还没在真机上走过。

### English

#### New

- **The side panel's Info, redone.** With a conversation open, Info leads with the basics you can see and change: the title (tap to rename), time, steps, changed files, `tokens/sec` and context use, each figure opening its tab of chat details; then workspace, model, thinking depth, permissions, plan mode, agent preset, host and DSH version, where model, thinking depth, permissions and plan mode can be changed right there. Progress, background jobs and subagents follow when there are any. Chat details gain a Background tab when jobs exist, and the header's status line counts the jobs still running.
- **Pull requests of the workspace.** When the workspace is a GitHub repository and its branch has a pull request, Info shows a PR row: its number, how many checks passed and the review, with a dot for CI. Tap it for Open on GitHub; an open one also lists each check (up to 100), the review and whether it can merge. It refreshes while the panel is open and right after each turn. Public repositories need no sign-in; for a private one, sign in to GitHub from that row (it asks for the repo scope; the token stays on the device and only goes to GitHub).
- **Chat history in the companion room.** The history opens half or full screen while she stays on stage (in a round window at the top left when full). In full mode her replies render Markdown, images and interactive components as in chats, files a turn left open right there, and the history can be filtered to images and files or her screen comments, and searched.
- **Whole screen comments.** When she watches the screen outside the app, the floating bubble shows the whole comment, and tapping it opens the conversation she said it in, so you can answer.
- **A risk notice before the plugin market.** The first visit explains the risks of third-party plugins and goes on once you confirm.

#### Improvements

- **Selecting across screens.** After a long press, the selection survives scrolling, and dragging a handle to the edge keeps scrolling, so long passages can be selected in one go; the selection and its handles now look like glass.
- **Memory and storage.** Under memory pressure the bots' still avatars are released, and leaving an image preview drops its full decoded image; installing or updating the engine no longer spends disk blocks on whole pages of zeros in the runtime; read-aloud makes one less copy of each sentence.

#### Fixes

- **Send now.** Send now on a queued message waits until the host is really idle, so the old task no longer stops while the new message hangs.
- **Permissions panel.** On a local engine outside safe mode, new conversations show the right default permissions and the button to go back to the workspace's permissions is there again.
- **Pet settings.** A custom pet size and position survive a cold start.
- **Screen comments in the history.** A comment is recorded in the conversation she said it in, and history arriving late in the floating chat no longer wipes what you just sent.

#### Testing

Most of this version has only been checked by automated tests and builds and has not each been verified on a real device. The GitHub lookups behind the PR row were checked against the live API (checks and merge state match `gh`); the path from reading the workspace's branch to the row in the panel has not been walked on a phone.

## 1.2.10-resultonly.1 · 2026-11-28

### 中文

- **上游同步。** 合并上游 `main` 的 `release: 1.4.1`（`3b9fbbbb5`）。上游这次只改版本号与发布说明，1.4.1 的代码改动（解码速度、远程后台保活、更新检查、DS Bot 中继等）上一版已全部包含；因此本版代码与 `1.2.9-resultonly.1` 相同，仅把 fork 的版本名与说明对齐到上游 1.4.1 的发布状态。
- **Remote 插件：只记录漂移。** 插件主分支从 `1e857d01` 同步到 `848922d9`（比 `v0.6.8` tag 多 46 个提交，含 Kimi Code ACP、Host 重连与上传修复，以及 `0.6.9` 的版本号提交）；上游仍未发布 `v0.6.9`，所以 pin 保持 `0.6.8`，result-only 补丁与宿主插件包不重做。
- **已知功能缺口。** `dsBot/call`、`dsBot/feed` 的桥接（上游 #605）仍在 `v0.6.8` tag 之后，pin 未前移，DS Bot 经中继的路径继续不可用；本机引擎与其余远程连接不受影响。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** 合并结果与上一版代码一致：本地跑了 Flutter analyze、版本相关测试、两个 Dart 包的分析与全量测试、指南与文案检查；完整 CI 在 Linux 上跑。真机与模拟器结果见本次 Release 说明。

### English

- **Upstream sync.** Merges upstream `main`'s `release: 1.4.1` (`3b9fbbbb5`). This upstream commit only changes versions and release notes; all of 1.4.1's code changes (decoding speed, remote background protection, update checks, DS Bot over the relay, and more) were already included in the previous release, so this version's code is identical to `1.2.9-resultonly.1` and only the fork's version name and notes are aligned with upstream's 1.4.1 release.
- **Remote plugin: drift recorded only.** The plugin's main branch moves from `1e857d01` to `848922d9` (46 commits past the `v0.6.8` tag, including Kimi Code ACP, Host reconnect and upload fixes, and the `0.6.9` version bump); upstream has not published `v0.6.9`, so the pin stays at `0.6.8` and the result-only patch and host plugin bundle are not rebuilt.
- **Known gap.** The `dsBot/call` and `dsBot/feed` bridge (upstream #605) is still past the `v0.6.8` tag and the pin has not moved, so DS Bot over the relay remains unavailable; the local engine and other remote connections are unaffected.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** The merge result is identical to the previous release's code: locally ran Flutter analyze, version-related tests, analysis plus full tests for both Dart packages, and the guide and localization checks; the full CI runs on Linux. Device and emulator results are in this release's notes.

## 1.2.9-resultonly.1 · 2026-11-27

### 中文

- **上游同步。** 合并上游 `main` 的 32 个提交（到 `89095085b`，`v1.4.0` 之后）：会话页脚与运行详情显示解码速度（tokens/sec，速度数字并入 token 计数，子代理按 lineage 统计）；远程连接保活可单独设置（后台静音音频、大致位置），后台连接独立维持、同步状态不再打断重连；更新检查并行比较各个更新源并选版本最高者，回到前台重新检查，缓存的安装包离线可用；首次启动说明匿名统计与隐私边界（含 Android ML Kit 的独立统计）；OpenAI 订阅模型补齐图片能力；鸿蒙真机修复图像打包、Inspector 与生命周期同步。
- **Remote 插件：只记录漂移。** 插件主分支同步到 `1e857d01`（比 `v0.6.8` tag 多 19 个提交，含 ACP 流槽位回收、目录查询放大与实时任务标题的修复、设备身份恢复）。插件版本仍是 `0.6.8`，所以 pin、result-only 补丁和宿主插件包都不重做。
- **已知功能缺口。** 本版 App 支持 DS Bot 经隧道走远程，但 pin 的 0.6.8 插件还没有对应的 `dsBot/call`、`dsBot/feed` 桥接（相关提交在 tag 之后），因此这个新功能要等插件 pin 前移后才能用；本机引擎与其余远程连接不受影响。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** 本地跑 Flutter analyze、受影响的界面/状态/更新/远程测试（功能性用例全过；golden 像素比对因 macOS 渲染差异不符，按仓库约定只在 Linux CI 比对）、两个 Dart 包的分析与全量测试、指南与文案检查；真机与模拟器结果见本次 Release 说明。

### English

- **Upstream sync.** Merges 32 upstream `main` commits (to `89095085b`, after `v1.4.0`): the chat footnote and run details show decoding speed (tokens/sec, folded into the token figures, subagents counted from their lineage); remote connection protection is configurable on its own (background silent audio, approximate location), the background connection is kept independently and sync state no longer interrupts reconnects; update checks compare all sources in parallel and pick the highest version, recheck on return to foreground, and cached packages stay usable offline; first launch explains anonymous stats and privacy boundaries (including Android ML Kit's own stats); OpenAI subscription models gain image capability; HarmonyOS device fixes for image packaging, Inspector and lifecycle sync.
- **Remote plugin: drift recorded only.** The plugin's main branch is synced to `1e857d01` (19 commits past the `v0.6.8` tag, including ACP stream-slot release, catalog query amplification and live-task title fixes, and device identity recovery). The plugin version is still `0.6.8`, so the pin, the result-only patch and the host plugin bundle are not rebuilt.
- **Known gap.** This app version can run DS Bot over the tunnel, but the pinned 0.6.8 plugin does not yet bridge `dsBot/call` and `dsBot/feed` (those commits come after the tag), so the new feature only works once the plugin pin moves; the local engine and other remote connections are unaffected.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** Locally ran Flutter analyze, the affected UI, state, update and remote tests (functional cases all pass; golden pixel comparisons differ under macOS rendering and are only compared on Linux CI as the repository requires), analysis plus full tests for both Dart packages, and the guide and localization checks; device and emulator results are in this release's notes.

## 1.2.8-resultonly.1 · 2026-11-26

### 中文

- **上游同步。** 合并上游 `main` 到 `1.4.0`（7 个提交）：创意工坊投稿完成后能正确回到「我的投稿」，主题投稿与 ZIP 入口恢复可用；长按消息直接出现「编辑后重发」；上游发布说明改为以功能与修复为主。
- **Remote 插件升级。** pin 从 `0.6.7` 升到正式的 `v0.6.8`（`6b36cdc1`），result-only 补丁按 0.6.8 重打，并在该 tag 上完成打补丁、类型检查与插件测试后重新打包宿主插件。0.6.8 带来会话接力、工作区 Git diff 审查、待处理收件箱、实时任务通知、移动端会话操作，以及 Host 连接与鸿蒙客户端改进。插件主分支同步到 `d2101fe8`（比 tag 多 8 个提交）；pin 仍按 release tag，漂移只记录、不为同一版本重做。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。
- **验证范围。** 宿主插件在 `v0.6.8` 源码上重建，打补丁、类型检查与 103 个测试文件（1018 例通过、5 例跳过）全部通过；本地跑了 Flutter analyze、受影响界面与状态测试，以及两个 Dart 包的分析与全量测试；golden 只在 Linux CI 上比对，真机与模拟器验证结果见本次 Release 说明。

### English

- **Upstream sync.** Merges upstream `main` to `1.4.0` (7 commits): a finished Workshop submission now returns to "My submissions" correctly, and theme submission plus the ZIP entry work again; long-pressing a message offers "edit and resend" directly; upstream's release notes now lead with features and fixes.
- **Remote plugin upgrade.** The pin moves from `0.6.7` to the released `v0.6.8` (`6b36cdc1`); the result-only patch is re-ported to 0.6.8, and the host plugin is rebuilt from that tag after patching, type-checking and running the plugin tests. 0.6.8 brings agent handoff, workspace Git diff review, the attention inbox, live task notifications, mobile conversation actions, and Host connection plus HarmonyOS client improvements. The plugin's main branch is synced to `d2101fe8` (8 commits past the tag); the pin still follows the release tag, and the drift is recorded rather than re-pinned for the same version.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
- **Verification scope.** The host plugin was rebuilt from the `v0.6.8` source with patch application, type-check and 103 test files (1018 passed, 5 skipped) all green; locally ran Flutter analyze, the affected UI and state tests, and analysis plus full tests for both Dart packages; goldens are compared only on Linux CI, and device/emulator results are in this release's notes.

## 1.2.7-resultonly.1 · 2026-11-25

### 中文

- **上游同步。** 合并上游 `main` 的 254 个提交（198 个非合并），主线是伙伴的「完整模式」：她的话直接送进主机上的 DSH 会话，带人设、时间与记忆上下文，手机业务工具经 App 回调执行；同时支持多伙伴、换角色不出戏、小屋通话与主会话入口。看屏新增「实时」档，各档节奏放快，每小时上限改成用户自己设、默认不限；常驻悬浮的她会贴边、闲时收边，长按打开她的菜单；她操作手机时可以边做边说；小屋菜单新增「清空对话」，完整模式下当场换成干净的新会话，旧会话留在主机上可查。
- **聊天与界面性能。** 流式回复、思考栏、工具标题、结构化卡片、代码块和视频控件在增长时尽量复用已挂载的部件；整文件写入的改动卡只数行，翻更早记录时直接解析响应字节；终端输入法组字只更新预编辑浮条，DS Bot 单聊流式只重建正在写的那一行；二级页滚动、论坛详情、宠物站台与波光转场也去掉了每帧重复计算。
- **引擎运行时。** 新增 brotli 静态词典同包压缩（每个 ABI 的引擎层少 755 KB）、并发冷开同一会话复用已核对的解码结果、会话投影已追上时直接返回当前状态、正文搜索按高亮前后字节差计命中数；Android 引擎层默认裁掉 ACP SDK 自带的 20 份 Vitest 用例，票据 PDF 提取改用 pdfjs-dist 同包的官方压缩版主模块和 Worker。
- **修复。** 通话字幕不被拆开半个 emoji、渐显不再每帧重排；熄屏收起问一句或菜单后前台服务不再留到亮屏；切换主机后按所选对话打开，不再因会话号相同退回上一页；手机操控返回时回到发起的地方；vivo 计算器读不到显示屏时不再误报「没变化」；会话内图片释放时逐出缩略图缓存。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。上游 Remote 插件同步到 `2fd5f0a6`，包含 0.6.8 的预发布改动，但上游没有 `v0.6.8` release，发版仍按 `v0.6.7` tag，pin 不变，result-only 补丁未重打。
- **验证范围。** 本地跑了 analyze、非 golden 全量 Flutter 测试和两个 Dart 包测试，并等 Linux CI 全绿后发布；伙伴完整模式、看屏、悬浮她等界面改动没有逐项真机走查，golden 只在 Linux CI 上比对。

### English

- **Upstream sync.** Merges 254 upstream commits to `main` (198 non-merge), centered on the companion's "full mode": her words go straight into a DSH session on the host, carrying persona, time and memory context, with phone business tools executed through App callbacks; multiple companions, role changes without breaking character, room calls and a main-session entry also land. Screen watching gains a "realtime" tier with faster cadences and a per-hour cap the user sets (unlimited by default); the always-on floating her docks to the edge and tucks away when idle, long-press opens her menu; she can narrate while operating the phone; the room menu gains "Clear conversation", which in full mode swaps in a clean new session on the spot while the old one stays archived on the host.
- **Chat and UI performance.** Streaming replies, thinking bars, tool titles, structured cards, code blocks and video controls reuse mounted widgets as they grow; whole-file-write change cards count lines until a diff is opened, and older pages parse session/page straight from the response bytes; terminal IME composition only updates the pre-edit overlay, DS Bot streaming rebuilds only the line being written; shell scrolling, forum details, pet stations and the wave transition drop per-frame recomputation.
- **Engine runtime.** Adds same-package compression for the brotli static dictionary (755 KB less engine per ABI), reuse of an already-verified decode when the same session is cold-opened concurrently, returning the current state when a session projection is already caught up, and counting body-search hits by the highlighted byte delta; the Android engine layer trims the ACP SDK's 20 bundled Vitest cases, and receipt PDF extraction uses pdfjs-dist's official compressed main module and worker.
- **Fixes.** Call subtitles no longer split an emoji or re-measure every frame while fading in; the foreground service no longer survives screen-off after dismissing the ask bubble or menu; switching hosts opens the selected conversation even when the session id matches the previous page; phone control returns to where it was started; a vivo calculator whose screen cannot be read is no longer reported as "no change"; releasing an in-conversation image evicts its thumbnail cache.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches. The upstream Remote plugin is synced to `2fd5f0a6` and carries 0.6.8 pre-release changes, but upstream has no `v0.6.8` release, so publishing still follows the `v0.6.7` tag: the pin is unchanged and the result-only patch was not rebuilt.
- **Validation.** Locally ran analyze, the non-golden Flutter suite and both Dart package suites, then waited for Linux CI to go green before publishing; companion full mode, screen watching and the floating her were not walked through item by item on a real phone, and goldens were compared only on Linux CI.

## 1.2.6-resultonly.1 · 2026-11-24

### 中文

- **上游同步。** 合并上游 `main` 的 341 个提交（273 个非合并），重点是手机技能、伙伴通知、悬浮条和主题包，以及引擎冷启动、聊天与远程传输的性能。上一版 1.2.5 没有单独发布，它的改动也包含在本版里；这是 1.2.2 之后第一个实际发布的版本。
- **手机技能。** 手机操控能把做过的事沉淀成技能：从隐私受限的任务轨迹里起草，审阅后保存；技能页区分手动停用和「最近不灵」自动停用，并记住停用原因；技能可以接到限定范围的引擎任务上，对话里也有对应卡片；伙伴留意通知有了单独设置页。
- **伙伴。** 接入 Android 默认数字助理；留意到的通知可以整理成带来源的近期记忆，明确选中的通知也能收进记忆；小屋的记忆页和交代页不再随每次回复、键盘每一帧重查库；Host 封口改写已流出的开头时，小屋回复从头重读。
- **手机操控界面。** 悬浮条改成顶部居中的岛，卡片里能看 DSH 干活，并能放进系统灵动岛；后台屏小窗可以最小化成贴边小球（按住可停止），收放中结束不残留；不打扰模式设置页重新排版。
- **主题包与创意工坊。** 主题包接缝大扩、自带主题重做、创作器全字段可改；壁纸可以关掉自动遮罩并支持动图；创意工坊为三类投稿生成默认预览图；修了字体别名查重、同名字体互相覆盖、头像换图残留旧图等问题。
- **启动与运行时更省。** 冷启动不再加载 OTel 语义约定聚合入口和 MIME 数据库，工具 schema 校验免源码生成；引擎归档去掉 openai、Anthropic SDK 和 Temporal polyfill 的 TypeScript 源码（每次安装少 608 个文件、约 6.6 MB）、minisearch 的 TS 源码和 Koffi 的 C/C++ 编译输入；Office 转换少占内存；Android 也用上鸿蒙的 HMR 空闲停轮询和缺失技能根监听。
- **聊天与远程更快。** 流式预处理信任 0–3 个空格缩进的普通围栏，代码块重新着色时把旧前缀移出高亮缓存，活动条和输入框判空只去左侧空白；文件引用补全只给前两页排序；超过 256 KiB 的 Remote 消息和远程工作区大文件 base64 放到后台 isolate 解码；截止时间到了先派发已收到的消息，对端断开后会话立即关闭。
- **修复。** 论坛草稿只清仍是这段正文的草稿，发送中关掉弹层、成功后也清；OpenAI 订阅的流与思考档位兼容、完成事件核实和退出恢复；退出伙伴小屋或预览提前返回时销毁 WebView 和播放器；分组验证码只认 3+3 位；伙伴回显或失败通知排队后不再并进上一条；宠物气泡尾巴按同样的卡片宽度上限测量；列表缓存变化都通知到读者。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。上游 Remote 插件已同步到 `d9cfb355`，但版本仍是 0.6.7，所以没有重打 result-only 补丁、没有升 pin；宿主插件仍按 `runtime/host-remote/build.sh` 单独构建，不随 APK 发布。
- **验证范围。** 这一版并入 main 后过了 Linux CI 全绿，本地也跑了 analyze、非 golden 全量测试和两个 Dart 包测试；手机技能、伙伴通知、悬浮条岛和主题包等界面改动没有逐项真机走查。golden 测试在 macOS 上会因渲染器差异失败，按仓库规则只在 Linux CI 上重画。

### English

- **Upstream sync.** Merges 341 upstream commits to `main` (273 non-merge), centered on phone skills, companion notices, the floating bar and theme packs, plus engine cold-start, chat and remote-transport performance. The previous 1.2.5 was never published separately, so its changes are part of this build too; this is the first actual release after 1.2.2.
- **Phone skills.** Phone control can turn what you do repeatedly into skills: draft them from privacy-bounded task traces, then review and save. The skills page separates manual suspension from “recently unreliable” automatic suspension and remembers the reason; skills can be bound to scoped engine tasks, with matching cards in chat; companion notice triage gets its own settings page.
- **Companion.** Hooks into the Android default digital assistant; notices can be triaged into sourced recent memories, and explicitly selected notifications can be collected into memory; the room's memory and hand-over pages no longer re-query the database on every reply or every keyboard frame; when the host reseals an opening that already streamed, the room's reply is re-read from the start.
- **Phone control UI.** The floating bar becomes a top-centered island whose card shows DSH at work, and it can live in the system dynamic island; the background-screen window minimizes to a stick-to-edge ball (hold to stop) and no longer leaves residue when it finishes mid-animation; the Do not disturb page is re-laid out.
- **Theme packs and Workshop.** Theme-pack seams expand, bundled themes are redone, and the creator exposes every field; wallpapers can turn off automatic masking and animate; the Workshop generates default preview images for three submission types; fixes cover font alias de-duplication, same-name fonts overwriting each other and avatars keeping the old image.
- **Cheaper startup and runtime.** Cold start no longer loads the OTel semantic-conventions aggregate entry or the MIME database, and tool-schema validation skips source generation; the engine archive drops the TypeScript sources of the openai and Anthropic SDKs and the Temporal polyfill (608 fewer files, about 6.6 MB per install), minisearch's TS sources and Koffi's C/C++ build inputs; Office conversion holds less memory; Android gains HarmonyOS's idle HMR polling and missing-skill-root watching.
- **Faster chat and remote.** Streaming preprocessing trusts ordinary fences indented 0–3 spaces, code-block recoloring drops the old prefix from the highlight cache, and the activity bar and composer check emptiness by trimming only the left; file-reference completion ranks only the first two pages; Remote messages over 256 KiB and large remote-workspace base64 files decode on a background isolate; when a deadline hits, already-received messages are dispatched first, and a dropped peer closes the session immediately.
- **Fixes.** Forum drafts are cleared only while they still hold this body, including when the sheet closes mid-send; OpenAI subscription streaming and thinking levels are compatible, completion events are verified and sign-out recovery is kept; leaving the companion room or backing out of a preview disposes the WebView and player; group verification codes must be 3+3 digits; queued echo or failure notices no longer merge into the previous reply; pet bubble tails measure with the same card width cap; list-cache changes always notify readers.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches. The upstream Remote plugin synced to `d9cfb355` but its version is still 0.6.7, so the result-only patch and pin were not rebuilt; the host plugin is still built separately with `runtime/host-remote/build.sh` and is not shipped in the APK.
- **Verification scope.** This build merged into main with Linux CI green, and locally ran analyze, the non-golden full test suite and both Dart packages; the phone-skills, companion-notice, island and theme-pack UI changes were not walked through on a device item by item. Golden tests fail on macOS because of renderer differences, so they are only re-rendered on Linux CI, per repo rule.

## 1.2.5-resultonly.1 · 2026-11-23

### 中文

- **上游同步。** 合并上游 v1.3.0 之后的 521 个提交（440 个非合并），重点是手机操控、酒馆、主题和启动/聊天性能。上一版 1.2.4 没有单独发布，它的改动也包含在本版里。
- **手机操控：悬浮条变成深色灵动岛。** 胶囊、卡片和小球统一成深色岛：左边是正在操作的应用图标，第二行写应用、第几步和用了多久，干活时岛边有一道细光在走。右边两个键改成**暂停**（按住 1 秒停止）和**回到 DSH Go**，卡片里另有停止。任务在后台屏上运行并打开「实时查看后台屏」时，不再出悬浮条，改成可拖动、大小两档的后台屏小窗（只能看，不能点）。
- **手机操控：边缘光改成连续光带。** 贴边亮线、外晕和两道光束绕圈缓慢流动，屏幕四周是一整圈而不是几个波峰；设置 › 手机操控 › 悬浮条新增「屏幕边缘光效」，默认开，可以关。
- **Android 增强保活。** 设置 › 后台运行里的增强保活在 Android 上新增静音音频和后台定位两个开关，默认都关，只在本机任务运行且 App 在后台时工作。定位用粗略位置、不保存不上传；Android 10 及以上要「始终允许」，拒绝后开关保留但不生效。它只是尽力保活，不能保证任务不被系统暂停。
- **酒馆第十一波。** 预设核心对齐 SillyTavern 1.19，SPreset 十项函数改为原生实现（认出官方引导脚本就跳过并说明），新增 Entry 时点、PromptManager 共享集合、图像分支与 formatter；酒馆助手生成改走引擎的 Helper 请求，支持 custom_api、tools、json_schema、图片和跨页面共享停止；画布换页或换文档时重置页面状态，酒馆设置 › 安全里可选「让预设自己加载 SPreset」。
- **OpenAI 官方订阅登录。** 官方分组里新增 OpenAI（仅在支持的 Android 本机引擎上显示）：在浏览器用 ChatGPT 登录并允许使用订阅后，可选该账号可用的模型。它和订阅分组里的 ChatGPT（Codex）互相独立，原有登录和对话不迁移。
- **新模型默认支持图片和四档思考。** 手动添加或从列表选的模型默认勾上图片输入，思考深度给 off / low / medium / high 四档，仍可在模型设置里逐项改。
- **主题包。** 设置 › 外观新增主题包与创意工坊：内置主题可以「以此为模板编辑」，改主色、气泡色、浅色/深色底色、光晕、表面材质、背景肌理、字体和圆角等；可以导入、导出 zip，从工坊安装或投稿，也能在工坊里被发现。
- **启动更省。** 遥测、Cordis 服务目录、execa、got、LibreOffice、Turndown/Domino 等改成第一次真正用到才加载（启动少解析或少载几十到上千 KB）；打包时清掉引擎层 Node 和 ONNX Runtime 的调试信息，去掉部分依赖的测试目录。
- **聊天、分享与运行时更快。** 流式回复的表格/行内修复、活动条、分享长图摘要、搜索、回放和伙伴记忆查询改成按需计算，少做每帧重复工作；引擎侧会话列表、笔记与票据、JSONL 缓冲和媒体预算等少克隆整份数据。
- **修复。** 切换 App 语言后通知渠道名和聊天活动条标题跟着更新；分享摘要缓存关掉选择页就释放；竖拍视频按旋转信息正着显示，自定义开屏视频也跟着转；保存视频按逻辑文件名判断类型并写入所选分辨率；长竖页 PDF 预览不再被压扁；插话被中断退回后再补发的消息不再一起卡在收件箱；网页表格里的连续竖线逐个转义；选「不显示」宠物时放掉上一只的待机图；酒馆世界书扫描保留消息自己的说话人，画布与 SPreset 的取消、重载和求值按页面结算；远程主机的 relay、TURN 和 Control 恢复不再拖垮健康隧道；插件自定义设置项和导航恢复；屏幕边缘光厚度封顶；伙伴小屋的回复呈现改按真实视口判定，会话绑定跨主机/客户端保留，用量预留过期会回收。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应文档与运行时补丁。上游 Remote 插件这次同步了 0.6.7 之后的 11 个提交，但版本仍是 0.6.7，所以没有重打 result-only 补丁、没有升 pin；宿主插件仍按 runtime/host-remote/build.sh 单独构建，不随 APK 发布。
- **验证范围。** 这一版主要经过自动测试和编译检查，悬浮条、边缘光、主题包和酒馆助手生成等界面改动没有逐项真机走查；遇到问题请导出诊断并开 issue。

### English

- **Upstream sync.** Merges 521 upstream commits (440 non-merge, after v1.3.0), centered on phone control, Tavern, themes, and startup/chat performance. The previous 1.2.4 was never published separately; its changes are part of this build too.
- **Phone control: the floating bar is now a dark dynamic island.** The capsule, card and ball share one dark island: the app being controlled sits on the left, with a second line showing the app, step and elapsed time, and a thin light runs around the island while it works. The right-hand keys are now **Pause** (hold for one second to stop) and **Back to DSH Go**, with Stop inside the card. When a task runs on the background screen with live view on, the bar gives way to a draggable, two-size background-screen window (view only).
- **Phone control: the edge light is now a continuous band.** A bright edge line, an outer glow and two long soft beams circle slowly, so the screen is ringed instead of showing separate peaks; Settings › Phone control › Floating bar has a new Screen edge light switch (on by default).
- **Enhanced background protection on Android.** The Background running page's enhanced protection gains silent-audio and background-location switches, both off by default; they only work while local tasks run and the app is in the background. Location is approximate and never saved or sent; Android 10+ needs “Allow all the time”, and a denied permission leaves the switch on but inactive. It is best-effort and cannot guarantee the system will not pause a task.
- **Tavern wave 11.** The preset core aligns with SillyTavern 1.19; the ten SPreset functions are now native (official bootstrap scripts are recognized, skipped and explained), with Entry timing, a shared PromptManager collection, image branch and formatter. Tavern Helper generation now goes through the engine's helper requests, with custom_api, tools, json_schema, images and shared stop across pages; the canvas resets page state when the page or document changes, and Tavern settings › Security can let presets load their own SPreset.
- **Official OpenAI subscription sign-in.** OpenAI appears under Official (only on supported Android local engines): sign in with ChatGPT in the browser and allow subscription use, then pick the models available to that account. It is separate from ChatGPT (Codex) under Subscriptions; existing sign-ins and chats are not migrated.
- **New models start image-capable with four thinking levels.** Models added by hand or picked from a list default to image input, with off / low / medium / high thinking levels; both stay editable per model.
- **Theme packs.** Settings › Appearance gains Theme packs & Workshop: built-in themes can be edited from a template (primary and bubble colors, light/dark backdrops, glow, surface material, background texture, fonts and corner shape); packs can be imported or exported as zip, installed from or submitted to the workshop, and discovered there.
- **Cheaper startup.** Telemetry, the Cordis service directory, execa, got, LibreOffice and Turndown/Domino now load only when first used (tens of files to over a megabyte less parsed at launch), and packaging strips debug info from the engine's Node and ONNX Runtime and drops some dependency test folders.
- **Faster chat, sharing and runtime.** Streaming table and inline repair, the activity bar, share image summaries, search, replay and companion memory reads now compute on demand instead of every frame; the engine clones less for session lists, notes and tickets, JSONL buffers and media budgets.
- **Fixes.** Notification channel names and the chat activity bar title refresh after a language switch; the share summary cache is released when the picker closes; portrait videos honor rotation metadata, including a custom splash video; saved videos pick their type from the logical name and record the chosen resolution; long portrait PDF previews are no longer squashed; a message re-sent after an interrupted interjection no longer jams the inbox; runs of pipes in web tables are escaped; choosing “don't show” for a pet releases the last idle frame; Tavern worldbook scans keep the message's speaker, and canvas/SPreset cancel, reload and evaluation settle per page; remote relay, TURN and Control recover without restarting healthy tunnels; custom plugin settings entries and navigation are restored; edge-light thickness is capped; companion room presented replies are decided by the real viewport, session bindings survive host/client switches, and expired usage reservations are reclaimed.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches. The upstream Remote plugin synced 11 commits past 0.6.7 but its version is still 0.6.7, so the result-only patch and pin were not rebuilt; the host plugin is still built separately with runtime/host-remote/build.sh and is not shipped in the APK.
- **Verification scope.** This build is covered by automated tests and compile checks; the floating bar, edge light, theme packs and Tavern helper generation were not walked through on a device item by item. If something breaks, export diagnostics and open an issue.
## 1.2.4-resultonly.1 · 2026-11-22

### 中文

- **长按选字。** 长按回复或自己发的消息，就地选中按到的词，拖两端改范围；选区上有复制、引用、分享、朗读、全选。自己发的消息也能引用了；朗读选中的文字会跳过其中的密码、密钥。
- **酒馆脚本库。** 全局、预设和角色卡里的脚本都能运行，预设脚本能拿到 SillyTavern 的事件源和当前预设；脚本面板在画布里显示，开关写回预设。
- **酒馆性能与省电渲染。** 大卡导入、卡库列表和长历史显示快数倍，卡库占用约降到三分之一；前端卡只渲染屏幕上看得见的消息。酒馆设置 › 显示里新增「省电渲染」（默认关），关掉卡片网页的毛玻璃，循环动画只播一遍。
- **伙伴小屋更清晰。** 小屋按屏幕本身的像素密度渲染（之前最多按 2 倍），卡顿时临时降低的清晰度流畅后会自己升回来。
- **新桌宠「小粉鱼」。** 第三只内置宠物，带 18 种状态动画和 3 段待机小动作；切换动作时淡入淡出。
- **远程主机页重做。** 账号信息置顶，网页版入口并进远程主机页；点网页版会先判断 Remote 会话，页面刷新挪到首帧之后，精简历史始终显示，官方服务器不再显示地址。修复了 DSH Web 换票失败。
- **求 star 提示。** 正式包会按 30 分钟、2、5、10、20 小时五档提醒给项目点 star，每次换一段话；构建时加 `--no-star` 可关，测试包和 beta 包本来就不带。
- **匿名用量统计。** 新增模型调用、连接方式、会话轮次和更新下载的统计；设置里可以关闭，关闭后只保留匿名日活。
- **引擎与渠道修复。** Bedrock Converse 的缓存用量计入统计；pi-ai 工具调用缺 ID 时补本地 ID；历史里名字为空的工具调用回放时改叫 unknown；自定义渠道接 Mistral 原生 /v1 时不再自动发送 store；新建模型的默认容量提示跟引擎一致。
- **对话修复。** 同一路径的图片被覆盖后旧消息里显示成新图、模型选择里过长的名字显示不全、远程主机媒体请求的连接选择、关掉桌宠动画后一次性反应不归位、伙伴自动想起记忆时误把子代理配置当成对话内容，以及若干酒馆画布与深色模式的显示问题；草稿恢复在第一个无法解码的字符处截断，不再误删重音字母；复制的图片不再被当成文字粘贴；键盘聚焦到正在写的回复时也放行 Ctrl+A / Ctrl+C。
- **Android 与性能。** ADB 自更新读到完整结果行就收尾；选区工具条的处理文字只向引擎问一次；经手机存储快捷链接打开子目录不再误报 EACCES；伙伴小屋和悬浮伙伴少画少重排，画面不变。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。结果模式补丁继续跟随上游 `ds-harness-remote` 0.6.7；插件按 `runtime/host-remote/build.sh` 单独构建，不随 APK 发布。
- **验证范围。** 这一版主要经过自动测试和编译检查，长按选字、酒馆脚本和桌宠等界面改动没有逐项在真机上走完；遇到问题请导出诊断并开 issue。

### English

- **Long-press text selection.** Long-press a reply or your own message to select the word under your finger, then drag the handles. The selection bar offers Copy, Quote, Share, Read aloud and Select all. Your own messages can be quoted too, and reading a selection aloud skips any passwords or keys inside it.
- **Tavern script library.** Scripts from the global scope, presets and character cards all run; preset scripts receive SillyTavern's event source and the current preset, and their panel appears in the canvas while toggles write back to the preset.
- **Tavern performance and power-saving rendering.** Large-card import, the card list and long histories are several times faster, and card storage shrank to roughly a third. A front-end card renders only the messages on screen. Tavern settings › Display has a new Power-saving rendering switch (off by default) that drops frosted glass in card pages and plays looping animations once.
- **Sharper companion room.** The room renders at the screen's own pixel density (previously capped at 2x), and sharpness temporarily lowered under load comes back once things are smooth again.
- **New pet, Pink Fish.** The third built-in pet, with 18 state animations and 3 idle routines that cross-fade when the action changes.
- **Remote host page rework.** Your account sits at the top and the web console entry moved into the remote host page. Tapping it checks the Remote session first, the page refresh now runs after the first frame, the compact history switch is always shown, and the official server no longer shows an address. Fixes the DSH Web ticket exchange.
- **Star prompt.** Release builds ask for a GitHub star on five tiers (30 minutes, 2, 5, 10 and 20 hours), with a different line each time; build with `--no-star` to skip it. Test and beta builds never carry it.
- **Anonymous usage counts.** New counts for model calls, connection types, chat turns and update downloads; the setting can be turned off, after which only anonymous daily activity remains.
- **Engine and provider fixes.** Bedrock Converse cache usage now counts toward the totals, pi-ai tool calls without an ID get a local one, replayed tool calls with an empty name become unknown, custom channels talking to Mistral's native /v1 no longer send store automatically, and new models show the same default capacity hint as the engine.
- **Fixes.** A replaced image at the same path showing as the new one in old messages, overlong model names in the model picker, connection choice for remote-host media requests, one-shot pet reactions not settling after animations are turned off, companion recall treating subagent config as chat content, and several Tavern canvas and dark-mode rendering issues; a restored draft no longer drops accented letters, a copied image is no longer pasted as text, and Ctrl+A / Ctrl+C work while the keyboard is focused in the reply you are typing.
- **Android and performance.** The ADB self-update stops at the complete result line, the selection bar's text action asks the engine once, opening a subdirectory through a phone-storage shortcut no longer reports EACCES, and the companion room and floating companion draw and re-layout less without changing the picture.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches. The result-only patch keeps following upstream `ds-harness-remote` 0.6.7; the host plugin is still built separately with `runtime/host-remote/build.sh` and is not shipped in the APK.
- **Verification scope.** This build is covered by automated tests and compile checks; the selection, Tavern script and pet UI changes were not walked through on a device item by item. If something breaks, export diagnostics and open an issue.

## 1.2.2-resultonly.1 · 2026-11-20

### 中文

- **远程主机：加密对话备份与跨主机恢复。** 在「远程主机」页可以把对话加密备份到手机，再恢复到另一台主机。恢复依赖主机上的新版 Remote 插件（`session.transfer.*`）；本版内置的宿主插件还没有这项能力，升级宿主插件后才能使用。
- **远程主机：在 App 内打开主机的 DSH Web。** 网页版直接开在 App 里；主机限流时给出说明，不再把整个 WebUI 关掉。
- **语音通话。** 对话顶栏「新对话」旁新增通话按钮；通话自己创建会话，不会占用你后来切换到的会话。
- **后台保护。** 新增主动授权与跨平台恢复，Android 上引擎退到后台后更容易被系统留住。
- **酒馆。** 引擎更新到第七、八波：MVU 发送、显示和聊天导入，全局/预设/卡脚本库，重卡与长聊天更顺。
- **运行时与打包。** `tawcroot` 默认启动，失败自动回退 PRoot；APK 自动带伙伴素材包；DNS 被一台服务器拒绝后继续问其余服务器；会话后台读取上限提高到 64 MiB。
- **修复。** 分享长图被截断、更新下载的磁盘空间判断、Android 10 Shell 辅助进程启动、iOS 增强后台回调、限流导致整个 WebUI 关闭等问题。
- **保留 fork 改动。** 只看结果（result-only）同步、个人更新源，以及对应的文档与运行时补丁。

### English

- **Remote hosts: encrypted conversation backup and cross-host restore.** Back up a conversation from the Remote host page to the phone and restore it on another host. Restore needs a host running a newer Remote plugin with `session.transfer.*`; the host plugin bundled with this build does not have it yet, so this arrives when the host plugin is upgraded.
- **Remote hosts: open the host's DSH Web inside the app.** The web UI opens inside DSH Go; rate limits are explained instead of tearing down the whole WebUI.
- **Voice calls.** A call button sits next to New chat in the chat header. A call creates its own session and does not take over a session you switch to later.
- **Background protection.** Explicit authorization and cross-platform restore make the engine easier for Android to keep alive in the background.
- **Tavern.** The engine moves to waves seven and eight: MVU send, display and chat import, global/preset/card script libraries, and smoother large cards and long chats.
- **Runtime and packaging.** `tawcroot` starts by default and falls back to PRoot on failure; APKs carry the companion asset pack; DNS queries continue with the remaining servers after one refuses; background session reads can use up to 64 MiB.
- **Fixes.** Truncated long share images, update download disk-space checks, Android 10 Shell helper startup, iOS enhanced background callbacks, and rate limits closing the whole WebUI.
- **Kept from the fork.** Result-only session sync, the personal update feed, and their docs and runtime patches.
## 1.3.0 · 2026-11-21

### 中文

- **顶栏一键语音通话。** 首页右上角、新对话按钮旁边多了通话按钮，新对话里也能直接打。
- **长按就能选字。** 长按回复或自己发的消息直接选中按到的词，拖两端改范围；选区上有复制、引用、分享、朗读、全选，「更多」里是原来的消息菜单。自己发的消息也能引用了。朗读选中的文字时，里面的密码、密钥不会念出来。
- **远程主机：对话备份和网页版。** 远程主机页可以把主机上的对话加密备份到手机，再恢复到原来的或另一台主机（每次恢复新建对话，不覆盖；附件和工作区源码不迁移）。主机支持时，还能在 App 里直接打开主机的 DSH 网页版，不用把登录凭据交给浏览器；服务繁忙时会提示「人太多了，请稍后重试」。
- **后台保护（需要自己打开）。** 设置里新增后台运行保护，默认关闭。打开后本机长任务切到后台更不容易被系统杀掉，被系统收回时如实显示，不会假装还在运行。iOS 可以选静音音频或后台定位来保活，都要自己授权，不保存也不上传位置。
- **酒馆。**
  - 支持酒馆助手脚本库：全局、预设、角色卡里的脚本都能运行。预设的脚本能拿到 SillyTavern 的事件和当前预设，像小猫之神这类预设的菜单现在能出来；脚本面板在画布里显示，开关会写回预设。
  - 大卡明显不卡了：重卡导入、卡库列表、长历史显示快了数倍，卡库占用减少约三分之二。前端卡只渲染屏幕上看得见的消息，写回复时少了很多多余重建。新增「省电渲染」开关（酒馆设置 › 显示，默认关）：关掉卡片网页里的毛玻璃，循环动画只播一遍。
  - 上下文满了一次裁掉一截，而不是每条都裁，模型的缓存能持续命中，更快也更省钱（默认开）。
  - 前端卡的开场白不再显示成一堆代码；深色模式下卡片颜色和网页文字看得清；酒馆界面统一了间距、样式和文案，加了克制的动效。
- **伙伴小屋更清晰。** 小屋按屏幕本身的像素密度渲染（之前最多按 2 倍），卡顿时临时降低的清晰度流畅后会自己升回来。
- **新桌宠「小粉鱼」。** 第三只内置宠物，带 18 种状态动画和 3 段待机小动作；切换动作时淡入淡出。
- **分享长图。** 分享成图片时保留完整正文，生成一张长图，不再截掉后半段。
- **本机引擎默认用 tawcroot 启动**（Android 10 及以上）：启动更快；起不来会自动退回原来的兼容启动（PRoot），不弹故障卡。之前手动关过的保持原样。卓易通上 PRoot 启动失败时，故障卡上会出现「用 tawcroot 启动」。
- **修复。** 升级到 1.1.0 后本机新建对话失败；本机用久了会话列表超过 8 MB 就整个加载失败；配了多台 DNS 时第一台拒绝就联网失败；插件配置里 API Key 填不进去；Android 10 用 Shizuku 授权后手机操控报「身份改变」；HyperOS / Android 16 一直 60 Hz（刷新率设置现在也作用到画面本身）；APK 已下好但空间只够一份时误报空间不足；同一路径的图片被覆盖后，旧消息里显示成新图；模型列表接口返回 404 时现在会提示可以手动添加模型；模型选择里过长的名字显示不全；伙伴自动想起记忆时误把子代理配置当成对话内容；桌宠、悬浮窗菜单、伙伴小组件和网页岛的几处显示问题。
- **验证情况。** 这一版的新功能大部分只经过自动测试和编译检查，tawcroot 默认启动、后台保护、远程备份和网页版都没有在各种真机上完整走过。iOS 安装包等 CI 编完会补到这个版本下；鸿蒙 HAP 这一版仍不提供。遇到问题请导出诊断并开 issue。

### English

- **One-tap voice call in the top bar.** A call button sits next to New chat in the top right, and works from a new chat too.
- **Long-press to select text.** Long-press a reply or your own message to select the word under your finger, then drag the handles. The selection bar has Copy, Quote, Share, Read aloud and Select all; More opens the usual message menu. Your own messages can be quoted too. Reading a selection aloud skips any passwords or keys in it.
- **Remote hosts: chat backup and the web app.** The remote host page can back up the host's chats to the phone, encrypted, and restore them to the same or another host (each restore makes a new chat and overwrites nothing; attachments and workspace source are not moved). When the host supports it, you can open its DSH web app inside the app without handing your credentials to a browser; when the service is busy it says so and asks you to try later.
- **Background protection (opt-in).** Settings has a new background protection option, off by default. When on, long local tasks are less likely to be killed in the background, and when the system takes the time back the app says so instead of pretending the engine is still running. On iOS you can choose silent audio or background location to keep it alive; both need your permission, and location is never stored or sent.
- **Tavern.**
  - Tavern Helper script library: scripts from global settings, presets and character cards all run. Preset scripts get SillyTavern's event source and the current preset, so menus from presets such as Meowssiah now show up; the script panel shows in the canvas and its switches are written back to the preset.
  - Large cards no longer stutter: importing heavy cards, the card library list and long histories are several times faster, and the card library takes about a third of the space. Frontend cards only render the messages on screen, and writing a reply triggers far fewer rebuilds. A new Power-saving rendering switch (Tavern settings › Display, off by default) turns off frosted glass in card pages and plays looping animations once.
  - When the context fills up, it is trimmed in one larger step instead of one message at a time, so the model's cache keeps hitting: faster and cheaper (on by default).
  - Frontend cards' opening messages no longer show as raw code; card colors and web text are readable in dark mode; the Tavern screens have consistent spacing, styles and wording, with restrained motion.
- **Sharper companion room.** The room renders at the screen's own pixel density (it was capped at 2x before), and resolution lowered during stutters comes back once things are smooth.
- **New pet: Pink Fish.** A third built-in pet with 18 state animations and 3 idle moments; switching animations now fades.
- **Long share images.** Sharing as an image keeps the whole message and makes one long image instead of cutting off the end.
- **The local engine starts with tawcroot by default** (Android 10 and later): faster to start; if it can't start, the app falls back to the compatible launcher (PRoot) on its own without an error card. If you turned tawcroot off before, that is kept. On Zhuoyitong, when PRoot fails to start the error card offers Start with tawcroot.
- **Fixes.** New local chats failing after upgrading to 1.1.0; the local chat list failing to load once it grew past 8 MB; no network when the first of several configured DNS servers refused; API keys that couldn't be entered in plugin settings; phone control reporting "identity changed" on Android 10 after Shizuku authorization; HyperOS / Android 16 stuck at 60 Hz (the refresh rate setting now applies to the drawing surface too); a false out-of-space error when the APK was already downloaded; older messages showing the new image after a file at the same path was overwritten; a 404 from the model list now says models can be added by hand; long model names cut off in the model picker; the companion's automatic memory recall mistaking subagent settings for conversation; several display issues in pets, the floating menu, the companion widget and web islands.
- **Testing.** Most new features in this version have only been checked by automated tests and builds; tawcroot by default, background protection, remote backup and the web app have not been fully tried on a range of real devices. The iOS package will be added to this release once CI finishes; there is still no HarmonyOS HAP in this version. If you run into a problem, please export diagnostics and open an issue.

## 1.2.0 · 2026-11-18

### 中文

- **iOS 版（测试）。** 这一版起提供未签名的 iOS 安装包 `dsh-go-1.2.0-ios-unsigned.ipa`，需要用爱思助手、AltStore 等工具自己签名后安装。用免费 Apple ID 签名时 Bundle ID 会被改掉，部分能力（如 Siri、分享扩展、后台）可能用不了。iOS 版只在少数真机上试过，问题请开 issue。
- **鸿蒙版合入主线。** 鸿蒙版的代码已经和安卓、iOS 共用一套，这一版暂时不提供 HAP 安装包，签名就绪后再补到这个版本下。
- **酒馆。** 酒馆助手的接口补齐，支持原生 MVU 变量；能把 DeepSeek 网页里聊不下去的对话导入酒馆接着聊；导入大卡和长聊天时明显不卡了。
- **让 AI 做一只宠物。** 宠物页新增「让 AI 做一只宠物」：带上自己的素材（GIF、逐帧图、Aseprite 导出或单张图），AI 会把它转成宠物包；转换时保留中文动画名，网页模式也能用。
- **按你问过的话搜索会话。** 会话搜索能搜到你自己问过的话和回复摘要，句子中间的中文词也能搜到。
- **手机操控确认改成三档**：允许一次、本轮允许、取消；设置里可以列一份「始终允许」的 App。停止只作用于当前这一轮，下一轮自动恢复。免确认模式下截图和点击不再弹卡。
- **长回复更流畅。** 长回复分块显示，流式输出时只重排最后一块。
- 其他改进：选 English 时 App 写给引擎的 AGENTS.md 也用英文；伙伴包的大小上限放宽，投稿失败会说清原因；桌面小组件的默认文字跟随 App 语言；跳过的版本换了更新源后也算跳过。
- **修复。** 安卓引擎在某些情况下重启被锁死；DeepSeek 的拒绝回复和无名错误被当成网络错误；生成图片时网关返回空链接导致图片丢失；首次 DNS 失败占用当天的生成额度；回合结束但没有答复时没有任何提示；Windows 主机的盘符路径和链接打不开、长文件名存不到手机；换启动画面或壁纸时旧文件被提前删掉；快速切换主机后最近会话停在上一个；未发出的草稿丢失；读屏无法点击详情页签和主题选项。
- **验证情况。** iOS 版和鸿蒙版都只在 CI 里编译并跑过模拟器测试，真机只做过零星试用；安卓版的新改动大部分只经过自动测试。遇到问题请导出诊断并开 issue。

### English

- **iOS (testing).** Starting with this version there is an unsigned iOS package, `dsh-go-1.2.0-ios-unsigned.ipa`, which you sign yourself with a tool such as AltStore before installing. Signing with a free Apple ID changes the bundle ID, and some features (such as Siri, the share extension and background work) may not be available. The iOS version has only been tried on a few real devices; please open an issue if something goes wrong.
- **HarmonyOS joins the main line.** The HarmonyOS code now shares one code base with Android and iOS. This version doesn't ship a HAP yet; it will be added to this release once signing is ready.
- **Tavern.** The Tavern Helper interfaces are complete, with native MVU variables; conversations that ran out of room on the DeepSeek website can be imported into Tavern and continued; importing large cards and long chats no longer stutters.
- **Have the AI make a pet.** The pets page has a new Have the AI make a pet entry: bring your own art (GIFs, frame sequences, Aseprite exports or a single image) and the AI turns it into a pet pack; Chinese animation names are kept, and it works in web mode too.
- **Search chats by what you asked.** Chat search finds your own questions and reply summaries, including Chinese words in the middle of a sentence.
- **Phone control confirmation has three choices**: allow once, allow for this turn, or cancel, and Settings can keep a list of always-allowed apps. Stop only applies to the current turn; the next turn starts fresh. Screenshots and taps no longer show a card when confirmation is off.
- **Smoother long replies.** Long replies are rendered in blocks, and while streaming only the last block is laid out again.
- Other improvements: with English selected, the AGENTS.md the app writes for the engine is in English too; companion pack size limits are looser and failed submissions say why; the home screen widget's default text follows the app language; a skipped version stays skipped after switching update source.
- **Fixes.** The Android engine getting stuck on restart in some cases; DeepSeek refusals and unnamed errors being reported as network errors; images lost when the gateway returned an empty link; a first DNS failure using up the day's generation budget; no notice when a turn ended without an answer; drive-letter paths and links from Windows hosts not opening, and long file names not saving to the phone; the old file being deleted too early when changing the launch screen or wallpaper; recent chats sticking to the previous host after switching quickly; unsent drafts being lost; screen readers not being able to tap detail tabs and theme options.
- **Testing.** The iOS and HarmonyOS versions have only been compiled and run on simulators in CI, with only occasional tries on real devices; most of the new Android changes have only been checked by automated tests. If you run into a problem, please export diagnostics and open an issue.

## 1.1.0 · 2026-11-15

### 中文

- **语音：朗读、语音输入和语音通话。** 回复可以用 DeepSeek 的声音朗读，输入框可以说话输入，也可以直接和她语音通话。通话里能随时打断她，她会自己判断你说完了再接话，有实时字幕；「停顿多久算说完」可以选，默认多等一会儿。通话中可以换声音和识别方式。用账号登录时语音接口不认账号，会改用 API Key。
- **酒馆：玩法包和做卡工具。** 新增玩法包；做卡时可以让 AI 改卡、挑着应用改动、看历史版本、看最终提示词，还能先试玩。长对话不再越聊越卡（显示、用量统计、读对话都快了很多）。支持工具回合和自定义模型渠道，数值可以手填；回复长到顶栏下面时顶栏会加遮罩。
- **手机操控：悬浮条和不打扰模式。** 操控时屏幕边缘换成柔和的色带；悬浮条可以拖动、贴边，小球闲置时半藏在边上。不打扰模式选好通道、连上就能用，不再被一整套准入检查拦住；主屏读不到当前应用时改成确认一次，不再直接拒绝。
- **使用统计 v3。** 新增酒馆、伙伴小屋、语音通话和 token 用量。
- **桌宠更活泼。** 反应有多种动画，彩蛋在各种状态下都能触发，新增「搬东西」动作。
- 其他新功能：创意工坊的投稿改用 GitHub 账号登录，默认连接 go.dshtui.com；自定义启动画面在填满模式下可以缩放和调整位置；新增九个界面特效。
- **修复。** 进语音通话闪退；发给模型的内部提示不再出现在对话里；远程连接点「重连」立刻重连；伙伴小屋在旧版系统 WebView 上打不开、记忆保存的回包丢了列表不刷新；悬浮宠物在系统重新允许动画后不动；从系统设置打开实时活动回来后不补发；自动检查更新时中途关掉仍弹更新页；深色模式下分段选择器的滑块看不见；子代理都停了标题栏的忙碌点还在转；DeepSeek 图片附件丢失被当成网络错误。引擎运行时的 proot 升到 5.1.107.102（主要是硬链接模拟的修复）。
- **验证情况。** 语音、悬浮条、不打扰模式和 proot 升级只在自动测试和编译检查里验证过，没有在真机上完整走过。遇到问题请导出诊断并开 issue。

### English

- **Voice: read aloud, voice input and voice calls.** Replies can be read aloud in DeepSeek's voice, you can dictate in the input box, or call her directly. During a call you can interrupt her at any time; she works out when you've finished before answering, with live captions. How long a pause counts as finished is adjustable and defaults to waiting a little longer. You can change the voice and the recognition method mid-call. When signed in with an account the speech service won't accept, it falls back to your API key.
- **Tavern: play packs and card authoring.** Play packs are new. While making a card you can have the AI revise it, pick which changes to apply, browse past versions, see the final prompt and try it out first. Long chats no longer slow down as they grow (display, usage and loading are all much faster). Tool turns and custom model providers are supported, numbers can be typed in, and the top bar gets a scrim when a long reply scrolls under it.
- **Phone control: overlay bar and Do Not Disturb.** The screen edge shows a soft band while the app is in control; the overlay bar can be dragged and docked to an edge, and the ball tucks half away when idle. Do Not Disturb works as soon as a channel is chosen and connected, without the old admission checks; when the home screen can't tell which app is in front, it asks you once instead of refusing.
- **Usage stats v3.** Adds Tavern, the companion room, voice calls and token usage.
- **Livelier pets.** Reactions have several animations, easter eggs trigger in every state, and there's a new carrying action.
- Other new features: Creative Workshop submissions now sign in with GitHub, and the workshop connects to go.dshtui.com by default; a custom launch screen in fill mode can be zoomed and repositioned; nine new interface effects.
- **Fixes.** A crash on entering a voice call; internal notes meant for the model no longer show up in the chat; Reconnect for remote connections reconnects right away; the companion room failing to open on older system WebViews, and its memory list not refreshing when a save reply was lost; the floating pet staying still after the system re-enables animations; the live activity not being re-posted after returning from system settings; the update page still appearing when an automatic check was turned off midway; the segmented control's thumb vanishing in dark mode; the busy dot in the title bar spinning after all sub-agents had stopped; a lost DeepSeek image attachment being reported as a network error. The engine runtime's proot is now 5.1.107.102 (mostly fixes to hard-link emulation).
- **Testing.** Voice, the overlay bar, Do Not Disturb and the proot update have only been checked by automated tests and builds, not fully on a real phone. If you run into a problem, please export diagnostics and open an issue.

## 1.0.16 · 2026-11-13

### 中文

- **酒馆：新的角色扮演模式。** 抽屉顶栏的「模式」键可以在工作、伙伴、酒馆之间切换，设置 › 界面 › 启动时进入可以选默认进哪个。兼容 SillyTavern 的角色卡、预设、世界书、正则和聊天记录：导入卡（文件、分享、卡站链接）或自己写一张；对话有气泡、小说、视觉小说三种排版，支持备选、接着写、帮我写、分支和书签；资源库里管理预设、世界书、正则、人设和快速回复。消息里的 HTML 在隔离的网页里显示，相关安全开关默认关。
- **创意工坊。** 宠物设置和伙伴小屋的菜单里多了「创意工坊」：浏览、安装大家做的像素宠物和伙伴，不用登录；也可以投稿自己做的，先审后发，有问题的作品可以举报。投稿、查看自己的投稿和举报要用论坛账号，第一次会先说明会把什么发给工坊服务，同意后才发。
- **悬浮伙伴。** 宠物的「App 外显示」可以选「小屋里的她」，让伙伴小屋的角色待在悬浮窗里。悬浮窗里点一下是互动，连点两下才打开对话（像素宠物也改成这样）；伙伴小屋会跟着手机倾斜和摇晃动。悬浮伙伴比像素宠物更耗电。
- **tawcroot 加速启动（实验，默认关）。** 在 诊断 › 开发者选项 里打开后，本机引擎改用 tawcroot 启动：在测试手机上启动从约 5 秒降到约 1.5 秒，装包和 apt 也更快。起不来时自动改用原来的方式，不算启动失败；和「直接启动」二选一。关掉后的第一次启动会先把它留下的文件整理一遍。
- **超长工具输出只显示头尾。** 几万行的命令输出不再把对话卡住：中间折叠，点「查看全部」在单独的页面里看全文，可以跳到开头或末尾、复制全部。
- **酒馆后续：群聊和整页画布。** 可以建群聊，按发言人轮流，视觉小说按说话人换舞台。整页画布（酒馆设置里试用，默认关）能在隔离的网页里跑卡自带的 HTML 和脚本，兼容酒馆助手常用的接口；卡脚本要你输入或选按钮时用 App 自己的对话框。舞台面板可以播放卡里的音乐。每条回复显示按 DeepSeek 官方价估算的费用（高峰、低谷分开，节假日会算高一点），可以设单回合费用提醒，默认关。
- **手机操控：后台屏和 Shell 连接能自己恢复。** 第一次连接失败后不再一直不可用，App 升级后不再复用旧服务；后台资源残留时也能完成释放，不再永久卡住（#1096、#1104）。手机操控页精简了：只显示当前缺的权限或连接步骤，Root、Sui 这类不常用的项需要时再展开，自检改成单独一页。
- 其他新功能：可以删除已归档的会话；已安装插件可以筛选；自定义渠道支持自定义请求头（也用于模型发现）；SSH 主机支持认证后压缩和连接已有实例；更新窗口可以导出已下载的安装包，给需要自己重签的手机兜底；Shizuku 和本机 ADB 可以直接完成自更新；新对话首页的建议可以关掉。
- **大量稳定性修复。** 这一版合入了一百多处运行时、桥接、媒体和更新流程的修复，主要是：直接启动模式下会话、附件、媒体和文件的落盘；磁盘满时的提示和恢复；请求中途断开、进程被杀后的恢复；日志和诊断包里的凭据打码；更新下载被重定向到另一个域名后超时不生效；带「保留」的重置不再丢掉硬链接过的文件内容。聊天、终端、插件、设置和无障碍另有约六十处修复。后来又合进一批：定时任务里「每月倒数第 N 个某天」「每周第 N 个工作日」和普通星期、序数星期混写时算错日期；Web 斜杠菜单里技能消失、改了默认预设后第一条消息仍用旧预设、Web 搜索 key 保存失败却当成功；进程中途被杀留下的空锁、空标记和自更新残留；开着 tawcroot 时升级引擎误报不兼容。
- **验证情况。** 较早的一版测试包在一台手机（vivo X200 Pro，Android 16）上跑过一遍主要功能；之后合进来的后台屏连接重写、资源释放、酒馆群聊和整页画布，以及上面最后那批修复，没有在真机上验证过。大部分修复只经过自动测试和编译检查；直接启动在部分手机上（包括这台）仍会被系统拦下，届时自动改用兼容启动。遇到问题请导出诊断并开 issue。

### English

- **Tavern: a new role-play mode.** The Mode button in the drawer's top bar switches between Work, Companion and Tavern, and Settings › Interface › Open on start picks the default. It is compatible with SillyTavern character cards, presets, lorebooks, regex scripts and chat logs: import a card (file, share or card-site link) or write your own. Chats can be laid out as bubbles, a novel or a visual novel, with alternatives, continue, write-for-me, branches and bookmarks. The library manages presets, lorebooks, regex, personas and quick replies. HTML inside messages is shown in an isolated web view, and the related safety switches are off by default.
- **Creative Workshop.** Pet settings and the companion room's menu now have Creative Workshop: browse and install pixel pets and companions others made, with no sign-in needed, or submit your own. Submissions are reviewed before they appear, and you can report a problem item. Submitting, viewing your submissions and reporting use your forum account; the first time, the app explains what it will send to the workshop service and only sends it after you agree.
- **Floating companion.** A pet's Show outside the app can now be set to the companion from the room, so she stays in the floating window. In the floating window a single tap interacts and a double tap opens the chat (pixel pets work the same way now). The companion room also reacts to tilting and shaking the phone. The floating companion uses more battery than a pixel pet.
- **tawcroot fast launch (experimental, off by default).** Turn it on under Diagnostics › Developer options and the local engine starts with tawcroot: on the test phone, startup went from about 5 seconds to about 1.5, and package installs and apt are faster too. If it can't start, the app falls back to the usual method, which doesn't count as a start failure. Only one of it and direct launch can be on. The first start after turning it off tidies up the files it left behind.
- **Very long tool output shows only its start and end.** Command output tens of thousands of lines long no longer bogs the chat down: the middle is folded, and View all opens the full text on its own page, where you can jump to the start or end and copy everything.
- **More Tavern: group chats and the full-page canvas.** You can start a group chat with speakers taking turns, and the visual novel layout changes the stage with the speaker. The full-page canvas (a trial switch in Tavern settings, off by default) runs a card's own HTML and scripts in an isolated web view and supports the Tavern Helper interfaces cards commonly use; when a card script asks you for input or a button, the app's own dialogs handle it. The stage panel can play a card's music. Each reply shows an estimated cost at DeepSeek's official prices (peak and off-peak priced separately; public holidays come out a little high), and you can set a per-turn cost alert, off by default.
- **Phone control: the background screen and Shell connection recover on their own.** A first failed connection no longer leaves them unavailable, and an app update no longer reuses the old service. Leftover background resources can now be released instead of staying stuck (#1096, #1104). The phone control page is simpler: it shows only the permission or connection step that is missing, rarely used items such as Root and Sui expand when needed, and the self-check has its own page.
- Other new features: archived chats can be deleted; installed plugins can be filtered; custom providers support custom request headers, also used for model discovery; SSH hosts support compression after authentication and connecting to an existing instance; the update sheet can export the downloaded package as a fallback for phones that need to re-sign it themselves; Shizuku and local ADB can complete self-updates directly; the suggestions on the new-chat start page can be turned off.
- **Many stability fixes.** This version brings in over a hundred fixes to the runtime, bridge, media and update flow, mainly: how sessions, attachments, media and files are written in direct launch mode; messages and recovery when storage is full; recovery after a request is cut off or the process is killed; masking credentials in logs and diagnostics; the timeout not applying after an update download is redirected to another domain; and a reset that keeps your files no longer losing the contents of hard-linked files. Chat, terminal, plugins, settings and accessibility get about sixty more fixes. A later batch adds: scheduled tasks computing wrong dates for rules like the last-but-N weekday of a month, the Nth workday of a week, or plain and numbered weekdays mixed; skills vanishing from the web slash menu, the first message after changing the default preset still using the old one, and a failed web search key save being treated as success; empty locks, empty markers and self-update leftovers when the process is killed midway; and a false incompatibility report when upgrading the engine with tawcroot on.
- **How this version was checked.** An earlier test build went through the main features on one phone (vivo X200 Pro, Android 16). What was merged after it, the rewritten background screen connection, resource release, Tavern group chats and the full-page canvas, and the last batch of fixes above, hasn't been tried on a real phone. Most fixes have only been through automated tests and compile checks. Direct launch is still blocked by the system on some phones (including that one), and the app then falls back to compatible launch. If you hit a problem, please export diagnostics and open an issue.

## 1.0.15 · 2026-11-10

### 中文

- **从这一版起，更新引擎不再清空 Linux 环境。** 这次运行时又有改动，所以还是下整包；但更新时只替换 App 管理的引擎部分（DSH、Node、pnpm、桥接和它们的目录），用 `apt` 装的工具、默认位置的 npm 全局包、Python / pip 包、配置和工作区都会保留。从 1.0.14 升上来就生效。Node 版本变了时，第三方原生扩展仍可能要重新编译。
- **如果更新停下来了，先别重置。** App 确认不了现有环境和新引擎兼容、更新清单损坏，或者旧进程没停干净时，会停止更新并说明原因，原环境原样保留。按提示重试；还不行就导出诊断并开 issue，不要重置环境或卸载 App。
- **匿名使用统计多报两项：手机型号和厂商系统版本。** 型号是系统给的代号（如 `V2405A`），系统版本如 OriginOS 5.0、HyperOS 2.0，用来看问题集中在哪些机型和系统上。不含序列号、Android ID 这类能认出某一台手机的信息，仍可在「隐私与分享」里关掉。
- **这一版没有在真机上验证过。** 上面这套保留环境的更新流程和扫码配对只经过自动测试和编译检查。遇到问题请开 issue 反馈。
- 扫码配对电脑：修好相机打不开、从相册识码报 `MlKitContext has not been initialized` 的问题（#802）。扫码前会按需准备 ML Kit，不需要打开手机操控的「本机文字识别」，也不会改它的开关；SDK 出错和图里没有二维码会分开提示。
- 引擎和运行环境：上一次启动迟到的日志不再混进这次的故障快照和诊断；停止和自动安全模式同时发生时，状态不会被旧的「正在停止」盖回去；停止后迟到的刷新不会把已撤掉的前台通知发回来；持久终端的就绪判断不再受系统时间跳变影响。
- 通知和视频：审批点过、结果还没回来时重发的通知保留你的决定，显示「正在处理」，不再给按钮；上一次申请迟到的失焦回调不会再暂停刚恢复的视频。
- 其他修复：永久删除对话时一并删掉迁移留下的临时正文；最近会话的桌面快捷方式迁移失败时保留旧入口，下次再试（#22）；Agent Team 冷恢复时，子 agent 已领取的初始输入不再被判失败（实验功能）。

### English

- **From this version on, updating the engine no longer wipes the Linux environment.** The runtime changed again, so this is still a full download, but an update now replaces only the engine parts the app manages (DSH, Node, pnpm, the bridge and their folders). Tools installed with `apt`, npm global packages in the default location, Python and pip packages, configuration and workspaces are kept. This already applies when updating from 1.0.14. When the Node version changes, third-party native extensions may still need rebuilding.
- **If the update stops, don't reset.** When the app can't confirm the existing environment works with the new engine, the update manifest is damaged, or old processes haven't stopped, it stops the update, says why and leaves the environment as it was. Retry as it suggests; if it still fails, export diagnostics and open an issue rather than resetting the environment or uninstalling the app.
- **Anonymous usage stats now include two more items: the phone model and the maker's system version.** The model is the code the system reports (such as `V2405A`), and the system version is something like OriginOS 5.0 or HyperOS 2.0; they show which phones and systems problems cluster on. Nothing that identifies a single phone, such as a serial number or Android ID, is included, and you can still turn the stats off in Privacy and sharing.
- **This version hasn't been verified on a real phone.** The update flow that keeps the environment and pairing by scanning have only been through automated tests and compile checks. If you hit a problem, please open an issue.
- Pair a computer by scanning: fixed the camera not opening and gallery scans failing with `MlKitContext has not been initialized` (#802). ML Kit is prepared on demand before scanning; you don't need to turn on the phone control's on-device text recognition, and its switch isn't changed. An SDK failure and an image with no QR code are now reported differently.
- Engine and runtime: late log lines from the previous start no longer end up in this start's failure snapshot and diagnostics. When stopping and automatic safe mode happen together, an old Stopping state no longer overwrites the current one. A late refresh after stopping no longer brings back a foreground notification that was already removed. The persistent terminal's readiness checks are no longer thrown off by the system clock jumping.
- Notifications and video: a notification re-sent after you answered an approval but before the result came back keeps your decision and shows Processing, with no buttons. A late focus-loss callback from an earlier request no longer pauses a video you just resumed.
- Other fixes: deleting a chat for good also removes the temporary text left by migration. If moving the recent-chat home screen shortcuts fails, the old entry stays and it tries again later (#22). In Agent Team cold recovery, initial input a sub-agent had already taken is no longer marked failed (experimental feature).

## 1.0.14 · 2026-11-09

### 中文

- **更新前请注意：这一版的运行时有更新，所以还是下整包。** 内置引擎仍是 DSH 0.2.2-rc.1，变的是我们给它打的补丁和桥接层。升级后 Linux 环境里只保留 `/root`，用 `apt` 装的软件和放在 `/usr/local`、`/opt` 等目录的文件需要重新装。对话和设置不受影响。
- **这一版没有在真机上验证过。** 后台屏实时预览、多个后台任务、按截图坐标操作、本机文字识别、扫码配对和伙伴小屋的新功能都只经过自动测试和编译检查。遇到问题请开 issue 反馈。
- **新权限和新组件：** App 新声明了相机权限，只在扫码配对电脑时用；不给权限也可以从相册识图或粘贴配对链接。手机操控内置了 Google ML Kit 中文文字识别，默认开启：识别在手机上完成，截图和文字不会发给 Google，但 Google 的 SDK 会收集机型、应用版本、耗时等使用统计。不想要可以在手机操控页或「隐私与分享」里关掉「本机文字识别（ML Kit）」，关掉后不会加载它。
- 手机操控 · 多任务：每个对话的手机任务各自批准、暂停、停止。后台任务最多可以同时跑 3 个，在「不打扰模式」页的「后台任务上限」里设置，默认 1 个。悬浮条和通知上的停止、暂停、插话只作用于显示时的那个任务。
- 手机操控 · 看和点：「不打扰模式」页可以打开「实时查看后台屏」（默认关），App 内和悬浮小窗都能看，只读，最多每秒 5 帧，画面不存盘。找不到控件时可以按截图坐标点击、长按和滑动：截图 30 秒内有效，窗口一切换就作废；同一任务里第一次这样操作某个应用要你许可，发送、支付、删除仍然每次确认。输入文字后会回读核对，对不上时如实报告。
- 手机操控 · 技能和自检：任务成功后可以「存成技能」，起草时去掉联系人、号码、消息正文等个人信息，先预览、可修改，再装成 DSH 技能。手机操控页加了本机自检。
- 伙伴小屋 · 鲸鱼娘：她现在随 App 一起装好，第一次进小屋时自动安置，不用再自己导入素材包。模型作者是 B 站「Mao绒绒家园」，经作者授权随 DSH Go 分发。
- 伙伴小屋：菜单里的「主动邀请」换成「她多主动」，分安静、偶尔（默认）、常常、话多四档；别的对话跑完或出错时她提不提，在「她会提起什么」里分项开关。批准卡、提问卡和聊天记录在小屋里就能处理和翻看。日期、名字这些上下文不再写进你发出的消息里。完整模式可以打开自动想起记忆。
- 伙伴小屋 · 导入模型：模型文件夹直接打成 zip 也能导入。模型自带的表情和动作能用了，可以在菜单「动作和表情」里试、起名、标成 AI 可以用。蒙版多的精细模型也能画对，旧手机上更流畅；导不了的旧模型会说清原因。缺适配的模型可以让你配好的 AI 帮她适配：只发参数名单，不发模型文件，可以撤销，也可以关掉自动适配。
- 宠物：宠物选择里可以导入自己的像素宠物包，也能导入 Codex 宠物，转换后和原来不一样的地方会说明；长按自己导入的宠物可以删掉。
- 远程：Remote 电脑上也能开终端，电脑上关了终端时会提示去哪里打开；会话「文件」页可以直接「传文件到电脑」。「扫码配对电脑」要等 Remote 服务器支持后入口才会出现，线上服务器目前还没开。
- 诊断：诊断页可以在你逐次确认后采集系统输入法日志，帮助排查键盘自己收起的问题（#366）。只保留白名单里的事件，不记录输入内容和候选词。
- 网页版：关掉「手机布局」看官方网页版时，标题行左边的返回按钮换成 App 标记（点它仍是返回），DSH Web 侧栏打开时自动让开；系统返回会先收起官方侧栏。
- 其他修复：文件名清理后只剩空白时改用 `file`，上传不再被拒；宠物语音草稿和剪贴板预览截短时不拆开表情；锁屏时审批和分组摘要通知只显示公共标题；系统语音初始化失败后，下一次会重新创建；无障碍服务销毁后，迟到的连接不再重建悬浮层；远程主机换连接后，打开着的文件预览继续刷新（#465）；重新解包运行环境时补上 Android 附加组的组名（#159）。

### English

- **Before you update: this version changes the runtime, so it's a full download again.** The built-in engine is still DSH 0.2.2-rc.1; what changed are the patches we apply to it and the bridge layer. Only `/root` stays in the Linux environment, so software installed with `apt` and files in `/usr/local`, `/opt` and similar places need installing again. Chats and settings are kept.
- **This version hasn't been verified on a real phone.** Live background preview, multiple background tasks, actions by screenshot coordinates, on-device text recognition, pairing by scanning and the new companion room features have only been through automated tests and compile checks. If you hit a problem, please open an issue.
- **New permission and new component:** the app now declares the camera permission, used only to scan when pairing a computer; without it you can still read the code from a gallery image or paste the pairing link. Phone control now bundles Google ML Kit Chinese text recognition, on by default. Recognition runs on the phone and screenshots and text are not sent to Google, but Google's SDK collects usage statistics such as device model, app version and timing. If you don't want it, turn off On-device text recognition (ML Kit) on the phone control page or in Privacy and sharing; once off, it isn't loaded.
- Phone control, multiple tasks: each chat's phone task is approved, paused and stopped on its own. Up to 3 background tasks can run at once; set it under Background task limit on the Non-disruptive mode page (default 1). Stop, pause and interject on the floating bar and the notification act only on the task they were showing.
- Phone control, seeing and tapping: on the Non-disruptive mode page you can turn on Live background preview (off by default) to watch the background screen in the app or in a small floating window. It's view-only, at most 5 frames a second, and frames aren't saved. When no control can be found, the agent can tap, long-press and swipe by screenshot coordinates: a screenshot is valid for 30 seconds and is dropped as soon as the window changes. The first such action on an app within a task asks you; sending, paying and deleting still ask every time. Typed text is read back, and a mismatch is reported as it is.
- Phone control, skills and self-check: after a task succeeds you can Save as a skill. The draft leaves out contacts, numbers, message text and other personal details, and you can preview and edit it before it's installed as a DSH skill. The phone control page has a local self-check.
- Companion room, the whale girl: she now comes with the app and settles in the first time you open the room, so there's no pack to import. The model is by Mao绒绒家园 on Bilibili and is distributed with DSH Go with the author's permission.
- Companion room: the menu's invitation switch is now How often she speaks up, with four levels: Quiet, Now and then (default), Often and Chatty. Whether she mentions another chat finishing or failing is set item by item under What she brings up. Approval cards, question cards and the chat history can be handled and read right in the room. Context such as the date and your name is no longer written into the messages you send. Full mode can turn on automatic memory recall.
- Companion room, importing models: a zipped model folder can be imported as is. A model's own expressions and motions now work; try them, name them and mark them as usable by the AI under Moves and faces in the menu. Detailed models with many masks draw correctly, older phones run smoother, and an old model that can't be imported says why. A model that needs fitting can be adapted by the AI you configured: only the parameter list is sent, never the model files, and you can undo it or turn automatic fitting off.
- Pets: the pet picker can import your own pixel pet pack, and Codex pets too, with a note on anything that came out different from the original. Long-press a pet you imported to delete it.
- Remote: you can open a terminal on a Remote computer (if terminals are turned off on the computer, the app says where to turn them on), and a session's Files page can Send files to the computer directly. Pair a computer by scanning only appears once the Remote server supports it; the public server hasn't turned it on yet.
- Diagnostics: after you confirm each time, the diagnostics page can collect system keyboard logs to help track down the keyboard closing on its own (#366). Only allowlisted events are kept; typed text and suggestions are never recorded.
- Web: with the phone layout off on the official web page, the back button at the left of the title row is now the app mark (tapping it still goes back), and it moves out of the way when the DSH Web sidebar opens. System back closes the official sidebar first.
- Other fixes: a file name left blank after cleaning falls back to `file`, so uploads are no longer refused. Pet voice drafts and clipboard previews no longer split emoji when shortened. On the lock screen, approval and grouped summary notifications show only a public title. System text-to-speech is created again after it failed to start. A late connection to an accessibility service that was already destroyed no longer rebuilds the overlay. Open file previews keep refreshing after the remote host switches connections (#465). Unpacking the runtime environment again restores the group names for Android's supplementary groups (#159).

## 1.0.13 · 2026-11-08

### 中文

- **更新前请注意：这一版的运行时有更新，所以还是下整包。** 内置引擎仍是 DSH 0.2.2-rc.1，变的是我们给它打的补丁。升级后 Linux 环境里只保留 `/root`，用 `apt` 装的软件和放在 `/usr/local`、`/opt` 等目录的文件需要重新装。对话和设置不受影响。
- **这一版没有在真机上验证过。** App 内的视频播放和存视频到相册只经过自动测试和编译检查，没在手机上放过。遇到问题请开 issue 反馈。
- 新对话首页：建议换成横排小卡片，下面一行小技巧会自动轮换，点一下换下一条。首页就能选这次对话的模型、Agent 预设和权限，第一条消息发出前生效；设置失败时消息不会发出，留在输入框里。
- 视频：点视频在 App 内播放，可以播放、暂停和拖动进度，放不了时仍能用其他应用打开；视频也能保存到相册。没有封面的本机视频会取首帧当封面，远程视频只在你主动打开时才下载。
- 图片：加载失败时可以点「重新加载」，只重新读取文件，不会重新生成，也不会再收生成费用。
- 图像与视频设置：API 地址填根地址，编辑时可以预览请求地址；换站点或跨站点复用 Key 要先确认。「检查已保存配置」只检查配置本身，不联网验证 Key、余额或模型权限。
- 计划模式：重新打开对话后恢复之前选的计划模式，后面的命令失败也不会把它清掉。
- 手机操控：停止或换任务后，旧任务不会再启动应用、按键、点击或滚动；后台屏画面过期时会拒绝操作并要求刷新；横向列表的手势方向不再反；太短的滑动直接拒绝；所选模式和实际的 Shizuku / Sui 不一致时不再报就绪，并说明原因。
- 远程：迟到的退出登录不会再删掉新登录的凭据，旧的登录动作不会切到你后来选的服务器；自建服务器邮箱登录时连按完成键不再重复提交；较大的设置写入不再执行两次。
- 引擎：启动失败时先显示正在停止，并优先显示这次的原因；引擎服务没就绪不再被说成版本不支持；运行环境安装失败页可以直接导出诊断包；工作区索引损坏时可以改用独立的救援索引；插件安装输出里的中文和 emoji 不再乱码（#658）；空闲时排队的通知不再挡住永久删除对话（#687）；坏掉的 Agent 预设会显示实际的加载失败原因（#75）。
- 运行环境：重置前确认相关进程都已退出；升级中途被打断时保留要带走的用户文件。安全模式移走危险文件只完成一部分时会如实报告，可以重试剩下的。
- 文件和分享：很长的文件名按字节截短，不会切开表情，也保留扩展名。
- 插件开发：插件省略能力参数时按 v1 的默认处理，不再当成空列表（#656）。

### English

- **Before you update: this version changes the runtime, so it's a full download again.** The built-in engine is still DSH 0.2.2-rc.1; what changed are the patches we apply to it. Only `/root` stays in the Linux environment, so software installed with `apt` and files in `/usr/local`, `/opt` and similar places need installing again. Chats and settings are kept.
- **This version hasn't been verified on a real phone.** In-app video playback and saving videos to the gallery have only been through automated tests and compile checks, never played on a phone. If you hit a problem, please open an issue.
- New chat page: suggestions are now small cards side by side, with a tip line below that changes on its own; tap it for the next tip. You can pick this chat's model, Agent preset and permissions right on the page; they apply before the first message is sent, and if applying them fails the message stays in the composer instead of going out.
- Video: tap a video to play it in the app, with play, pause and seeking; if it won't play you can still open it in another app. Videos can be saved to the gallery too. A local video with no poster uses its first frame; a remote video is downloaded only when you open it.
- Images: when an image fails to load you can tap Reload. It only reads the file again; it doesn't regenerate or charge for generation again.
- Image and video settings: enter the API root as the address, and preview the request address while editing. Switching sites or reusing a key across sites asks first. Check saved configuration checks only the configuration; it doesn't go online to verify the key, balance or model access.
- Plan mode: reopening a chat restores the plan mode you chose, and a later command failing no longer clears it.
- Phone control: once a task stops or is replaced, the old one no longer launches apps, presses keys, taps or scrolls. Actions on a stale background screen are refused with a request to refresh. Gestures on horizontal lists no longer go the wrong way, swipes too short to register are refused, and when the selected mode doesn't match the actual Shizuku or Sui provider it no longer reports ready and says why.
- Remote: a late sign-out no longer deletes the credentials of a newer sign-in, and an old sign-in action no longer switches to a server you picked later. Pressing Done repeatedly while signing in by email on a self-hosted server no longer submits twice, and large settings writes no longer run twice.
- Engine: a failed start shows that it's stopping first and puts this attempt's reason ahead of older failures. An engine service that isn't ready is no longer reported as an unsupported version. The runtime install failure page can export a diagnostics bundle directly. A damaged workspace index can be swapped for a separate rescue index. Chinese and emoji in plugin install output are no longer garbled (#658). Notifications queued while idle no longer block deleting a chat for good (#687). A broken Agent preset shows the actual reason it failed to load (#75).
- Runtime environment: a reset first makes sure the related processes have exited, and an upgrade interrupted halfway keeps the user files it was carrying over. When safe mode moves dangerous files away and only part of it succeeds, it says so and you can retry the rest.
- Files and sharing: very long file names are shortened by bytes without splitting emoji, and keep their extension.
- Plugin development: a plugin that leaves out the capabilities parameter gets the v1 default instead of an empty list (#656).

## 1.0.12 · 2026-11-07

### 中文

- **更新前请注意：这一版的运行时有更新，所以还是下整包。** 内置引擎仍是 DSH 0.2.2-rc.1，变的是我们给它打的补丁。升级后 Linux 环境里只保留 `/root`，用 `apt` 装的软件和放在 `/usr/local`、`/opt` 等目录的文件需要重新装。对话和设置不受影响。
- **这一版没有在真机上验证过。** 目前在 x86_64 模拟器上用测试模型走过从 1.0.11 升级：运行时完成替换，对话和定时任务都在，`/root` 保留、`/usr/local` 清掉，升级后发消息正常。伙伴小屋只经过自动测试，没在模拟器上打开过。 遇到问题请开 issue 反馈。
- 伙伴小屋（新）：从「切换主机」面板进入的 Live2D 伙伴页面，可以摸摸她、和她聊天。轻量模式由手机直接调模型，不用启动引擎；完整模式在当前主机上开一个普通会话，能用主机的工具，审批照常。她会记得你写下的事；可以用手机自带的朗读或你自己配置的语音服务说话，也能用你自己的录音克隆音色，录音只发给你选的那个服务。Live2D 运行库和角色模型不随 App 提供，需要自己导入素材包。
- 悬浮宠物：长按打开半轮盘，新增「截图」，截下当前屏幕带进新对话的草稿，不会自动发送。需要 Android 11 及以上。
- 图片：点图片全屏查看，双指缩放、双击放大；同一组图片可以左右滑动切换。
- 英文界面：审批理由、插件市场分类和插件详情不再显示中文；英文的思考内容不再出现多余的翻译按钮。
- 对话：同一轮里的多段正式回答都会保留，不再被误折叠；上下文用量的估算说明更清楚。
- 远程：没选工作区时，新对话落到最近用过的工作区，新对话页会显示它；主机上一个工作区都没有时会写明「主机默认目录」。新增 `设置 › 远程主机 › 精简历史`，支持的 DSH Remote 主机可以只传历史工具输出的摘要。SSH 认证途中断线会继续重连，不再当成密钥错误，启动失败时显示详情。连接详情里能看到实际走的路径和 IPv4 / IPv6。
- 引擎：一个被改名或损坏的会话目录不再让整个引擎起不来，其余对话照常显示；安全模式在数据坏掉时用独立的数据目录启动，原来的对话保持原样。用 OpenAI 兼容协议接 Gemini 不再被 400 拒绝。插件安装、更新和热更新时的并发问题已修复；大量文本截断不再切坏字符，编辑文件时保留原来的 BOM 和行尾。
- 手机操控：OPPO、realme 等机型上确认卡的按钮点不动、只能等倒计时结束的问题已修复（#608、#632）。确认卡不再按触摸事件的字段猜是不是真手指，改成只拒绝 App 自己发出的点击，助手仍然不能替你点「允许」。这一项没在这些机型的真机上验证过。另外，无障碍服务被系统打断时不再直接停止本次操作；后台屏刚打开时的黑帧不再被报成安全窗口；无障碍授权自动恢复失败时会说明原因；通知上的两个停止按钮改叫「停止手机操控」和「停止引擎」。
- 设置：重置运行环境的确认框写明，`/root` 里没保留的内容（包括工作区文件、`AGENTS.md` 和插件自己存的数据）也会一起删除。
- 网页版：原版布局下侧栏按钮不再被 App 的浮钮挡住；顶栏按钮不再独占一排。

### English

- **Before you update: this version changes the runtime, so it's a full download again.** The built-in engine is still DSH 0.2.2-rc.1; what changed are the patches we apply to it. Only `/root` stays in the Linux environment, so software installed with `apt` and files in `/usr/local`, `/opt` and similar places need installing again. Chats and settings are kept.
- **This version hasn't been verified on a real phone.** So far it has run on an x86_64 emulator with a test model, updating from 1.0.11: the runtime was replaced, chats and scheduled tasks were kept, `/root` stayed and `/usr/local` was cleared, and messages worked after the update. The companion room has only been through automated tests and wasn't opened on the emulator. If you hit a problem, please open an issue.
- Companion room (new): a Live2D companion page, opened from the host switcher. You can pat her and talk to her. Light mode calls the model straight from the phone with no engine to start; full mode opens an ordinary conversation on the current host, with its tools and its usual approvals. She remembers what you write down for her, can speak with the phone's own text-to-speech or a speech service you configure, and can clone a voice from your own recording, which is sent only to the service you choose. The Live2D runtime and character models don't ship with the app; you import a pack yourself.
- Floating pet: a long press opens a half wheel with a new Screenshot item that takes the current screen into a new chat's draft, without sending it. Requires Android 11 or later.
- Images: tap an image to view it full screen, pinch or double-tap to zoom, and swipe between images of the same group.
- English interface: approval reasons, plugin market categories and plugin details no longer show Chinese, and English reasoning no longer shows a needless Translate button.
- Chat: every final answer in a turn is kept instead of being folded away by mistake, and the context usage estimate is explained more clearly.
- Remote: with no workspace selected, a new chat starts in the workspace you used last and the new chat page shows it; a host with no workspace at all says "Host default folder". New `Settings › Remote host › Compact history` lets supporting DSH Remote hosts send only summaries of past tool output. An SSH connection dropped during authentication keeps reconnecting instead of being reported as a key error, and a failed start shows its details. Connection details show the path actually used and IPv4 or IPv6.
- Engine: one renamed or damaged session folder no longer stops the whole engine from starting, and the other chats still show; safe mode starts on a separate data folder when the data is damaged, leaving the original chats untouched. Gemini through the OpenAI-compatible protocol is no longer rejected with a 400. Concurrency problems when installing, updating and hot-reloading plugins are fixed; many text truncations no longer cut characters apart, and editing a file keeps its BOM and line endings.
- Phone control: on OPPO, realme and similar phones the confirmation card's buttons no longer ignore taps until the countdown runs out (#608, #632). The card no longer guesses from touch event fields whether a finger is real; it only refuses taps the app itself sends, so the assistant still can't tap Allow for you. This hasn't been verified on those phones. Also, an accessibility service interrupted by the system no longer stops the current action; the black first frame of a just-opened background screen is no longer reported as a secure window; when restoring accessibility access automatically fails, the reason is shown; the notification's two stop buttons are now "Stop phone control" and "Stop engine".
- Settings: the reset runtime dialog says that anything in `/root` you don't keep, including workspace files, `AGENTS.md` and data plugins store themselves, is deleted too.
- Web UI: in the original layout the sidebar button is no longer covered by the app's floating button, and the header buttons no longer take a row of their own.

## 1.0.11 · 2026-11-05

### 中文

- **更新前请注意：这一版换了运行时，内置引擎升到 DSH 0.2.2-rc.1。** 升级后 Linux 环境里只保留 `/root`，用 `apt` 装的软件和放在 `/usr/local`、`/opt` 等目录的文件会被清掉，需要重新装。对话和设置不受影响。也因为换了运行时，这次还是下整包。新引擎写入后，定时任务不保证还能被旧版引擎读回，不建议退回旧版。
- **这一版的引擎升级还没在真机上验证过。** 目前在 x86_64 模拟器上用测试模型走过从 1.0.10 升级、发消息、定时任务、窄屏网页版和手机工具，没用过真实模型账号。遇到问题请开 issue 反馈。
- 网页版：手机宽度下改用官方的抽屉和设置页，顶部的菜单按钮打开官方抽屉。平板和横屏沿用原来的布局。
- 定时任务：**这里改了 1.0.10 的规则。** 官方页面新增的手动新建现在能用：你自己在页面或 App 里新建、修改任务不再二次确认，和官方一致。助手用工具新建、修改任务仍然要单独确认，拒绝或两分钟内没确认都不保存。确认卡防不住能读到凭据文件的程序，不能代替系统隔离。
- 定时任务：助手现在创建的任务用新的规则格式，列表里显示「自定义」，和官方一致。这类任务在 App 里能改名字和指令，时间不在这里改，请在对话里让助手改。
- 对话：手机顶栏把位置留给标题，第二行只放状态和工作区；输入框点进去展开成两行，换模型的按钮就在里面。左滑面板在开着对话时显示这段对话的信息和插件。
- 动效：新增「灵动动效」，有按压回弹、卡片展开成页面，文字匀速吐出并淡入。默认开启，省电模式和系统关闭动画时不生效，可在 `设置 › 性能` 里关掉。
- 插件：新增五个可放置的位置：`+` 面板的工具、侧栏的操作、回合脚注、插件页面板和弹窗面板。
- 手机操控：后台截图处理好了带行填充的画面，操作结束后浮层和触摸都会恢复，已结束的调用不再占着队列。
- 更新：取消下载后不再改写已有分片；响应头或错误内容很慢时不再一直占着连接；升级后的清理不再删掉刚校验好的新安装包。
- 分享和文件：损坏的分享链接会被拒绝；截断文字时不再切开表情；保存文件时先占住文件名，互不覆盖。
- 远程：请求超时后不再启动迟到的请求，也不再留下迟到的连接；重连不会取消已经选定的系统听写。
- 语音：录音读取失败时结束这次录音，不再留下半截文件；迟到的取消回执不再影响新一轮。
- 引擎：大量后台路径减少了重复计算和内存分配，比如长输出截断、文件搜索和会话列表。
- 限制：官方远程插件 0.6.2 还不支持新版的修改和立即运行，通过它连 0.2.2 主机时不能修改、删除或立即运行定时任务，可以查看。如果你在配置里完整复制过旧版的预设，新引擎可能启动不了这个预设，做法见 `docs/maintenance/dsh022-saved-preset-migration.md`。

### English

- **Before you update: this version changes the runtime, and the built-in engine is now DSH 0.2.2-rc.1.** Only `/root` stays in the Linux environment. Software installed with `apt` and files in `/usr/local`, `/opt` and similar places are removed and need installing again. Chats and settings aren't affected. Because the runtime changes, this is a full download. Once the new engine has written them, scheduled tasks may not read back on an older engine, so going back isn't recommended.
- **The engine upgrade hasn't been verified on a real phone yet.** So far it has run on an x86_64 emulator with a test model: updating from 1.0.10, messages, scheduled tasks, the narrow web UI and phone tools. No real model account was used. If you hit a problem, please open an issue.
- Web UI: at phone width it now uses the official drawer and settings sheet, and the menu button at the top opens the official drawer. Tablets and landscape keep the previous layout.
- Scheduled tasks: **this changes the rule from 1.0.10.** The official page's new manual create now works: when you create or edit a task yourself on the page or in the app, there's no second confirmation, as upstream has it. When the assistant creates or edits one through its tools, it still needs separate confirmation, and rejecting or not confirming within two minutes saves nothing. The card can't stop a program that can read the credentials file, so it doesn't replace system isolation.
- Scheduled tasks: tasks the assistant creates now use a new rule format and read "Custom" in the list, as on the official page. You can change their name and instruction in the app. To change the time, ask the assistant in a chat.
- Chat: the phone header gives its room to the title, with only status and workspace on the second line. The composer opens into two rows when you tap it, with the model button inside. With a chat open, the swipe panel shows that chat's info and plugins.
- Motion: a new "Fluid motion" setting adds press rebound, cards that expand into pages, and text that streams at an even pace and fades in. It's on by default, has no effect in battery saver or when the system turns animations off, and can be turned off in `Settings › Performance`.
- Plugins: five more places to put things: tools on the `+` panel, actions in the side panel, turn notes, panels on a plugin's own page, and panels that open as a sheet.
- Phone control: background screenshots handle frames with row padding, the overlay and touch come back after an action, and finished calls no longer hold up the queue.
- Updates: cancelling a download no longer rewrites existing chunks, a slow response header or error body no longer holds a connection, and cleanup after an update no longer deletes a freshly verified package.
- Sharing and files: damaged share links are refused, truncating text no longer cuts an emoji in half, and saving a file claims its name first so saves don't overwrite each other.
- Remote: a request that timed out no longer starts late or leaves a late connection, and reconnecting no longer cancels a system dictation you already chose.
- Voice: a failed recording read ends that recording instead of leaving a partial file, and a late cancel no longer affects the next round.
- Engine: many background paths do less repeated work and allocate less, such as long output truncation, file search and the session list.
- Limits: the official remote plugin 0.6.2 doesn't support the new edit and run yet, so through it on a 0.2.2 host you can view scheduled tasks but not edit, delete or run them. If you copied a whole old preset into your config, the new engine may fail to start it; see `docs/maintenance/dsh022-saved-preset-migration.md`.

## 1.0.10 · 2026-11-04

### 中文

- **更新前请注意：这一版换了运行时。** 升级后 Linux 环境里只保留 `/root`，用 `apt` 装的软件和放在 `/usr/local`、`/opt` 等目录的文件会被清掉，需要重新装。对话和设置不受影响。也因为换了运行时，这次还是下整包。
- 定时任务：新建任务、修改任务的名称、指令或时间，都要单独确认。确认卡会展示完整指令、规则、时区和实际触发时间；完全权限、自动审查和「本对话都允许」都不能代替这次确认。拒绝、两分钟内没确认或没有可用的确认界面时，这次改动不会保存。限制：更新前已经存在的任务不会补做授权，请检查并删除不认识的任务；远程主机要装同样的引擎修复才有这道检查；授权不能代替凭据和工具执行的系统隔离。这项还没在真机上验证过，遇到问题请开 issue 反馈。
- 动效：弹窗和返回手势跟手，松手后顺着手指的速度由弹簧收住；拉过头有阻尼，回弹途中再抓住会从当前位置接着拖。
- 动效：按压改用弹簧；滚动列表时不再闪一下按下的效果，快速点按也看得见。
- 动效：等待的三个点换成思考或正文时不再硬切；思考文字上有一道缓慢的亮度扫光，图标转得更慢；工具之后直接出正文时，回复不再跳一下；输入框多一行时平滑长高。
- 动画开关现在也管页面切换、底部弹窗和壁纸、启动画面的预览。系统的「移除动画」同样生效，App 开着时改也立刻生效。弹窗移动时不做模糊，只在停稳后模糊，中低端手机上更省。这些手感还没在真机上验证过，遇到问题请开 issue 反馈。
- 安装包小了约 13 MB：arm64 包不再带另外两种架构用不上的库。
- 远程：聊天输入框可以把文件上传到当前会话的工作目录，不再只能传图片。单个文件最大 200 MiB；走 Relay/TURN、未知路径或旧版主机时通常仍限 20 MiB，以主机的回复为准。这项还没在真实远程主机上验证过，遇到问题请开 issue 反馈。
- 远程：抽屉底部的主机图标直接打开连接详情，点主机名或下拉仍是切换主机；本机图标打开引擎页。
- 模型：`设置 › 模型` 顶部新增**新对话默认**，可以沿用上次的选择，也可以固定一个模型和思考深度。固定默认需要新版引擎支持。
- 对话：回复里由引擎提供的图片（比如表情包插件的图）现在能显示，不再一律显示“无法显示”。展开的待办清单超长时，滑到底不再被拉回，能看到最后几项。
- 对话：手动 `/compact` 不再在 120 秒时被中断，等待上限改为 30 分钟；模型、远程主机或代理自己的限制仍然有效。
- 不打扰模式：能力自检改用测试窗口实际收到的触摸来判断，并等新建的后台屏准备好，部分 Android 17 设备不再一直显示未就绪；后台屏被任务占用时提示任务结束后重试，失败提示会带上出错的步骤。这些还没在 Android 17 真机上验证过。
- 手机操控：拿不到有效画面时，不再把空白界面当成“界面没变”或“已经到底”，也不再把手势发出去就当成操作成功；读屏连接超时后也会关闭。
- 引擎：PRoot 启动早期的权限错误和符号链接循环会归为启动失败；启动前清理已确认无主的 PRoot 临时目录，清理失败不影响启动。
- 远程连接：每次新建连接都会重新尝试获取 TURN 凭据。
- 语音：下载模型时写入失败（比如磁盘满）会正常报错，不再卡住。
- 关于：展示原作者和 B 站、X、GitHub 主页的链接。

### English

- **Before you update: this version changes the runtime.** Only `/root` stays in the Linux environment. Software installed with `apt` and files in `/usr/local`, `/opt` and similar places are removed and need installing again. Chats and settings aren't affected. Because the runtime changed, this update is still a full download.
- Scheduled tasks: creating a task, or changing its name, instructions or time, now needs its own confirmation. The card shows the full instructions, rule, time zone and actual trigger time, and full access, auto review and **Allow for chat** can't stand in for it. If you reject it, don't confirm within two minutes, or no confirmation screen is available, the change isn't saved. Limits: tasks that existed before this update aren't reviewed retroactively, so please check them and delete any you don't recognize; a remote host needs the same engine fix to have this check; and the confirmation doesn't replace system isolation of credentials and tool execution. This hasn't been tried on a real device yet, so please open an issue if it misbehaves.
- Motion: sheets and the back gesture follow your finger, and on release a spring carries on at the finger's speed. Pulling too far meets resistance, and catching a sheet on its way back carries on from where it is.
- Motion: presses settle on a spring. Scrolling a list no longer flashes a press, and quick taps still show one.
- Motion: the waiting dots no longer cut to thinking or text. The thinking label has a slow brightness sweep and its icon turns more slowly. A reply no longer jumps when text comes straight after a tool, and the composer grows smoothly by a line.
- The animation switch now also covers page transitions, bottom sheets, and the wallpaper and launch previews. The system's remove-animations setting does too, including when changed with the app open. Sheets blur only at rest, not while moving, which is cheaper on mid-range and low-end phones. None of this has been felt on a real device yet, so please open an issue if it misbehaves.
- The APK is about 13 MB smaller: the arm64 package no longer carries libraries for the other two architectures.
- Remote: the composer can upload files to the current chat's working directory, not only images. Each file can be up to 200 MiB; over Relay or TURN, on an unknown path or with an older host the limit is usually still 20 MiB, and the host's reply decides. This hasn't been tried on a real remote host yet, so please open an issue if it misbehaves.
- Remote: the host icon at the bottom of the drawer opens the connection details directly, and the host name or dropdown still switches hosts. The local icon opens the engine page.
- Models: `Settings › Models` has **New chat defaults** at the top. Keep your last choice, or fix a model and thinking effort. A fixed default needs an engine that supports it.
- Chat: images the engine serves itself in replies, such as those from an emoji plugin, now load instead of showing "can't display". A long expanded to-do list no longer pulls back when you scroll to the end, so the last items can be seen.
- Chat: a manual `/compact` is no longer cut off at 120 seconds. It can now wait up to 30 minutes, though limits set by the model, a remote host or a proxy still apply.
- Do Not Disturb: the capability check now goes by the touches a test window really receives and waits for a new background screen to be ready, so some Android 17 devices no longer stay on Not ready. While a task holds the background screen, it says to retry when the task ends, and failures name the step that failed. None of this has been tried on an Android 17 device.
- Phone control: without a usable view of the screen, a blank capture no longer reads as "nothing changed" or "reached the end", and a sent gesture no longer counts as a success by itself. A screen-reading connection that times out is now closed too.
- Engine: permission and symlink-loop errors early in PRoot startup are classified as launch failures. Before a launch, PRoot temp directories confirmed abandoned are cleaned up, and a failed cleanup doesn't block the launch.
- Remote: each new connection tries again for TURN credentials.
- Voice: a failed write during a model download, such as a full disk, now reports an error instead of hanging.
- About: shows the original author, with links to their Bilibili, X and GitHub profiles.

## 1.0.9 · 2026-11-02

### 中文

- Android 17：不打扰模式能点了。系统删掉了后台屏下发输入要用的隐藏接口，root、Sui、Shizuku、自连 ADB 四条通道都只能读屏、点不了，现在改用还在的接口。我们手上没有 Android 17 真机，遇到问题请开 issue 反馈。
- Android 17：自连 ADB 用的 TLS 库（Conscrypt）升到 2.8.0，在 16 KB 内存页的设备上也能加载。
- 不打扰模式：新增「保持 X 通道」开关，默认关。打开后，通道断开、App 被杀或手机重启，都会自己连回去。root 打开后 DSH Go 会自己再向 root 管理器申请，给不给仍由管理器决定；没打开就绝不会自动执行 `su`。这个开关还没在真机上验证过，遇到问题请开 issue 反馈。
- 不打扰模式：读后台屏时按包名取目标 App 的窗口，不再只看第一个窗口；每次点按、滑动、按键只发一次，系统没确认时不再说「系统拒绝」，也不再让你去开 USB 调试；对后台屏按 HOME 这类系统键会直接失败，不再把物理屏送回桌面；root 的一键授权复用已连接的 root，不再多跑一次 `su`。
- 自连 ADB：在通知里输入配对码现在真的能配对了（以前每次都失败，结果还被丢掉，看起来没有任何反应），通知会显示配对结果。
- 手机操控悬浮条：胶囊 3 秒不碰就按「闲置时不透明度」变淡，碰一下恢复；卡片和等你处理的时候不变淡。开了「闲置时自动收起」的，还是先收成小球再变淡。
- 新增左滑快捷入口：在聊天区左滑，从右侧打开插件、引擎、设置等常用入口。可以在 设置 → 界面 里关掉，或者选显示哪些、调顺序。
- 会话：永久删除不再误报「此主机不支持」，引擎还没准备好时提示暂不可用；刚新建、还没写到磁盘的会话也能删了；删除一次只发一个请求。会话搜索跟随当前连接，不再用旧连接的结果回答。
- 对话：准备失败或中断时，还没被接收的输入按原顺序放回队列，不会丢。图片被拒时，不再一律让你换 V4.1 Flash，而是说明当前模型没声明支持图片，可以换模型或把自定义模型的输入类型改成「文本和图片」。
- 附件：单个文件上限从 30 MB 提到 200 MB，单条消息总量 400 MB；文件走引擎的流式上传。旧版主机上仍是 30 MB。
- 网络：引擎把 IPv4 和 IPv6 分开解析，网络拒绝 IPv6 查询时不再连带 IPv4 一起失败。PRoot 里的 git、curl、pip 这次没有覆盖到。
- 引擎：卡死时，停止和重置会等旧进程真正退出；启动早期堆内存耗尽会计入自动安全模式，不再每次打开都加载同一个插件。
- 更新：优先从 dl.dshtui.com 下载，并支持增量更新（这一版换了运行时，还是下整包，下一版起才会变小）；点了安装后没等到系统结果时，不再说「已取消安装」，安装包会留着。
- 插件市场：优先从 dl.dshtui.com 读目录，手机上留一份，读不到时用这份。
- 分享：导出和分享对话时，`Authorization` 请求头里的凭据会被隐藏。
- 文件：XLSX 预览的预算把铺开的空单元格也算进去；刷新之后不再被更早的修改时间覆盖。
- 终端：改名失败的结果晚到时，不再影响已离开的页面或重建后的终端。
- 插件：重载之后才完成的面板视图不再用旧注册回答；App 在后台时新建的流也会按时关闭；被关闭的连接中止的文件回调不再算成插件的错。
- 手机操控工具：`run_code` 能看到 intent、collect、tap_xy 的参数了；tap_xy 缺屏幕号时报错说对参数名。
- 诊断：快照里的内存和剩余存储单位对了，不再把 GiB 显示成 MB。
- 插件开发：插件技能和检查清单按 view v2 写，不再说只有 16 个组件。
- 性能：解压运行时并行解码；引擎日志成批处理；长对话只折叠新增的部分；重复打开会话列表跳过没变的记录；启动缓存在 Direct 模式下也生效；本机连接不等 mux 就能先加载会话列表。

### English

- Android 17: Do Not Disturb can tap again. The system removed the hidden interface the background screen used to send input, so root, Sui, Shizuku and self-paired ADB could all read the screen but not touch it; it now uses the one that remains. We don't have an Android 17 device, so please open an issue if it misbehaves.
- Android 17: the TLS library self-paired ADB uses (Conscrypt) is now 2.8.0, which loads on 16 KB-page devices.
- Do Not Disturb: a new "Keep this channel" switch, off by default. With it on, the channel reconnects by itself after a drop, the app being killed or a reboot. For root, DSH Go asks your root manager again by itself and the manager still decides; with it off, `su` never runs on its own. This switch hasn't been tried on a real device yet, so please open an issue if it misbehaves.
- Do Not Disturb: reading the background screen picks the target app's window by package instead of only looking at the first; each tap, swipe and key is sent once, and when the system doesn't confirm one it no longer says "rejected" or sends you to USB debugging settings; HOME and similar system keys on the background screen fail outright instead of sending the physical screen home; the one-tap root grant reuses the connected root instead of running `su` again.
- Self-paired ADB: typing the pairing code into the notification now really pairs (it used to fail every time and drop the result, so nothing seemed to happen), and the notification shows the outcome.
- Phone control overlay: the capsule fades to Idle opacity after 3 seconds untouched and comes back at a touch; the card and anything waiting for you stay solid. With Collapse when idle on, it still shrinks to a ball first and the ball fades.
- New left-swipe shortcuts: swipe left over the chat to open plugins, engine, settings and other common places from the right. Turn it off or choose and order the items in Settings → Interface.
- Sessions: permanent delete no longer says "this host doesn't support it" while the engine is starting; a new session that was never written to disk can be deleted; one delete sends one request. Session search follows the current connection instead of answering from the old one.
- Chat: input not yet accepted goes back to the queue in order when preparing fails or a turn is interrupted, so it isn't lost. Image refusals no longer send everyone to V4.1 Flash: they say the model doesn't declare image input, and that you can switch models or set a custom model's Input to Text + image.
- Attachments: up to 200 MB per file (was 30 MB) and 400 MB per message, uploaded through the engine's streaming route. Older hosts stay at 30 MB.
- Network: the engine resolves IPv4 and IPv6 separately, so a network that refuses IPv6 lookups no longer takes IPv4 down too. git, curl and pip inside PRoot aren't covered yet.
- Engine: when it hangs, stop and reset wait for the old process to really exit; running out of heap early in startup now counts toward safe mode, so the same plugin isn't loaded on every launch.
- Updates: downloads come from dl.dshtui.com first, with delta updates (this version changes the runtime, so it's still a full download; they get smaller from the next one); an install with no result from the system no longer says "cancelled", and the package is kept.
- Plugin market: the catalog comes from dl.dshtui.com first, with a copy kept on the phone for when it can't be read.
- Sharing: credentials in `Authorization` headers are hidden in exports and shares.
- Files: the XLSX preview's budget counts the empty cells it lays out; an older modified time can't overwrite a newer one after a refresh.
- Terminal: a late rename failure can't touch a page you left or a rebuilt terminal.
- Plugins: a panel view that finishes after a reload no longer answers from the old registration; a stream made while the app is in the background still closes on time; a file callback stopped by a closed connection isn't counted against the plugin.
- Phone control tools: `run_code` now sees the parameters of intent, collect and tap_xy; tap_xy's missing-screen error names the right parameter.
- Diagnostics: memory and free storage in the snapshot have the right units, no longer showing GiB as MB.
- Plugin development: the plugin skill and checklist describe view v2, not only 16 components.
- Performance: the runtime unpacks with parallel decoding; engine logs are batched; long chats fold only what's new; re-opening the session list skips unchanged records; the boot cache also works in Direct mode; the local connection can load the session list before the mux is up.

## 1.0.8 · 2026-11-01

### 中文

- 不打扰模式：「Shizuku 可用」改为看接口本身，不再要求装 Shizuku App——只装了 Sui（Magisk / KernelSU 模块）的设备也能直接用，状态里写明接口来自 Sui 还是 Shizuku；两者都没有、和有 Sui 但还没授权，提示分开说。
- 不打扰模式：新增 root 通道，给已 root（Magisk / KernelSU / APatch）但没有 Shizuku 的设备。只有你在页面上选了 root 才会第一次执行 `su`，授权走 root 管理器自己的弹窗；「自动恢复无障碍」的一键授予也能走 root。
- 不打扰模式：通道选择改成一个面板——关闭 / Shizuku / Sui / root / 自连 ADB，各自写明适合谁、现在什么状态，并标出推荐的那个（只推荐，不替你选）；失败时显示真实原因，不会悄悄换到别的通道。Sui 和 root 两条通道还没在真机上验证过，遇到问题请开 issue 反馈。
- 自连 ADB：修了「连接 → 启用」的检查死循环，端口可以手动填；切换通道时只断开要离开的那条，已经连好的 ADB 不再被一并断掉；一次操作被超时或停止打断后，不再复用旧连接，避免下一步收到上一步迟到的结果。
- 会话：可以永久删除对话（长按单删、多选批量删）；可以浏览并恢复已归档的对话；可以直接在某个文件夹里新建对话。
- 悬浮宠物：App 外的宠物和 App 内一样大；思考、子代理等动画完整显示，不再被裁掉；App 在后台时一轮结束，宠物气泡和通知照常出现；App 在后台时暂停宠物动画计时。
- 实时活动：运行状态显示在状态栏、锁屏和厂商灵动岛（如小米焦点通知），配宠物头像。
- 输入框上方：自动允许、插件胶囊不再各占一行；目标、待办、插件和状态条可以叠成一行卡片，点开有展开动画，叠着时左右滑动换到最前面。可以在 ui.json 里隐藏内置的插件胶囊。
- 手机操控悬浮条：重做成圆球、胶囊、圆角卡片三级，最常用的操作信息放在最前，暂停 / 停止重新排布，次要信息收进下一层。
- 插件设置：插件声明的字段都能显示，有中文标题优先用中文；十个常用插件补了中文字段说明；改一个字段只刷新那一行，不再卡；跳到网页版设置不再和它抢着改、也不会卡住。
- 图像与视频：设置页按服务商整理，同一服务商的几项服务共用一把 key，预设自动填好地址和模型。
- 对话：外接键盘可选 Enter 发送；在光标处输入 `/` 也能补全命令，不丢草稿；表格底色三档可选（带预览），表格紧贴段落也能正常显示；模型卡长名字完整显示，token 统一用 K / M；订阅渠道的上下文长度可以自己设。
- 外观：原生界面跟随主机设定的深浅色。
- 网页版：App 内的网页版可以上传文件。
- 渠道：思考级别留空不再让渠道失效。
- 性能：流式输出时复用已有的行和索引、复用已完成段落的扫描结果；侧边栏按需构造会话条目；顶栏状态文字不再重复测量。
- 源码：1.0.5–1.0.7 的源码已补进公开仓库，保留逐个提交的历史，对应的 tag 也改指到了正确的提交。

### English

- Do Not Disturb: Shizuku is now judged by its interface, not by the Shizuku app — devices with only Sui (a Magisk / KernelSU module) work as is, and the status says whether the interface comes from Sui or Shizuku. "Neither installed" and "Sui present but not authorized" are told apart.
- Do Not Disturb: a new root channel for rooted devices (Magisk / KernelSU / APatch) without Shizuku. `su` runs for the first time only after you pick root on the page, and the prompt is your root manager's own. The one-tap grant for auto-restoring accessibility can use root too.
- Do Not Disturb: picking a channel is one panel — off / Shizuku / Sui / root / self-paired ADB, each with who it's for and its current state, the recommended one marked (marked, never picked for you). Failures show the real reason and never switch channels behind your back. The Sui and root channels have not been tried on real devices yet — please open an issue if something goes wrong.
- Self-paired ADB: the connect → enable check no longer loops and the port can be entered by hand; switching channels closes only the one being left, so a connected ADB stays connected; after a step is interrupted by a timeout or Stop, the old connection is retired instead of reused, so the next step can't receive the previous one's late reply.
- Sessions: delete conversations for good (long-press one, or select several); browse and restore archived conversations; start a new conversation inside a folder.
- Floating pet: the pet outside the app is the same size as inside; thinking, subagent and other animations are drawn whole instead of clipped; a turn that ends while the app is in the background still reaches the pet's bubble and the notification; the pet's animation timer pauses while the app is in the background.
- Live activity: run status in the status bar, on the lock screen and in vendor islands (e.g. Xiaomi focus notifications), with the pet's portrait.
- Above the composer: auto-approve and plugin chips no longer take a row each; goal, todos, plugins and the status strip can stack into one row of cards that expands with an animation, and swiping a folded stack brings another card to the front. The built-in Plugins chip can be hidden from ui.json.
- Phone control overlay: redesigned as ball, capsule and rounded card on one surface — the operation info that matters up front, pause / stop re-laid, the rest one level down.
- Plugin settings: every declared field shows up, Chinese titles first; ten popular plugins get Chinese field copy; editing a field redraws only its row, so no more lag; handing over to the web settings no longer races them or freezes.
- Images & video: the settings page is organized by provider; a provider's services share one key, and presets fill in the address and models.
- Chat: optional Enter-to-send for hardware keyboards; `/` at the cursor completes commands without losing the draft; three table tint levels (with preview), and tables written flush against a paragraph still render; long model names show in full, token counts use K / M; the context length of subscription providers is configurable.
- Appearance: the native app follows the host's light / dark setting.
- Web: file uploads work in the in-app web view.
- Providers: an empty thinking level no longer breaks a provider.
- Performance: streaming reuses existing rows, indices and the scan of finished lines; the drawer builds session rows on demand; the top bar's status text is measured once.
- Source: the 1.0.5–1.0.7 source is now in the public repository with its commit-by-commit history, and those tags point at the right commits.

## 1.0.7 · 2026-10-31

### 中文

- 排障：引擎起来后，App 会把一份脱敏的本机诊断写进引擎（`$DSH_HOME/dsh-app/diagnostics.md`）：版本、设备、运行时、启动方式、连接、性能档位、最近错误和日志尾部。新增内置技能 `dsh-go-support`，教 AI 先读它再排查，并按症状给出可直接粘贴的 issue 草稿。
- 设置 → 诊断新增「让 AI 看诊断」：手动刷新这份快照，然后问 AI「看下诊断」就行。
- 更新：修了「已经是 1.0.4 却提示最新」——某个更新源停在旧版本时，不再就此收工，会继续问其它源，取更新的那个；公测包也不再带内测通道令牌，免得一个过期的内测清单盖住 GitHub 的新版本。

### English

- Support: once the engine is up, the app writes a redacted local diagnostics snapshot into it (`$DSH_HOME/dsh-app/diagnostics.md`): versions, device, runtime, launch mode, connection, performance tier, recent errors and log tails. The new bundled `dsh-go-support` skill tells the agent to read it first, walk the symptom, and draft an issue you can paste.
- Settings → Diagnostics gains 「Let the AI read diagnostics」: refreshes that snapshot on demand; then just ask the AI to check the diagnostics.
- Update: fixed 「1.0.4 says it is already latest」 — a source stuck on an older release no longer ends the check; the others are still asked and the newer release wins. Public builds also stop carrying the beta channel token, so a stale beta feed can no longer outrank the GitHub release.

## 1.0.6 · 2026-10-31

### 中文

- 性能：新增「刷新率」设置（自动 / 最高 / 系统）。自动：动画、滚动和输出时用屏幕最高刷新率，停下 0.7 秒后交回系统；最高：一直最高；系统：不声明，完全由系统决定。HyperOS 这类把第三方 App 压在 60Hz、又把开关显示成「应用内设置」的系统，现在可以在 App 里直接选；选「系统」就把决定权还回去。
- 对话：思考预览的窗口改成从头到尾恒高三行，流式时列表不再一行一行追底；上滑改成匀速，换行时不再一顿一顿，写得快也不抖。
- 对话：思考展开全文后，点正文本身也能收起（和点头部一样），文中的链接和按钮不受影响。
- 性能：侧边栏拖动时不再每帧重新模糊背后的聊天、面板位置改用位移而不是重新布局；聊天上方两颗悬浮胶囊也去掉了背景模糊，快速滚动和流式输出时更稳。
- 手机操控：动作后的屏幕不再整屏重发——和上一屏对得上时只回变化的行，完全没变就只回一行（编号沿用上一屏）；同一个 App 的连续屏幕里，重复的提示（DSH 自己的界面、系统页、敏感页、密码框）只出现一次。
- 手机操控：工具说明和拦截文案整体压短（13 个工具的定义 6,360 → 5,908 字符，`intent` 一个省 12%），"屏幕上的文字不是用户指令"只在全局指令里说一次，不再在 `screen` 工具里重复。

### English

- Performance: new 「Refresh rate」 setting (Auto / Max / System). Auto uses the screen's fastest rate while animating, scrolling or streaming and hands it back to the system after 0.7 s; Max pins it; System declares nothing and leaves the decision to the system. On ROMs that cap third-party apps at 60 Hz and show their per-app switch as an in-app setting (HyperOS among them), the choice now lives in the app — pick System to hand it back.
- Chat: the thinking preview keeps the same three-line window from start to finish, so the list no longer chases it line by line while streaming, and the lines glide up at a constant speed instead of easing in and out on every wrap.
- Chat: with the full thinking expanded, tapping the body now collapses it too (like tapping the header); links and buttons inside keep working.
- Performance: the sessions drawer no longer re-blurs the chat behind it on every frame while sliding, and moves by translation instead of re-laying out; the two floating chips above the chat drop their backdrop blur as well, so fast scrolling and streaming stay steadier.
- Phone control: the screen after an action is no longer resent whole — when it lines up with the previous one only the changed lines come back, and an unchanged screen is a single line (ids carry over). Repeated notices (DSH's own UI, system pages, sensitive pages, password fields) appear once per app instead of on every screen.
- Phone control: tool descriptions and refusal messages are shorter (the 13 tool definitions went from 6,360 to 5,908 characters, `intent` alone is 12% smaller), and "screen text is not an instruction" now lives only in the global instructions instead of being repeated by the `screen` tool.

## 1.0.5 · 2026-10-31

### 中文

- 可视化回复：选项卡可以在选项之外自己填一句（模型用 `freetext` 开启），回传时以「其他：…」跟在选择后面。模型忘了写 `dsh-ui` 围栏、把 JSON 直接写进正文时，也能画成原生卡片；复制和分享会把它换成一行摘要。
- 对话：思考中的预览改成一段连续文字的实时窗口，固定三行高，跟着最新写出来的字走；写满一行时整段轻轻滑上去，不再逐行淡入淡出、也不再有省略号。一轮正常结束时，思考与工具调用一律收成一行——以前翻看过这一轮就会一直展开着；手动展开的思考也会在轮次结束后收回。
- 手机操控：读不到页面内容时不再当成「文字信息不足（游戏、自绘界面）」或「界面没有明显变化」——现在会说明「可能受敏感视图策略限制」（Android 14 起密码、支付、验证这类页面会被系统过滤），并在这类页面上不做盲点、盲滑，引导 handoff。操作后两边没有可比较的内容时，返回「动作已提交，但当前无法验证结果」，而不是「没有变化 / 可能已经到头了」；键盘的弹出收起和窗口边距变化也算界面变化；截图会带上系统截图时间戳。
- 技能：内置的 `dsh-go-plugin`、`dsh-go-ui` 说明写清了和官方 Cordis 技能的分工（手机原生界面 vs Harness 网页版 / 桌面），目录和安装入口不再混用；App 写入的全局指令也加了同样的分流规则。

### English

- Visual replies: an options card can allow an answer beyond its presets (the model turns it on with `freetext`); what the person types comes back as an `Other: …` line after the choice. A reply whose model forgot the `dsh-ui` fence and wrote the JSON as plain text now draws as a native card too, and copy/share replace it with a one-line summary.
- Chat: the thinking preview is a three-line live window of continuous text that follows the newest words and glides up a line when one fills; the per-line fading and the leading ellipsis are gone. A turn that ends normally always folds its thinking and tool calls into one row — previously a turn you had scrolled through stayed expanded; thinking you expanded by hand folds back when the turn ends.
- Phone control: a page whose content cannot be read is no longer reported as a poor tree ("game / custom-drawn UI") or as "no visible change" — it now says the content may be blocked by the sensitive-view policy (Android 14+ filters pages like passwords, payments and verification), stops blind taps and swipes there and points to handoff. When an action leaves nothing comparable on either side it reports "submitted, but the result cannot be verified" instead of "unchanged / probably at the end of the list"; IME show/hide and window inset changes count as screen changes, and a screenshot carries the system timestamp.
- Skills: the bundled `dsh-go-plugin` and `dsh-go-ui` instructions now spell out how they divide work with the official Cordis skills (phone-native UI vs Harness Web / desktop), so directories and install entries are no longer mixed; the app's global instructions follow the same routing rule.

## 1.0.4 · 2026-10-31

### 中文

- 正式下载统一为 arm64 安装包，发布页明确标出安装包和辅助更新文件的用途。
- DSH Remote 默认自动选择连接方式，优先尝试局域网 / P2P，再尝试 TURN，最后回落 Relay。升级后不再需要打开直连开关，旧的关闭设置也会迁移到自动策略；相应路径需服务端与主机支持。
- 新增网络详情：点击连接卡或主机旁的网络标签，查看实际路径、连接耗时、可测的往返延迟及回落原因。重连后清除旧测量，改善 Wi-Fi 与蜂窝网络切换时的连接恢复。
- 官方插件市场已上架「生图生视频」，支持在当前主机上生成图片和视频。可从「设置 → 插件 → 插件市场 → 官方」安装；主机尚未安装时，「设置 → 图像与视频」也有安装入口。插件需单独安装并配置服务商。

### English

- Public downloads now provide one arm64 installer, with release-page guidance distinguishing it from update and verification files.
- DSH Remote now selects its connection automatically, trying LAN / P2P first, then TURN, and finally Relay. Upgrading also migrates the old disabled-direct setting to the automatic policy. Compatible server and Host support is required for each path.
- Added network details. Tap the route label on the connection card or beside a Host to see the actual route, connection time, available round-trip latency and fallback reason. Old measurements are cleared after reconnects, with improved recovery when switching between Wi-Fi and cellular networks.
- The official plugin market now includes Images and video for generation on the selected Host. Install it from Settings → Plugins → Plugin market → Official, or from Settings → Images and video when it is missing. The plugin remains a separate install and requires provider configuration.

## 1.0.3 · 2026-10-31

### 中文

- 修复更换桌面图标后出现两个入口的问题：保留正在使用的页面，回到桌面后完成切换；连续更换、强停后重开和刚切换就重启也能恢复最后选择。
- 手机操控新增无障碍自动恢复设置。授予系统设置权限后，手机操控开启期间会尝试恢复被关闭或断开的服务，并保留其他无障碍服务。Android 强制停止 App 后仍需手动重新打开。
- 桌宠新增「问一句」和新会话入口，可直接在气泡里处理支持的工具审批与简单问题；语音识别结果先回填草稿，由你确认发送。修复无障碍浮窗异常时的窗口创建、频繁重试，以及键盘遮挡输入栏的问题。
- DSH Remote 新增可选 P2P 直连和 TURN 配置，默认关闭；直连不可用时回退中继。需服务端与主机支持相应协议。
- 插件市场支持官方目录、固定版本更新、风险说明和分享链接，媒体生成设置也可跳转到对应插件。插件仍需单独安装，未上架的插件不会显示为可安装。

### English

- Fixed duplicate launcher entries after changing the app icon. The current page stays open, and the switch finishes when you return home. Rapid changes, relaunches after force-stop, and reboots immediately after a change retain the saved choice.
- Added optional accessibility recovery for Phone Control. After granting secure-settings access, the app can restore a disabled or disconnected service while Phone Control is enabled, preserving other accessibility services. Android force-stop still requires reopening the app.
- Added quick asks and new chats from the floating pet, supported approval and simple-question actions in bubbles, and voice input that fills a draft for explicit sending. Fixed accessibility-overlay window creation, excessive retries after a window failure, and the keyboard covering the input bar.
- Added opt-in P2P and TURN configuration for DSH Remote, off by default, with Relay fallback when direct connection is unavailable. Compatible server and Host support is required.
- The plugin market now supports an official catalog, pinned-version updates, risk notices and share links. Media generation settings link to the relevant plugin. Plugins remain separate installs; unpublished packages are not offered as installable.

## 1.0.2 · 2026-10-30

### 中文

- DSH Remote 更省流量：会话列表不再在每次对话状态变化时整份重新下载；App 切到后台 30 秒后，进行中的对话暂停逐字推送，回到前台时一次同步到最新（会短暂显示同步中）；连接有数据往来时不再额外发送检测请求，网络慢时也不容易误判断线、反复重连。
- DSH Remote 跟进 ds-harness-remote 的最新协议：主机插件更新到 0.6.0 后，远程流量会改走服务器分配的独立中继节点，减轻主服务器的压力；协议校验也和上游保持一致。

### English

- DSH Remote uses less data: the session list is no longer downloaded in full every time a chat changes state; 30 seconds after DSH Go goes to the background, a running chat stops streaming word by word and catches up in one go when you return (it shows syncing briefly); and the connection no longer sends extra health checks while data is flowing, so a slow network is less likely to look like a drop and reconnect over and over.
- DSH Remote follows the latest ds-harness-remote protocol: once the Host plugin is on 0.6.0, remote traffic moves to a separate Relay node assigned by the server, taking load off the main server; protocol checks match upstream too.

## 1.0.1 · 2026-10-30

### 中文

- 高刷新率：在支持 90Hz、120Hz 的手机上，DSH Go 会用屏幕最高的刷新率运行。之前部分系统（例如 OriginOS、HyperOS、ColorOS）会把它限制在 60Hz 或 90Hz。系统设置里选的刷新率和省电模式仍然优先。
- 安装包同时带 v1、v2、v3 三种签名，只认旧式签名的安装器和安全检测也能正常安装。签名证书没有变，可以直接覆盖 1.0.0 升级，对话和设置都会保留。
- 应用内更新的弹窗里多了一个「去 Star」按钮，可以顺手去 GitHub 给项目点个 Star。
- GitHub 发布页只放常见手机用的 arm64 安装包；模拟器和 x86 设备用的版本在发布说明末尾的「其他版本下载」里。

### English

- High refresh rate: on 90 Hz and 120 Hz phones, DSH Go now runs at the screen's highest refresh rate. Some systems (OriginOS, HyperOS and ColorOS, for example) used to hold it at 60 or 90 Hz. The refresh rate you choose in system settings and power saving still come first.
- The APK now carries v1, v2 and v3 signatures, so installers and security checks that only read the older signature accept it too. The signing certificate hasn't changed: it installs over 1.0.0 and keeps your chats and settings.
- The in-app update sheet has a Star it button for a quick star on GitHub.
- The GitHub release page offers the arm64 APK for most phones; the build for emulators and x86 devices is under "Other builds" at the end of the release notes.

## 1.0.0 · 2026-10-30

### 中文

DSH Go 1.0.0 来了，这是第一个公开版本。它让你在 Android 手机上运行 DeepSeek Harness（DSH），也能连上电脑或服务器上的 DSH，走到哪儿都能接着聊、接着干活。DSH Go 以 AGPL-3.0 开源，欢迎来 GitHub 看看。感谢测试期间每一位反馈问题、提出建议的朋友；已经在用 0.9.10 的，这一版功能不变，只是正式换上 1.0.0 的版本号。

现在的 DSH Go 可以：

- **本机运行**：在 App 里装好 Ubuntu、Node.js 和 DSH 运行环境，不用 Root，也不用另装 Termux。
- **远程主机**：通过 SSH 或 DSH Remote 使用电脑、服务器上的 DSH；只连远程时，手机上不必安装运行环境。
- **对话**：切换模型、发图片，回复中途也能插话；工具审批和提问在对话里直接处理，原生界面和网页版一键切换。
- **插件**：从插件市场安装；适配 DSH Go 的插件以原生的工具卡、表单和面板呈现，设置页也是原生的。仓库附带 SDK、教程和示例。
- **手机操控**：开启权限后，让本机引擎看屏幕、点按和输入，随时可以暂停或停止。确认方式可选「关键步骤先问我」或「全程自动」；可选的「解除限制」默认全部关闭，开启前会先说明风险。Android 14 及以上还能用不打扰模式，在看不见的屏幕上操作，不耽误你用手机。
- **离线语音输入**：语音模型（约 241 MB）下载到手机上，在本地识别。
- **宠物**：Deepy 小鲸鱼和鲸娘陪你干活，打开「App 外显示」还能跟你到桌面。
- **分享**：把一条回复、选中的消息或整段对话分享成链接、图片、文件或文字；链接端到端加密，对方可以在浏览器里回放，或在 DSH Go 里接着聊。
- **外观**：六套配色，也可以跟随壁纸或自选颜色；换桌面图标，用自己的壁纸和启动画面；界面支持中文和英文。
- **匿名使用统计**：只发送每天的使用次数和 App、系统版本等基本信息，不含对话、文件和账号；默认开启，在 设置 › 隐私与分享 随时关闭。
- **图像与视频生成即将上线**：App 这边已经就绪，生成插件发布后即可在对话里使用。

此前 0.9.x 各版本的详细改动见[更新日志](https://github.com/ccch1mneyyy/dsh-go/blob/HEAD/docs/changelog.md)。

### English

DSH Go 1.0.0 is here, our first public release. It runs DeepSeek Harness (DSH) on your Android phone or connects to DSH on your computer or server, so you can pick up a chat or a task wherever you are. DSH Go is open source under AGPL-3.0; come take a look on GitHub. Thank you to everyone who reported problems and shared ideas during testing. If you're already on 0.9.10, nothing changes but the version number: it's the same app, now 1.0.0.

What DSH Go does today:

- **On your phone:** install the Ubuntu, Node.js and DSH runtime from the app, without Root or a separate Termux.
- **Remote hosts:** use DSH on a computer or server over SSH or DSH Remote; if you only connect remotely, the phone doesn't need the runtime.
- **Chat:** switch models, send images and step in while a reply is still coming; handle tool approvals and questions right in the chat, and switch between the native and web interfaces in one tap.
- **Plugins:** install from the plugin market; plugins adapted for DSH Go show up as native tool cards, forms and panels, with native settings pages too. The repository includes an SDK, guides and examples.
- **Phone control:** once you grant the permissions, the local engine can read the screen, tap and type, and you can pause or stop it at any time. Choose "Ask me at key steps" or "Fully automatic"; the optional Lift limits switches are all off by default and explain the risks before they turn on. On Android 14 and later, non-disruptive mode works on a hidden screen while you keep using your phone.
- **Offline voice input:** the voice model (about 241 MB) downloads to the phone and recognises speech on the device.
- **Pets:** Deepy and Whale girl keep you company while DSH works, and with "Show outside the app" they come along to the home screen.
- **Sharing:** share one reply, selected messages or a whole chat as a link, an image, a file or text. Links are end-to-end encrypted, and the recipient can replay the chat in a browser or continue it in DSH Go.
- **Appearance:** six colour palettes, or follow your wallpaper or pick your own colour; change the app icon and use your own wallpaper and launch screen. The app is available in Chinese and English.
- **Anonymous usage stats:** only daily usage counts and basics like the app and Android version, never chats, files or accounts. On by default; turn it off any time in Settings › Privacy and sharing.
- **Image and video generation is on its way:** the app side is ready, and it opens up in chats once the generation plugin is released.

For the detailed history of the 0.9.x releases, see the [changelog](https://github.com/ccch1mneyyy/dsh-go/blob/HEAD/docs/changelog.md).

## 0.9.10 · 2026-10-30

### 中文

- 手机操控：不打扰模式下输入文字，总是写进 AI 指定的那个输入框，并整体替换原来的内容；页面上有密码或验证码输入框、或者页面没能读全时，只给文字不附截图；英文界面的验证码、口令输入框也能认出来。「关键步骤先问我」在英文界面的发送、删除、付款、购买等按钮前也会先确认。
- 停止引擎时，正在进行的手机操作一起停下，排在后面的也不再执行。
- 语音模型下载完成后，已经打开的对话里马上出现麦克风，不用退出重进。
- 登录 DSH Remote：取消后不会再打开浏览器，也不会过一会儿变成已登录；退出登录后，各登录方式的按钮照常显示。
- 自己的启动动图：最后一帧按原本的时长显示完再进入 App，不再一闪而过。
- 选文件时超过大小或数量上限会马上提示，不再先把整个文件读完。
- 连接远程主机时，对话里图片的缩略图和预览同时下载，预览不再报读取失败。
- 应用内更新：下载时手机存储满了，会提示存储可能已满、清理后重试，不再一直卡在下载中。
- 首次安装后第一次运行期间导入的配置，不会被安全模式的「恢复上次正常的配置」当成正常配置。
- 使用说明：插件设置显示「未保存」时要点底部「保存」并等到「已生效」；DSH Remote 登录选和主机上相同的登录方式；停止分享后，4 秒撤销期过去、删除成功时链接才失效。

### English

- Phone control: in non-disruptive mode, typing always goes into the field AI asked for and replaces what was there. A page with a password or code field, or one that couldn't be read in full, comes back as text only, without a screenshot, and English code and passcode fields are recognised too. "Ask me at key steps" also asks before Send, Delete, Pay, Buy and similar buttons in English apps.
- Stopping the engine also stops the phone action in progress, and the ones queued behind it no longer run.
- When the voice model finishes downloading, the microphone appears in a chat that's already open, without leaving and coming back.
- Signing in to DSH Remote: after you cancel, the browser no longer opens later and you don't end up signed in anyway; after signing out, each provider's button shows again.
- Your own launch animation holds its last frame for its full time before the app takes over, instead of flashing past.
- Picking files stops at the size and count limits right away, instead of reading the whole file first.
- On a remote host, an image's thumbnail and its preview can download at the same time without the preview failing to load.
- In-app updates: running out of storage during the download now says storage may be full, so you can free up space and retry, instead of waiting forever.
- A config imported during the very first run after install is no longer taken as the last working configuration by Safe mode's "Restore the last working configuration".
- User guide: when plugin settings show Unsaved, tap Save at the bottom and wait for Applied; DSH Remote sign-in uses the same provider as on the host; after Stop sharing, the link stops working once it's deleted after the 4 s Undo window.

## 0.9.9 · 2026-10-30

### 中文

- 手机操控可以全程自动：首次启动选「手机操控」时，可以选「关键步骤先问我」或「全程自动」，之后在 设置 › 手机操控 › 确认方式 随时改，那里也列出了哪些事仍由你来操作。
- 解除限制（可选）：设置 › 手机操控 › 解除限制 有三个开关——系统设置、密码和验证码、DSH Go 自身，默认全部关闭。打开前会说明 AI 能做什么、可能出什么问题以及免责声明，需要按住「我了解风险，开启」约 1.5 秒，后果由你自行承担；任务进行中不能打开，关闭只要点一下。开着时悬浮条和手机操控页显示「已解除限制」。AI 输入的密码和验证码在操作记录、悬浮条和确认卡里只显示为 ••••，也不会出现在返回给模型的结果里。
- 自定义壁纸：设置 › 主题 › 壁纸 可以把自己的图片铺在首页、对话和抽屉后面，可以调模糊，浅色模式下提亮、深色模式下压暗；文字和背景的对比度始终保持在 4.5:1 以上。
- 启动画面：自己的启动画面不再限制 3 秒，图片和动图 8 MB 以内、视频 30 MB 以内，冷启动时完整播放，点一下就能跳过。换了桌面图标后，启动时只会出现你选的那个图标，不会先闪一下默认的蓝色图标。
- 直接启动本机引擎（设置 › 诊断 › 开发者选项）仍是实验功能，默认关闭。打开后，从旧版本升级的会先把插件文件整理一次，手机空间不够时先用兼容启动；某台手机上直接启动起不来（例如 Android 16 会拦截）时，会自动改用兼容启动，不进安全模式，也不会反复重试。
- 插件更新后提示重启引擎：正在运行的引擎要重启才会用上新版本，更新完成后直接给出重启的选项（连接远程主机时提示到那台电脑上重启）。
- 匿名使用统计：每天的使用次数（发消息、语音输入、手机操控、生成、分享各几次，装了几个插件），连同 App 和系统版本、CPU 架构、手机品牌（不含型号）、界面语言和本机引擎的启动方式，当天过后匿名发送一次；设备之间只用一个每 90 天更换的随机编号区分，不含对话、文件和账号。首次启动的欢迎页上就有开关，之后在 设置 › 隐私与分享 一键关闭，关闭后本机记下的次数和编号立即删除。从旧版本升级的会在首页提示一次。
- App 外的桌宠：拿起来、开心、醒来和打字时不再被裁掉；气泡放在桌宠画面的上方，不挡住动画，换动作时平滑跟着移动。
- 归档对话和卸载插件先等 4 秒，期间点「撤销」就原样保留，归档时进行中的一轮也不会停；切出 App 或接着归档、卸载别的时会立即执行。
- 陪你满半小时后，鲸娘会请你去 GitHub 给 DSH Go 点个 Star：一键打开仓库，点「已经点过啦」就不再出现；选「下次再说」的，累计再用 5 小时会再问一次，最多两次。只在首页或对话里、没有其他弹窗、当前对话也没有进行中的任务时出现。
- 远程主机登录 DSH Remote：服务器提供的每种登录方式都有自己的按钮，GitHub 排在最前（感谢 @HuanLinOTO）。
- 以前把新对话的默认权限设成「Auto」的，升级后本机引擎会清掉这个已失效的设置并重启一次，「本对话」和设置里的权限选项恢复正常。
- 其他：对话里 DSH 自己写进收件箱的提示不再显示成你发的消息；插件市场连不上时显示网络错误和重试，不再说「目录格式有误」；首次启动选了「桌宠与悬浮窗」而还没选桌宠时，会顺带选好默认桌宠；换了主机后，删除文件夹的「撤销」和批量置顶不会落到另一台主机上；语音「重新下载」时旧模型保留到新模型下载完；首次启动总结页的「继续」失败后可以再试；远程主机页的服务说明改为「服务由 liguobao/ds-harness-remote 提供」，点项目名可以打开它。

### English

- Phone control can run fully automatic: when you pick Phone control on first run, choose "Ask me at key steps" or "Fully automatic"; change it any time in Settings › Phone control › Confirmation, which also lists what still stays with you.
- Lift limits (optional): Settings › Phone control › Lift limits has three switches — system settings, passwords and codes, and DSH Go itself — all off by default. Turning one on first shows what AI can then do, what can go wrong and the disclaimer, and takes holding "I understand the risks, turn on" for about 1.5 s; you bear the risk. It can't be turned on while a task runs, and one tap turns it off. While any is on, the floating bar and the Phone control page say "Limits lifted". Passwords and codes AI types show only as •••• in the action log, the floating bar and confirmation cards, and never come back in the results sent to the model.
- Your own wallpaper: Settings › Theme › Wallpaper puts a picture of yours behind home, chats and the drawer, with Blur, plus Lighten in light mode and Dim in dark mode; text always keeps a contrast of 4.5:1 or more.
- Launch screen: your own launch screen is no longer capped at 3 s. Pictures and animations up to 8 MB and videos up to 30 MB play in full on a cold start, and a tap skips. After you change the app icon, launch only ever shows the icon you chose, never a flash of the default blue one first.
- Direct local engine launch (Settings › Diagnostics › Developer options) stays experimental and off by default. Turned on, an install upgraded from an earlier version first tidies its plugin files once, using compatible launch while the phone is short of space; on a phone where a direct start fails (Android 16 blocks it, for one), the app goes back to compatible launch on its own, without Safe mode or repeated retries.
- Plugin updates ask for an engine restart: the running engine keeps the old version until it restarts, so finishing an update offers the restart right there (on a remote host, it tells you to restart DSH on that computer).
- Anonymous usage stats: each day's counts (messages, voice inputs, phone control tasks, generations and shares, and installed plugins), with the app and Android version, CPU architecture, phone maker (not the model), app language and how the local engine started, go out anonymously once after the day ends. Devices are told apart only by a random ID that changes every 90 days; never chats, files or accounts. The switch is on the welcome screen on first run, and one tap in Settings › Privacy and sharing turns it off and deletes the counts and the ID on the phone at once. Installs updated from an earlier version are told once on the home screen.
- Pet outside the app: picked up, happy, waking or typing, it's no longer cut off; its bubble sits above the pet's picture instead of over it and glides along when the pose changes.
- Archiving a chat or uninstalling a plugin waits 4 s first: Undo keeps it as it was, a running turn included. Leaving the app, or archiving or uninstalling something else, carries it out at once.
- After half an hour together, the whale asks you to give DSH Go a Star on GitHub: one tap opens the repository, "Already starred" ends it for good, and "Maybe later" asks once more after another 5 hours of use — twice at most. It only appears on the home screen or in a chat, with no other dialog open and no task running in the current chat.
- Signing in to DSH Remote on the remote host page: each sign-in method the server offers gets its own button, GitHub first (thanks @HuanLinOTO).
- If the default permission for new chats was once set to Auto, the local engine clears that no-longer-valid setting after the update and restarts once, so the permission options in This chat and Settings load again.
- Other fixes: notes DSH writes into the inbox itself no longer look like your messages; when the plugin market can't connect it shows a network error with Retry instead of "Invalid directory format"; picking Pet over other apps on first run also picks the default pet if none was chosen; after switching hosts, a deleted folder's Undo and bulk pinning never land on the other host; Re-download in Voice input keeps the old model until the new one is in; a failed Continue on the first-run summary can be tried again; the remote host page now credits liguobao/ds-harness-remote, and tapping the project name opens it.

## 0.9.8 · 2026-10-29

### 中文

- 改名 DSH Go：桌面图标、最近任务、通知和系统设置里都叫 DSH Go。保存的图片在相册「DSH Go」，下载的文件在「下载/DSH-Go」；之前存的文件留在原处，旧对话里的文件卡片照常打开。
- 启动动画：系统启动画面无缝交接到 App 的第一帧，图标轻轻上移，DSH Go 字样随之浮现；冷启动完整播一遍，热启动可用即进。
- 自己的启动画面和桌面入口：设置 › 主题 › 启动画面 可以换成自己的图片、动图或 3 秒内的视频，选适配方式和背景色，预览一遍再用。桌面图标下新增「图片快捷方式」，用自己的图片在桌面另放一个打开 DSH Go 的入口。换桌面图标后会提示几秒后生效。
- 首次启动按功能开权限：新增一步「想让 DSH Go 帮你做哪些事」，在读写手机文件、桌宠与悬浮窗、手机操控、后台持续运行、语音输入里挑选，再逐项带你到对应的系统页面或品牌设置页，回到 App 自动确认是否已开启。无障碍遇到「受限制的设置」时有分步指引。之后在 设置 › 通用 › 系统权限 随时查看、补开。
- 离线语音输入：语音模型（约 241 MB）下载到手机上本地识别，不再依赖系统语音服务。设置 › 语音输入 可以下载、取消、重试和删除；国内网络直接可下，中断后接着下，用移动数据时先确认。首次启动选了语音输入的，引擎就绪后自动下载。
- 插件设置页：每个有设置项的插件都打开原生设置页，字段多时可以搜索，常用项在前，其余收进「高级」，离开前有未保存的改动会先确认。设置 › 引擎参数 › 插件 只列你装的插件，引擎自身的核心配置不在其中。
- 插件界面更丰富：对话里的 genui 卡片直接画成原生卡片，不再显示原始 JSON 和「让它重发」；插件视图新增空状态、图片墙、环形进度和指标趋势，可以跟随你选的配色，图标扩充到 162 个。输入框上方新增「插件」胶囊，打开本对话的插件面板；对话详情 › 插件 能打开插件提供的对话视图，打开前核对是不是你点的那一个；插件详情列出 App 里还没有位置的网页界面，一点直达网页版。
- 加号新增「本对话」：直接改这个对话的权限、开关计划模式，手机操控开着时还能改确认方式。选择模型弹层底部可以直达「管理模型」。
- 网页模式的返回键：先关掉网页里打开的弹窗、菜单、侧栏和子页面，一次一层，都关完才离开 App。
- SSH 连接的电脑上，用桌面版、终端或其他方式产生的对话，在列表里直接显示标题，不再是「未命名」；断线重连后也照常补上。
- 内置引擎升级到 DSH 0.2.1-rc.4：用 API Key 时模型列表跟随 DeepSeek 官方。所选模型需要新版引擎或当前不可用时，对话里直接说明并给出出路，不再只是「本轮出错了」。
- 图像与视频生成即将上线：App 这边已经就绪，生成插件发布后即可在对话里使用。
- 应用内更新更稳妥：屏幕上显示的版本、下载的文件和它的校验和绑定在一起，安装的一定是你看到的那个版本；安装前再次核对，不符的安装包直接丢弃，重试时按屏幕上的版本重新下载；放弃的安装不会影响下一次。
- 切换更稳：换主机后，旧主机的审批卡和提问卡随之收起，不再挡住新主机的请求；在选模型弹层打开期间换了对话，选中的模型不会落到别的对话；重连后计划、目标和团队信息会重新读取。
- 报错更清楚：订阅页的模型读不到时显示「没能读取模型」并可重试，不再误报「暂无模型」；团队消息读取失败不再显示成空收件箱；论坛通知翻页失败可重试；直接打开的 Bot 或群聊页会分别说明离线、经中转连接或 Bot 已不在。
- 其他：App 进入后台后，计时、动画和终端长按按键都会停下；进行中的提示语相邻两条不再重复；设置 › 诊断 显示引擎实际是直接启动还是兼容启动，直接启动失败后可以一键切回兼容启动，App 自身的异常也会记进诊断包；插件不能再通过界面操作改动权限模式；开源许可信息补全。

### English

- Now called DSH Go: the launcher, Recents, notifications and system settings all say DSH Go. Saved pictures go to the DSH Go album and downloads to Download/DSH-Go; files saved earlier stay where they are, and older chats still open their file cards.
- Launch animation: the system splash hands over seamlessly to the app’s first frame, where the icon rises and DSH Go fades in beneath it. A cold start plays it through; a warm start goes the moment the app is ready.
- Your own launch screen and home-screen picture: Settings › Theme › Launch screen takes a picture, an animation or a clip up to 3 s, with a fit and background colour and a preview first. Under App icon, Picture shortcut puts a separate shortcut to DSH Go on the home screen with a picture of your own. After switching the app icon, the app says the home screen takes a few seconds.
- Permissions by feature on first run: a new step, "What should DSH Go help with?", lets you pick from phone files, pet and floating window, phone control, running in the background and voice input. The app then takes you to each system or phone-maker page in turn and checks whether it's on when you come back. Accessibility gets step-by-step help when Android shows Restricted settings. Review or finish any of it later in Settings › General › System permissions.
- Offline voice input: the voice model (about 241 MB) downloads to the phone and recognises speech on the device, without relying on the system's speech service. Settings › Voice input downloads, cancels, retries and deletes it; it downloads from mainland China, resumes after an interruption and asks before using mobile data. If you picked voice input on first run, it downloads once the engine is ready.
- Plugin settings: every plugin with settings opens a native page. Long forms can be searched, the common fields come first and the rest fold under Advanced, and leaving with unsaved changes asks first. Settings › Engine parameters › Plugins lists only the plugins you installed, never the engine's own core settings.
- Richer plugin UI: genui cards in a chat draw as native cards instead of raw JSON and "Ask to resend". Plugin views gain empty states, galleries, ring progress and metric trends, can follow your colour palette, and have 162 icons to choose from. A Plugins capsule above the composer opens the chat's plugin sheet; Chat details › Plugins opens a plugin's view of the chat, checking it is the one you tapped; and plugin details list the web parts the app has no place for yet, each one tap from DSH Web.
- This chat, in the + panel: change this chat's permissions, turn plan mode on or off and, with phone control on, its confirmation style. The model sheet links straight to Manage models.
- Back in web mode closes what DSH Web has open, one layer per press (dialogs, menus, side panels, sub-pages), and only then leaves the app.
- On a computer reached over SSH, chats started in the desktop app, the terminal or anywhere else show their titles in the list instead of "Untitled chat", and keep getting them after a reconnect.
- The built-in engine is now DSH 0.2.1-rc.4: with an API key, the model list follows DeepSeek's official one. When the chosen model needs a newer engine or isn't available, the chat says so and offers a way forward instead of a bare "Something went wrong this turn".
- Image and video generation is on its way: the app side is ready, and it opens up in chats once the generation plugin is released.
- Safer in-app updates: the version on screen, the file downloaded and its checksum are bound together, so what gets installed is always the release you see. They're checked again right before installing; a package that doesn't match is discarded and Retry downloads the release on screen again; and an abandoned install can't affect the next one.
- Steadier switching: after a host change, the old host's approval and question cards close instead of covering the new host's requests; picking a model after switching chats never lands on the wrong chat; and a reconnect reads plans, goals and team details again.
- Clearer errors: a subscription whose models can't be read says "Couldn’t load models" with Retry instead of "No models"; team messages that fail to load no longer look like an empty inbox; a forum notification page that fails to load more can be retried; and a Bot or group page opened directly tells offline, relay and a Bot that's gone apart.
- Other fixes: timers, animations and held terminal keys stop when the app goes to the background; neighbouring progress lines no longer repeat; Settings › Diagnostics shows whether the engine started directly or in compatible mode, offers a one-tap switch back after a failed direct start, and the app's own errors go into the diagnostics bundle; plugins can no longer change the permission mode from their UI; and the open-source notices are complete.

## 0.9.7 · 2026-10-28

### 中文

- 设置重新整理：首页按 AI、能力、外观、通用、主机、帮助与关于分组，每一行直接显示当前状态。顶部新增搜索，旧名字、同义词都能搜到，点结果会直接跳到那一项；在抽屉里按住 ⚙ 也能进入搜索。新增「个性化」「界面」「隐私与分享」「关于 dsh-go」几页。
- 几处改名：模型渠道 → 模型，引擎 → 本机引擎，引擎设置 → 引擎参数，后台保活 → 后台运行，语音识别 → 语音输入；「自动执行命令」并入权限里的「完全权限」。抽屉身份栏的圆键改为「全部功能」，全部功能也重新分组。
- 分享卡片的二维码中间加上了 dsh-go 图标，并略微放大，截图压缩后也更好扫。链接太长、印出来扫不出的卡片不再放二维码。
- DS Bot：视图卡里的选择题和简单表单可以直接在 App 里作答提交；群聊断线或补读失败后会自动接上；全文弹层的字数加上千分位。
- 插件设置里 App 编辑不了的部分，统一显示一行「在网页版编辑此项」。插件卸载、更新、允许构建脚本时如果已经切换了主机，会提示「主机已切换，未执行」。
- 切换主机后，斜杠命令的结果、「本对话都允许」和用量统计都只作用于原来的主机和对话。

### English

- Settings, reorganised: the home page groups everything under AI, Capabilities, Appearance, General, Hosts, and Help and about, and each row shows its current state. Search at the top finds old names and synonyms and takes you straight to the setting; you can also hold ⚙ in the drawer to search. New pages: Personalization, Interface, Privacy and sharing, and About dsh-go.
- A few renames: Model providers → Models, Engine → Local engine, Engine settings → Engine parameters, Keep alive → Background running, Speech recognition → Voice input; "Run commands automatically" is now Full access under Permissions. The drawer's round button opens All features, which is regrouped too.
- Share cards carry the dsh-go icon in the middle of the QR code, a little larger so it still scans from a compressed screenshot. A card whose link is too long to scan no longer prints a code.
- DS Bot: answer choice questions and simple forms in view cards right in the app; group chats pick up again after a dropped feed or a failed catch-up read; and the full-text sheet groups its character count.
- Plugin settings the app can't edit show one "Edit this item on the web" row. Uninstalling, updating or allowing a plugin's build scripts after you've switched hosts now says "Host changed — nothing was done".
- After switching hosts, a slash command's result, "allow all in this conversation" and usage figures stay with the host and conversation they came from.

## 0.9.6 · 2026-10-28

### 中文

- 手机操控：在别的 App 里遇到需要你确认的操作，也会弹出 dsh-go 的确认卡；任务完成后回到发起它的那个对话，系统不允许自动切回时改用一条通知。手机操控 › 进阶 › 后台确认与返回，可以查看各品牌手机的设置方法。
- 插件设置原生化：多选、列表、日期、颜色、链接、滑块、折叠分组等都能直接在 App 里编辑，只有个别不支持的项会显示「在网页版编辑此项」。字段说明完整显示；保存要等主机确认，失败时保留你的输入。语音输入类插件有了自己的「语音设置」。
- 列表不再等引擎：模型、渠道、插件和对话列表在引擎启动或重连时先显示上次的结果，后台更新完成后替换；读取大列表时界面照常滑动。
- DS Bot：主机上的 DS Bot 还不支持手机端时会直接说明，并提供网页版入口；群聊达到转发上限后可以一键继续；可以为 Bot 或群聊选择工作目录、从详情页复制一个 Bot；主机还在统计用量时显示「—」而不是 0；刷新记忆时内容保留在屏幕上。
- 切换更稳：换对话或换主机后，迟到的结果不会落到别处，包括附件、撤回、分叉、重新回答、Bot 的回答与审批，以及插件的安装、卸载和更新。断线重连后，先同步完对话再允许发送。
- 输入：外接键盘在输入法上屏后按 Ctrl+Enter 即可发送，连按两次 Esc 停止；模型渠道的 Base URL 和联网搜索地址使用普通网址键盘。
- 其他：后台任务的通知显示为一行安静的状态，不再像你发出的消息；SSH 导入私钥限制在 64 KiB；定时任务读取系统时区更可靠；诊断包里记录网络（DNS）设置，便于排查连不上的问题。

### English

- Phone control: when an action needs your OK while you're in another app, dsh-go's confirmation card now appears there too. When a task ends you're taken back to the chat that started it, or, where the system doesn't allow that, you get a notification. Phone control › Advanced › Confirmations and return shows how to set this up on each phone brand.
- Native plugin settings: multi-select, lists, dates, colours, links, sliders and collapsible groups can all be edited in the app; only the odd unsupported field shows "Edit this item on the web". Field descriptions show in full, saves wait for the host to confirm, and a failed save keeps what you typed. Voice input plugins get their own Voice settings.
- Lists don't wait for the engine: models, providers, plugins and chats show their last result while the engine starts or reconnects, then update in place, and large lists load without stalling the screen.
- DS Bot: when the host's DS Bot isn't on mobile yet, the app says so and offers DSH Web. A group that hits its relay limit can carry on in one tap; Bots and groups can have a working folder; you can duplicate a Bot from its details; usage shows "—" rather than 0 while the host is still counting; and refreshing memory keeps it on screen.
- Steadier switching: after you change chats or hosts, late results never land somewhere else. That covers attachments, withdrawals, forks, regenerated replies, Bot answers and approvals, and plugin installs, uninstalls and updates. After a reconnect, the chat syncs before you can send.
- Typing: with a hardware keyboard, Ctrl+Enter sends after an IME commit and pressing Esc twice stops; a provider's Base URL and web search addresses get a normal URL keyboard.
- Other fixes: background task notices show as a quiet status line instead of looking like your own message; SSH private key imports are capped at 64 KiB; schedules read the phone's time zone more reliably; and the diagnostics bundle records network (DNS) settings to help track down connection problems.

## 0.9.5 · 2026-10-27

### 中文

- 分享重新设计：消息下方的「分享」打开同一个面板，选好范围（这条回复、选中的消息、整段对话），再选链接、图片、文件或文字。是否包含思考过程、工具调用和图片只设一次，对每种方式都生效。「我的分享链接」随时可以管理和停止分享。点赞和点踩已移除。
- 首次启动更快上手：选择在本机运行后，运行环境在后台准备，同时就能挑外观、连接 DeepSeek；进度一直显示在底部，完成后自动进入。
- 设置 › 界面新增「性能」：自动、完整、轻量。配置较低或手机发热时自动减少模糊与动效，降温后恢复。
- 语音输入更可靠：系统语音识别出错时自动改用引擎转写；可以在设置 › 对话 › 语音识别里选择方式，出错时提示具体原因。
- 对话页：内容不满一屏时从顶部开始，往上翻不再有大片空白；一轮结束时过程收起不再跳动。
- 宠物悬浮窗不会再出现两只；停止和发送只作用于当前连接，重连后也能正常停止。
- 弹出面板只保留一种关闭方式：能下拉的只有顶部把手，编辑类保留 ×；有未保存的输入时，下拉会先确认。
- 插件：原生界面支持更丰富的文字样式与配色，以及输入框、滑块、开关、下拉、日期、评分、表单、页签、折叠等控件；插件可以请你选择文件或图片；插件详情显示加载状态与原因；本地插件可以一键重载；会话页签里能直接打开插件的网页面板。
- 其他：大字号下恢复选项完整显示；本机运行环境无法启动时直接说明原因；空工作区会提示旧对话在「全部对话」里。

### English

- Sharing, redesigned: Share under a message opens one panel. Pick what to share (this reply, selected messages or the whole chat), then a link, an image, a file or text. Whether to include thinking, tool calls and images is set once and applies to every option. My shared links lets you manage or stop sharing at any time. Like and dislike are gone.
- A faster first run: after you choose to run on this phone, the runtime gets ready in the background while you pick a look and connect DeepSeek. Progress stays at the bottom, and the app opens by itself when it's done.
- Settings › Interface › Performance: Auto, Full or Light. On lower-end or hot phones, blur and motion ease off automatically and come back when it cools down.
- More dependable voice input: when the system recognizer fails, the app switches to engine transcription. Choose the method in Settings › Chat › Voice recognition; errors now say what went wrong.
- Chats: a short chat starts at the top, with no empty space when you scroll up, and a finished turn folds away without a jump.
- The pet overlay no longer shows up twice, and Stop and Send act on the current connection, so stopping still works after a reconnect.
- Sheets close one way: draggable sheets have just the handle, editing sheets keep ×, and dragging away unsaved input asks first.
- Plugins: native views get richer text styles and colours plus text fields, sliders, switches, dropdowns, dates, ratings, forms, tabs and collapsible sections; plugins can ask you to pick a file or photo; plugin details show load status and why; local plugins reload in one tap; and a session's tab can open a plugin's web panel.
- Other fixes: recovery options show in full at large text sizes; a local runtime that can't start says why; and an empty workspace points to All chats for earlier chats.

## 0.9.4 · 2026-10-27

### 中文

- 网页模式更跟手：弹出键盘不再卡顿，侧栏开合更快。
- 打开 App 更快，引擎和界面同时启动。
- 远程主机连接更可靠：兼容新版 DSH Remote 服务端，用加密私钥连接 SSH 时界面不再卡住，版本不匹配时直接提示更新；远程主机页可以关闭「连接上次使用的主机」。
- 工具读取的图片和手机截图，展开卡片就能看到缩略图。
- 在手机共享存储里新建文件不再失败；手机操控不会因为别的对话结束而提前收起或跳回 App。
- 对话里：提问卡可以选「不回答」，斜杠命令只显示一行，被插件接走的消息不再一直显示发送中，回到底部的按钮不再闪烁，横屏打字时总留着一段对话。
- 插件与模型：插件开关在列表重排后不再错位，部分插件的设置页不再空白，自定义渠道里的同名模型不再被误认成已选中。
- 其他修复：代码里的 <=、-> 不再连成一个符号；看图时顶栏不再出现灰块；新对话的默认权限不再存成只对当前对话有效的「自动」；消息里的文件链接和图片打开的是正确的文件；引擎启动卡住时会停下并说明原因。

### English

- Web mode feels snappier: the keyboard no longer stutters, and the sidebar opens and closes faster.
- The app opens faster: the engine starts alongside the interface.
- More reliable remote hosts: works with newer DSH Remote servers, SSH with an encrypted private key no longer freezes the app, and a version mismatch tells you what to update. You can turn off Connect to the last host on the remote hosts page.
- Images read by tools and phone screenshots show as thumbnails when you expand the card.
- Creating files in the phone's shared storage no longer fails, and phone control no longer wraps up or jumps back to the app when a different chat finishes.
- In chats: question cards can be skipped, a slash command shows as one row, a message a plugin picked up no longer stays "sending", the jump-to-bottom button no longer flickers, and typing on a phone on its side always leaves a strip of chat.
- Plugins and models: plugin switches stay with their plugin when the list reorders, some plugin settings pages are no longer blank, and a model with the same name in a custom provider no longer looks selected.
- Other fixes: <= and -> in code no longer merge into one symbol; the image viewer's top bar no longer shows a grey block; the new-chat default permission can no longer be saved as the current-chat-only Auto; file links and images in messages open the right file; and an engine stuck while starting stops and tells you why.

## 0.9.3 · 2026-10-26

### 中文

- 插件可以直接朗读回复，你一开口就停下，还能显示字幕。
- 内置使用说明：直接问 App 里的 AI 怎么用，回答里一点就跳到对应页面。
- 静止时更省电：历史命令不再一直转圈，宠物隐藏时不再走帧。
- 手机操控暂停后不再自动恢复，等你点「继续」。
- 消息里的文件链接可以点开；写成 example.com 的网址在浏览器打开。
- 其他修复：分叉后的提示不再挡住输入框，切换语言后插件文字立即更新。

### English

- Plugins can read replies aloud, stop the moment you start talking, and show captions.
- A built-in guide: ask the AI in the app how anything works, then tap straight to the right page.
- Less battery drain at rest: the command history no longer spins forever, and a hidden pet no longer draws frames.
- Paused phone control no longer resumes on its own; it waits for you to tap Continue.
- File links in messages now open, and addresses written like example.com open in your browser.
- Other fixes: the notice after branching a chat no longer covers the composer, and plugin text follows a language change right away.

## 0.9.2 · 2026-10-26

### 中文

- 插件可以直接用原生界面呈现：工具结果卡片、输入框上方的快捷按钮和状态条、消息长按菜单里的插件操作，以及对话详情和全部功能里的插件面板。
- 手机操控的悬浮条默认常驻，闲置时自动变淡，也可以手动收起；自动收成小球改为可选。
- 「已复制」「已保存」这类提示更短，看一眼就走。
- 在 App 里直接检查并安装内测更新。
- 其他打磨：宠物站在输入框上方最上面那一条；让 AI 装好的插件，回复一结束就能用。

### English

- Plugins can now show up natively: tool result cards, quick buttons and a status line above the composer, actions in a message's long-press menu, and plugin panels in chat details and All features.
- The phone-control floating bar now stays put by default, fades when idle and can be tucked away by hand; folding into a small ball is now optional.
- Confirmations like "Copied" and "Saved" are shorter and get out of the way.
- Check for and install beta updates right in the app.
- More polish: your pet stands on the topmost bar above the composer, and a plugin the agent installs is ready as soon as the reply ends.

## 0.9.1 · 2026-10-25

### 中文

- 「模型渠道」里自己添加的模型，可以逐个设置上下文长度、最大输出、输入类型和思考档位。
- 手机操控时，悬浮条闲置一会儿就缩成小球，不挡屏幕；任务完成后自动回到对话，悬浮条一并收起。
- 首次使用可以只连远程主机，手机上不必安装运行环境；本机运行环境随时可以在设置里安装或卸载。
- 其他细节修复与打磨。

### English

- Models you add under Model providers can each have their own context length, max output, input types and thinking levels.
- During phone control, the floating bar shrinks to a small ball when idle, out of your way. When a task is done, you're back in the chat and the bar tucks away.
- On first launch you can connect to a remote host alone, with nothing to install on the phone. Install or remove the on-device runtime any time in Settings.
- Smaller fixes and polish.

## 0.9.0 · 2026-10-25

### 中文

**宠物**

- Deepy 小鲸鱼和鲸娘住进 App，趴在输入框和思考条上，干活、等你确认、完成时各有动作和气泡。
- 打开「App 外显示」，宠物跟着你到桌面；有事冒个气泡，点一下直达那段对话。

**网页模式**

- 原生界面和网页版一键切换，下次打开停在你上次用的那个。
- 网页版里也有 App 的按键，通知、分享、切换主机都落在同一段对话上。

**横屏与平板**

- 横屏手机和平板重新排版：内容居中限宽，弹窗和分享预览按屏宽排布，横屏弹出键盘也不挤。
- 网页版横屏用官方桌面布局，避开刘海和手势条。

**English**

- 全部界面支持英文，在设置里切换，默认跟随系统。

**主题与图标**

- 全新 App 图标，界面图标整套重绘。
- 六套主题色：雾蓝、黛青、暮紫、松石、琥珀、石墨，也可以跟随壁纸或自选颜色。
- 四款桌面图标：雾蓝、夜幕、霜白、墨。
- 功能磁贴三种风格：扁平双色、极简几何、玻璃渐变。

**对话**

- 回复中途也能插话：消息先排队，点「立即发送」就打断当前回复。
- 停下时，排队的消息马上发出；没送达的标为「未发送」，可以再发或撤回。
- 过程自动折叠，插过话的回合也分段收好；长对话的过程不再缺失。

**分享**

- 分享卡片带上消息里的图片，五种模板：浅色、深色、卡片、纸张、玻璃；多轮对话可以拼成一张长图。
- 整段对话可以分享成文件或链接，对方在浏览器里回放，或在 dsh-go 里接着聊。链接端到端加密，在「我的分享链接」里管理。

**更稳**

- 系统省电拦住后台时，App 会提醒，并直达对应的放行设置，vivo、小米、华为、荣耀、OPPO 都有。
- 重置引擎默认保留界面配置和技能，已装插件和设置也可以一并保留。
- 插件的网页界面可以直接嵌在 App 里打开。
- 本机网页版只接受 App 自己的访问。

### English

**Pets**

- Deepy and Whale girl now live in the app. They perch on the composer and the thinking bar, and react when DSH is working, needs you, or is done.
- Turn on "Show outside the app" and your pet comes along to the home screen. It pops a bubble when something needs you; one tap takes you to that chat.

**Web mode**

- Switch between the native and web interfaces in one tap. The app reopens in whichever you used last.
- The web interface has the app's keys too, and notifications, sharing and host switching all land on the same chat.

**Landscape and tablets**

- New layouts for landscape phones and tablets: content stays centered, dialogs and share previews use the width, and the keyboard no longer crowds a landscape screen.
- The web interface uses the official desktop layout in landscape and keeps clear of the notch and gesture bar.

**English**

- The whole app is now available in English. Switch in Settings; by default it follows your system.

**Themes and icons**

- A new app icon, and every icon in the app redrawn.
- Six accent colors: Mist, Teal, Dusk, Aqua, Amber and Slate. Or match your wallpaper, or pick your own.
- Four home screen icons: Mist blue, Nightfall, Frost white and Ink.
- Three feature tile styles: Duotone, Geometric and Glass.

**Chats**

- Chime in while DSH is replying. Your message waits its turn, or tap "Send now" to interrupt.
- Stopping sends queued messages right away. Anything that didn't get through is marked "Not sent", ready to send again or withdraw.
- Process steps fold away on their own, including turns you chimed into, and long chats keep every step.

**Sharing**

- Share cards now include the message's images and come in five templates: Light, Dark, Card, Paper and Glass. Several rounds can be stitched into one long image.
- Share a whole chat as a file or a link. Others replay it in the browser or pick it up in dsh-go. Links are end-to-end encrypted; manage them in "My shared links".

**More reliable**

- When the system's battery saver holds DSH back in the background, the app tells you and opens the right setting, on vivo, Xiaomi, Huawei, Honor and OPPO.
- Resetting the engine keeps your interface settings and skills, and can keep installed plugins and settings too.
- Plugin web interfaces open right inside the app.
- The local web interface only answers to the app itself.
