# 构建与测试

在 Windows PowerShell 中运行。使用 JDK 17 和 Android SDK Platform 35。将 `JAVA_HOME` 指向 JDK，`ANDROID_HOME` 指向 Android SDK。源代码路径不要包含分号。

## 仅做本地检查

```powershell
.\build.ps1 -TestOnly
```

脚本在独立的 `out/build-*` 目录编译扩展并运行 `tests/*Checks.java`。这 16 组 JVM 测试不连接车辆。`tests/android` 中的 Robolectric 测试需另配 Android 测试环境。

## 生成未签名 APK

完整构建还需要 Android SDK Build Tools、Maven 和 Smali 3.0.10。下面的命令将 Smali 和运行依赖下载至本地构建目录。已有相同依赖时可直接设置 `P7_SMALI_CLASSPATH`。

```powershell
mvn -f smali-pom.xml dependency:copy-dependencies "-DoutputDirectory=$PWD\out\smali-libs"
$env:P7_SMALI_CLASSPATH = "$PWD\out\smali-libs\*"
$env:P7_VA_BUILD_TOOLS = "$env:ANDROID_HOME\build-tools\35.0.0"
.\build.ps1
```

可以用 `-Platform` 指定 android.jar、`-Tools` 指定含 d8.bat、aapt2.exe 与 zipalign.exe 的目录、`-Smali` 指定依赖类路径。脚本最后打印未签名 APK 路径。请用自己的签名文件在本地签名，切勿提交私钥或密码。使用不同签名的 APK 无法直接覆盖维护者发布的版本。

## 代码和资源

- `app/src/com/p7/addons` 包含设置页、浮窗、预警、取景、亮度和连接管理的 Java 源码。
- `app/base/smali` 是主 DEX 经 baksmali 3.0.10 导出的文本。构建时复制到临时目录，再由 `app/tools/PatchOverlay.java` 接入扩展和本机密钥生成逻辑。保留原始方法名、行号和寄存器，修改后应核对补丁匹配。
- `app/base/resources` 保存二进制 AndroidManifest、资源表、编译后的布局、声音和许可。`app/artwork` 提供图标及视角示意图。公开构建从这些资源直接组包，无需原始底包。工具目录中另保留维护者使用的重打包工具及凭据接口源码。
- `app/version.txt` 定义界面、文件名和清单版本。构建时用 aapt2 重新链接 `app/AndroidManifest.xml`。P2.2.2 对应 `versionCode=20202`。包名为 `com.xiaopeng.qa.camera`。
- 首次公开构建使用维护者本地的 JDK 17、SDK 35 平台和 Smali 3.0.10。签名、压缩和时间戳会影响整包散列。校验下载包请使用发布页提供的 SHA-256。
