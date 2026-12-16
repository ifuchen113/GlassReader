# Changelog

## 1.0.3 (Build 22)

### 更新日志

- 在「视图 → 阅读背景」中新增黑、白、灰、米白、红、绿、蓝七种纯色，可随时切回默认渐变。应用会记住上次选择。
- 背景色仅应用于漫画画布。全屏阅读时，顶部工具栏、标签栏和底部进度栏保持独立配色。
- 颜色名称在选项框中居中显示，左侧色点预览当前选择。

适用于 Apple Silicon Mac，需 macOS 14 或更高版本。应用采用本地临时签名，未经 Apple 公证。

### What's new

- Choose black, white, gray, ivory, red, green, or blue under View → Page background, or restore the default gradient. GlassReader remembers your selection.
- The color applies only to the comic canvas. The toolbar, tabs, and progress bar keep their own colors in full screen.
- The selector centers the color name and shows a swatch on the left.

Requires an Apple Silicon Mac running macOS 14 or later. The app is ad hoc signed and has not been notarized by Apple.

### Architecture

- Reorganized the monolithic Swift source into App, Features, Core, Shared and Resources layers.
- Added a maintainable Xcode project with mirrored Navigator groups and explicit target membership.
- Restored packaged icons and archive tools to the editable source tree.
- Added architecture, design, build and maintenance documentation.

## 0.1.20 (Build 21)

- Recovered current version metadata from the existing packaged application.
- Earlier detailed release notes were not present in the recovered source directory.
