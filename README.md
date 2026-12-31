<p align="center"><img src="app/artwork/panda-192.png" alt="熊猫取景框" width="92"></p>

# P7 全视影像 · 熊猫版

小鹏 P7 车主维护的转向侧后影像工具。针对 **8295P 车机、Android 12** 开发，基于 [Hades-Heyds 的 P7_ViewAssist](https://github.com/Hades-Heyds/P7_ViewAssist) 修改。改版维护者为[熊猫](https://github.com/Ppanda-Lee)。

**完全免费 · 禁止倒卖**　｜　**[直接下载 P2.3.5 APK](https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/releases/download/P2.3.5/P7_VA_P2.3.5.apk)**　｜　[全部发行版](https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/releases)　｜　[更新说明](CHANGELOG.md)　｜　[反馈问题](https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/issues/new/choose)

**[P2.3.5](https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/releases/tag/P2.3.5)**　从分屏切回全屏时请求显示原车左侧和底部 Dock，保留影像贴边与已保存的窗口位置。请停车后核对本车固件上的显示效果。

**[P2.3.4](https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/releases/tag/P2.3.4)**　打灯时若看到前后影像，请在停车后打开「画面 → 高级画面设置 → 镜头错位」，分别核对左、右画面。默认关闭，保留已有设置。自由布局的手动选区仍使用原坐标。

**[P2.3.3](https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/releases/tag/P2.3.3)**　自由布局可分别保存左右位置，改善前台信号超时和打灯影像闪动。本版保留已有设置和 ADB 连接身份。[更新说明](CHANGELOG.md)

**[P2.3.2](https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/releases/tag/P2.3.2)**　**仅此版本首次启动会再次重置数据，请提前记录设置并停车重新授权 ADB。** 增强车辆信号解析，预览增加首帧等待与停更遮挡，关闭浮窗卡顿保护需要确认。[更新及重置说明](CHANGELOG.md)

**[P2.3.1](https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/releases/tag/P2.3.1)**　**首次启动将重置应用数据，请先记录自定义设置，停车后重新确认 ADB 授权。** 左侧后视镜默认角度调整为 16°，修复退出盲区常显后同侧打灯不弹窗的问题。[重置范围及更新说明](CHANGELOG.md)

**[P2.3.0](https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/releases/tag/P2.3.0)**　新年熊猫图标，优化盲区窗口、灯光状态和中后视野，恢复单指全向拖动。尚未实车验证。[详细说明](CHANGELOG.md)

**[P2.2.3](https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/releases/tag/P2.2.3)**　精简窗口布局，放大示意图，将同步开关改名为「副窗同步主窗」。视野菜单以绿底白字标出当前选项。尚未实车验证。[操作说明和分屏效果图](docs/P2.2.3/README.md)

**[P2.2.2](https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/releases/tag/P2.2.2)**　用一个「浮窗同步」开关管理两侧副窗取景。视野菜单与按钮同宽，选中项显示绿色文字。本版还调整了左侧后视镜投影和实时预览恢复逻辑，尚未实车验证。[操作说明和分屏效果图](docs/P2.2.2/README.md)

**P2.2.1 更新**　「系统 → 软件更新」改为页内状态式更新中心：更新说明、下载进度条/大小/速度、校验结果、安装/删除、失败重试都在页内完成；下载方式为「镜像下载 / GitHub 直连」双选项，默认镜像 `gh-proxy.org`、失败回退直连。版本 `P2.2.1`，`versionCode=20201`。[状态与布局模拟预览](docs/P2.2.1/README.md)

**P2.2.0 更新**　软件版本改名为 `P2.2.0`，`versionCode=20200`、`versionName=P2.2.0`。「系统 → 软件更新」新增检查更新与版本说明、镜像/直连下载、SHA-256 与 p7va 签名校验，最后由系统安装器确认。默认镜像 `gh-proxy.org`，失败回退 GitHub 直连；左侧 x=-150 等原有功能不变。尚未实车验证。[版本说明、校验规则与模拟预览](docs/P2.2.0/README.md)

**Ce2.1.9 更新**　左侧“后视镜视野”横向取景 x 从 -173 微调到 -150，保持 span420、17°竖向校正、白天增强及右侧画面不变；减少右侧自身车身并消除左侧边界 clamp。尚未实车验证。版本说明与效果对照见 [docs/Ce2.1.9](docs/Ce2.1.9/README.md)。

**Ce2.1.6 同版修订**　左侧鱼眼预设微调，箭头和关闭按钮随镜像换边。已安装首包的车友请重新下载并覆盖安装。新版 APK 的 SHA-256 以 `83fe00b3d461` 开头。[停车检查](docs/Ce2.1.6/停车检查.md)

> Ce2.1.6 尚未完成实车验证。已针对「倒车时打灯，原厂全景偶尔变成四路画面」增加保护，尚未确认故障根因。仅限停车测试。若原厂影像异常，立即停止测试并关闭影像浮窗总开关。

![Ce2.1.6 画面页夜间模拟图](docs/Ce2.1.6/right-night.png)

上图为 Android 12 模拟渲染，图标、信号和授权状态为示例。[窄屏预览](docs/Ce2.1.6/header-narrow-night.png) · [模拟诊断状态](docs/Ce2.1.6/health.png)

倒挡结束后，若回到 D 挡，需连续两轮确认车速超过 11 km/h 且未检测到原厂影像占用，才会重新判断转向浮窗需求。停车等待不会超时恢复。普通低速行驶不设全局车速门槛。详见[停车检查和已知限制](docs/Ce2.1.6/停车检查.md)。

## 可以做什么

| 页面 | 常用功能 |
| --- | --- |
| 画面 | 左右视角实时预览、拖动取景、双指缩放、镜像和畸变校正。GPU 分区调节亮度，提供自然、标准、增强三档 |
| 窗口布局 | 设置左右单窗、打灯与另一侧预警同时触发时的副窗，以及双闪双窗的位置和大小 |
| 预警 | 配置盲区与开门预警提示、左右文字框和影像红边 |
| 系统 | 检查授权、信号时效、首帧响应、画面冻结和原厂让位状态 |
| 软件更新 | 检查版本、下载、校验与安装，查看使用说明 |

## 第一次使用

1. 在 [Releases](https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/releases) 下载 APK 和同名校验文件。安装前核对车型、平台和已有版本的签名。请勿为覆盖安装而直接卸载旧版，先记录设置。
2. 在车机允许的安装环境中安装。应用需要相机和悬浮窗权限，灯光及车辆状态读取依赖本机 ADB 授权。只在自己有权管理的车机上使用。
3. 停车后打开「画面」，检查顶部信号与授权状态，再分别预览左右视角。按[停车检查说明](docs/Ce2.1.6/停车检查.md)核对原厂影像优先级。

取景及亮度处理只作用于已有影像。镜头存在遮挡，画面可能延迟或冻结，无法据此确认盲区内无人或无车。

## 开发

[构建与测试](BUILD.md) 介绍如何从公开源码生成未签名 APK。此仓库含熊猫版 Java 源码、GLSL、测试、构建工具、界面素材，以及从 branch 5.5 底包提取的主程序 Smali 和已编译 Android 资源。没有该底包的原始 Java 工程。构建无需原始 APK、维护者的签名文件或历史连接密钥。

## 致谢与许可

感谢 [Hades-Heyds](https://github.com/Hades-Heyds/P7_ViewAssist) 提供原始项目，感谢参与停车测试并反馈问题的车友。昼夜模式的回退设计参考了 zgaiss 的 p7-8295-assistant。

Copyright (c) Hades-Heyds. All rights reserved.

沿用原作者的[自定义许可](LICENSE)。允许个人学习、研究与非商业用途使用。二次分发须取得原作者授权并保留版权声明和原项目地址。公开源码不代表允许商业转售。
