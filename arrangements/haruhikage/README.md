# 春日影 · Haruhikage 弦乐四重奏

本版共 111 小节，G 大调，6/8 拍，♩ = 97。每小节按两个大拍演奏，每拍含三个八分音符。
以 MyGO!!!!! 完整版为主要参考，用动画片段核对前半段，用钢琴版核对和弦。
将原版 B 大调下移大三度，斜线和弦的低音一并移调。全曲共 133 个和弦标记。
保留四小节间奏，删去旧稿第 89–116 小节的桥段、过渡和主题再现，让 B2 直接进入 C2。
原始扒谱保留在 `source/haruhikage_melody.musicxml`。

| 小节 | 段落 | 编配与排练提示 |
| --- | --- | --- |
| 1–8 | Intro | 二提引出主题，中提和大提分别在第 3、5 小节进入。一提在第 8 小节末弱起。 |
| 9–20 | A1 | 大提把重心放在第 1、4 个八分音符，二提在弱拍回应。第 17 小节末二提接唱，第 20 小节末一提接回。 |
| 21–32 | A2 | 延续 A1 的低音，中提接过弱拍伴奏。第 24 小节后半至第 27 小节由中提低八度回应。一提从第 27 小节末的 D 音接回。 |
| 33–44 | B1 | 按 MuseScore 修订稿，第 41 小节第二大拍的 E 延至第 42 小节开头的四分音符。随后两个 E 各自起音。 |
| 45–60 | C1 | 一提唱旋律，二提以长音支撑。中提每大拍先让出一个八分音符给大提，句尾回到长音。 |
| 61–64 | 间奏 | 二提先奏两小节前奏动机，中提低八度回答两小节。第 64 小节末的两个十六分音符由大提弱起。 |
| 65–76 | A3 | 大提唱首句，中提从第 68 小节后半接唱，大提从第 73 小节末唱到句尾。旋律比 A1 低八度，一提以长音铺底，二提轻奏弱拍。 |
| 77–88 | B2 | 中提在第 77、81 小节先后以 mp、mf 提问，每次留一个八分休止让一提接唱。第 83 小节四声部渐强，第 84 小节中提以连续八分音符衬托一提高音，四声部在 A7 达到 f。第 85 小节伴奏收至 mp，保留第 85–86 小节 E 的延音线。第 88 小节再渐强进入 C2。 |
| 89–104 | C2 | 第 89–92 小节双提琴同节奏三度，第 93–96 小节二提改成长音，第 97–100 小节三度和六度交替。大提在第 91、98 小节末提前进入下小节的低音。第 101–103 小节听中提在 C–Cm–G 上的 E–E♭–D。 |
| 105–111 | 尾奏 | 第 109 小节起渐慢。二提重奏前两小节的动机，在第 111 小节落到 B。其余三部保持 G、D，跨小节延音。四部在最后的延长记号处一起收弓。 |

排练标记写在 `ly/chords.ily` 对应小节的 `% @section` 行，随总谱、分谱和 MusicXML 一起输出。
此前发布的 MuseScore 版本使用 Muse Strings 的 Violins 1、Violins 2、Violas、Violoncellos 声部组音色（UID 91–94）。
和弦示范轨保留 Muse Keys 钢琴，音量为 −6 dB。排练时可以静音该轨，只听四个弦乐声部。
为减少换音时的滑音感，原生 MuseScore 文件在各声部开头使用隐藏的 Classic Phrasing 和 non-legato
声音标记，关闭连弓线的回放，保留谱面弓法和同音延音线。重新导入 MusicXML 时需另行设置这些音源选项。

## 本地文件与恢复

- [原始扒谱](source/haruhikage_melody.musicxml) 保留两个小提琴声部、139 小节，仅供核对。
- [人工输入存档](musescore/manual.musicxml) 与 [迁移时的审阅稿](musescore/haruhikage.musicxml) 都有四个声部、111 小节。后者用于新检出仓库时首次导入。后续人工定稿应在审阅通过后另存到作品目录并纳入 Git。
- 本机最新审阅结果在 `build/haruhikage/review/haruhikage.musicxml`，会话记录在 `workflow.json` 和 `build/haruhikage/cycles/`。保留会话引用的人工输入，包括 `build/haruhikage/dialog/` 下的文件。
- [参考视频清单](references/README.md) 列出各版本用途。新导出的四重奏检查稿使用 Muse Strings 的四件独奏乐器，和弦轨为 −6 dB。

## 日常编辑

以下命令与以 `build/`、`arrangements/` 开头的路径均从仓库根目录使用。

1. 在 MuseScore 保存 `.mscz`，导出未压缩、partwise 格式的 MusicXML 到
   `arrangements/haruhikage/inbox/current.musicxml`。声部依次为小提琴 I、II、中提琴、大提琴；
   也可仅提供两个小提琴声部，工具会补齐休止符占位。
2. 告诉 AI 要修改的声部、小节和要求。AI 自动执行：

   ```sh
   make ai-begin       # 导入 MusicXML，再编辑 arrangements/haruhikage/ly/*.ily
   make ai-finish      # 回传 MusicXML、构建预览并验证 MuseScore 导入
   ```

3. 在 MuseScore 打开 `build/haruhikage/review/haruhikage.musicxml` 审阅；
   手动修改后，再导出到上述输入路径，开始下一轮。

指定其他输入可用 `make ai-begin SOURCE="文件路径"`。新手动导出优先；
没有新导出时继承上一轮成功审阅稿，未完成的会话则安全续接。
每轮输入、日志、前后快照和独立审阅稿保存在 `build/haruhikage/cycles/`。
**只有通过检查才更新审阅文件；失败时保留会话，不交付旧稿冒充新结果。**

## 构建与编辑边界

```sh
make score       # build/haruhikage/score/quartet.pdf
make parts       # build/haruhikage/parts/{violin1,violin2,viola,cello}.pdf
make midi        # build/haruhikage/midi/quartet.midi
```

- `ly/*.ily` 是当轮 AI 编辑稿；最新 MuseScore 手动导出才是输入依据。
- 使用绝对荷兰语音名、显式时值和连续的 `% @measure N` 标记；和弦在 `chords.ily` 中编辑。
- 每件乐器仅支持一个音乐声部，小节数量固定；增删小节须在 MuseScore 完成后重新导出。
- 会话中不修改 `project.json`、`global.ily`；调号、拍号、谱号变化写入各受影响声部。
- 双音、连音及修改过的 `\after` 等结构不能安全回传，工具会报错；复杂记谱留在 MuseScore 处理。
- 未改小节保留原 XML，避免丢失和弦、力度偏移和记谱细节。

完整规则见 [编辑规则](AGENTS.md)。

## 局部交换（可选）

导出第一小提琴第 9–16 小节：

```sh
make excerpt PART=violin1 BARS=9-16
```

在 `build/haruhikage/exchange/violin1-9-16/` 打开 `edit.musicxml`，
编辑后导出为 `edited.musicxml`；保留 `baseline.musicxml` 和 `manifest.json` 不变。

```sh
make check-excerpt \
  MANIFEST=build/haruhikage/exchange/violin1-9-16/manifest.json \
  EDITED=build/haruhikage/exchange/violin1-9-16/edited.musicxml ALLOW_CHANGES=1
make prepare-return \
  MANIFEST=build/haruhikage/exchange/violin1-9-16/manifest.json \
  EDITED=build/haruhikage/exchange/violin1-9-16/edited.musicxml
```

检查通过后在 `return/` 生成候选片段和预览，**不会自动覆盖主稿**。
合并前核对 `merge.json` 中的源文件哈希，仅替换指定小节，再运行 `make score parts midi`。
选区须包含完整的延音线、连奏线和渐强弱；仅支持简单单声部乐句。
同一选区再次交换时，用 `OUTPUT=build/…` 指定新目录。

## 其他工具

```sh
make import-musicxml SOURCE=some.musicxml OUTPUT=build/import/new-score.ly
make musescore-check SOURCE=arrangements/haruhikage/inbox/current.musicxml
```

单向导入保留原文件，拒绝覆盖已有输出，并记录警告及来源哈希。
MuseScore 检查使用隔离的无界面配置，不影响桌面设置。
