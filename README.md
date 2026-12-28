# 小猫打哈欠 · macOS 搜狗拼音动态黑胶唱机皮肤 (v5.3)

一套为 **macOS 搜狗拼音输入法** 打造的原创猫咪动态皮肤，集成了**候选框动态打盹小猫**与**桌面可点击播放音乐的黑胶唱机悬浮状态栏**。

![候选框预览](previews/candidate-bar.png)

## 特色功能

### 1. 打字候选框：双猫陪伴 + 同步慢眨眼打盹动画
- 暖奶油色卡片底（`#FCF7F0`）配陶土橘首选词强调色（`#C85A32`），两只小猫经过暖调校色与边缘柔化，自然融入背景。
- **左侧**：仰躺打哈欠小猫，嘴巴正对第 1 个候选词。
- **右侧**：趴趴小猫，除右侧尖耳探出顶边外均沿圆角边框利落裁切；内置 67 帧 Retina `@2x` 动态 APNG，**双眼同步极慢合眼（~3.4 秒）→ 熟睡并斜向飘起动态 `zzZZZ` → 双眼同步极慢睁开（~3.4 秒）**。

![打盹闭眼分镜](previews/candidate-bar-sleep.png)

### 2. 桌面悬浮状态栏：可点击播放雨夜爵士的黑胶唱机
- 基于搜狗输入法原生 HTML5 状态栏（`WKWebView` + 纯 GPU CoreAnimation CSS `@keyframes` 旋转），无方形底盘，呈现为整体纯大圆形暖香槟金属转盘（`172 × 172 pt` Retina `@2x`）。
- **点击交互**：
  - **点击播放**：S 形唱臂绕右上轴座优雅摆上黑胶纹路，猫猫黑胶唱片在静止的斜向反光高光下方缓缓旋转，同时平滑淡入播放 1940s 纽约雨夜复古爵士背景音乐（20 分钟首尾 5 秒无痕交叉淡化无缝循环）。
  - **再次点击暂停**：音乐平滑淡出并记住当前播放进度，唱片精准停在当前角度，唱臂优雅摆回外圈金属托架（暂停时 `0% CPU`）。
  - **精准点击区（中心 1/2 半径）**：仅点击唱片中心 `1/2` 半径的猫咪圆区才会触发播放/暂停；按住唱片外半圈、金属外框或唱臂可自由拖拽摆放位置，彻底避免误触。

![黑胶唱机播放与停靠双态](previews/turntable-play-vs-stop.png)

## 安装方式（macOS）

### 方式一：一键脚本安装（推荐）

```bash
git clone https://github.com/ceclinux/sogou-skin-cat-turntable.git
cd sogou-skin-cat-turntable
chmod +x install.sh
./install.sh
```

脚本会自动检测你当前登录的搜狗用户配置目录、复制皮肤文件、开启状态栏显示并重启 `SogouInput`。

### 方式二：下载 `.ssf` 安装包

前往本仓库的 [Releases](https://github.com/ceclinux/sogou-skin-cat-turntable/releases) 页面下载 `小猫打哈欠.ssf`，双击导入搜狗拼音输入法。

## 目录结构

```text
.
├── install.sh                       # macOS 一键安装与生效脚本
├── previews/                        # 候选框与黑胶唱机状态预览图
└── skin/
    └── 小猫打哈欠/
        ├── skin.ini                 # UTF-16LE (BOM) 搜狗皮肤配置 (v5.3)
        ├── active.plist
        ├── skin1.png / skin1@2x.png # 单行动态候选框 APNG (含打盹 zzZZZ)
        ├── skin1_2.png / skin1_2@2x.png
        ├── bar_preview.png          # 状态栏静态兜底图
        └── turntable/
            ├── index.html           # 交互式黑胶唱机 HTML5 页面 (内联 @2x 分层图)
            └── music.mp3            # 20 分钟无缝循环雨夜爵士音频 (96kbps MP3)
```

## 兼容性说明

- 已在 **macOS 搜狗拼音输入法 `6.25.6.12066`**（Retina 屏幕，字体大小 `14pt`）实测通过。
- `skin.ini` 必须保持 **UTF-16LE with BOM + CRLF** 编码，如需二次修改请勿另存为 UTF-8。
