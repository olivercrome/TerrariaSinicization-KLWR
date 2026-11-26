# smali-patch —— 可选的自定义 smali 覆盖

打包时会把这个目录里的 **`.smali` 文件按相对路径覆盖**到 `work\decoded\` 中，用来做
data.unity3d 替换之外的小改动（例如改启动画面上的版本标语）。

## 用法

1. 先正常跑一次 `一键打包APK.bat`（会生成 `work\decoded\`），或者手动解包：
   ```
   tool\apktool.jar d input\原版.apk -o work\decoded
   ```
2. 在 `work\decoded\` 里找到要改的 `.smali`，改好、验证没问题；
3. 把它**按原相对路径**复制到这个目录，例如：

   ```
   smali-patch\uk\co\drstudios\lvl\BuildConfig.smali
   ```

   （对应的解包路径是 `work\decoded\uk\co\drstudios\lvl\BuildConfig.smali`）
4. 再次运行 `一键打包APK.bat`，第 `[4/7]` 步会自动覆盖。

## 说明

- 只处理 `.smali` 文件，`.gitkeep` / `README.md` 会被忽略。
- 想跳过覆盖：`Pack-APK.ps1 -SkipSmali`。
- 改完 smali 想快速重打包（不重新解包）：`Pack-APK.ps1 -SkipDecode`。
- 目录为空时这一步会直接跳过，不影响正常打包。
- 不要删除本目录下的 `.gitkeep`，否则 git 不会保留空目录。
