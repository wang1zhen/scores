# Kreutzer · 练习曲 42 首

依据人民音乐出版社的两册扫描谱重排，供本地练习。每册含彩色封面、单色扉页、前言与技巧分类表、42 首练习提示、两页可跳转的谱例目录和正文。

| 分册 | 编订 | 扫描谱 | LilyPond | MuseScore |
| --- | --- | --- | --- | --- |
| 小提琴 | 王振山 | [PDF](../../originals/kreutzer/Kreutzer-42-etudes-violin.pdf) | [violin.ly](violin.ly) | [musescore/violin/](musescore/violin/) |
| 中提琴 | 王昌海改编、编订 | [PDF](../../originals/kreutzer/Kreutzer-42-etudes-viola.pdf) | [viola.ly](viola.ly) | [musescore/viola/](musescore/viola/) |

## 进度

两册 42 首均已录入，含指法、弓法、力度和把位标记。中提琴册的弓法变体和颤音示例也已收录。
疑似误印及已经补正的节奏见[待确认清单](REVIEW.md)。

两册有几首编号不同：小提琴 13、14、17、18、19、24、25 依次对应中提琴 14、13、18、19、17、25、24。
第 34 首中提琴版多 3 小节，第 39、41 首各少 1 小节，均为原书如此。

## 前置内容和构建

从仓库根目录运行 `make kreutzer`。需要 Python 3.10 以上、LilyPond、Poppler 的 pdftotext 和 pdfinfo、XeLaTeX、xeCJK、TikZ、pdfpages、TeX Gyre 及 Noto Serif/Sans CJK SC。构建不依赖扫描件。单独编译 .ly 只生成正文。

[构建脚本](build.py)按原书编号映射移植[练习提示](front/tips.txt)，调名在正文中分别指定。[弓法](front/bowings.py)和[其他谱例](front/examples.txt)从小提琴版移低纯五度，第 36 首按中提琴版 A 小调单列。封面和扉页使用[共享双语模板](../shared/cover-style.tex)。前言节选教学内容，删去生平和落款，中提琴版未收推荐序。编者信息见本页上方的版本表。

目录从各首开头的主声部提取短句，省略部分演奏标记。页码指向正文的曲号，含曲前弓法。前置 12 页使用独立页码，正文从 PDF 第 13 页起。目录、常规谱例使用共享尺寸 20，弓法与节奏示例使用 18。分曲 MuseScore 文件不含前置内容。

## 源文件

`ly/<乐器>/NN.ily` 是唯一的编辑入口，每行一小节。总谱和 MuseScore 稿都由它生成，请勿单独修改 `.mscz`。
中提琴册的弓法变体放在同一文件的 `"viola-NN-bowings"` 中，MuseScore 稿另存为 `NN-bowings.mscz`。

谱表尺寸集中在 [solo.ily](../shared/solo.ily) 中设置，练习曲为 20，弓法示例为 18，导出脚本读取同一处。

```sh
make kreutzer            # build/kreutzer/book/kreutzer-violin.pdf 和 kreutzer-viola.pdf
make kreutzer-musescore  # 重导有变化的 MuseScore 稿并逐音核对，ALL=1 时全部重导
make solo-check          # 只读核对三套谱册的全部 MuseScore 稿
```

`make kreutzer-musescore` 会从 MuseScore 读回音符、时值、延音线、连线、指法、弓法、临时记号和力度，与源文件不一致时报错且不覆盖原稿。
`musescore/sources.json` 记录每份稿件对应的源内容和文件哈希。默认只重导哈希不符的曲子，`make test` 会列出忘记重导或被直接改动的文件。修改导出脚本后需加 `ALL=1`。
导出脚本只支持现有谱稿用到的 LilyPond 语法，遇到其他写法会报错。

多声部的练习曲在同一文件中另设 `"<乐器>-NN-lower"`、`-middle` 和 `-fourth`，各声部小节数必须相同。
原书各带符尾的相邻八分音符写作 `\noBeam`，符杠分组用 `[ ]`。换页写在总谱入口：`\layout { \pagesAt #'(24 51) }` 表示从源文件的第 24、51 行小节起另起一页，弱起也算一小节。增删内容后需重新检查这些位置。
每行开头都标小节号。自由节拍用 `\hiddenTime` 和 `\barLength`；拆开的小节用 `\continueBar`，后半段不另计号。

## 录入新曲目

1. 用 homr 识别扫描页，得到 MusicXML。
2. 用 `python -m scripts.common.omr_draft PAGE.musicxml:首小节-末小节` 转成每行一小节的初稿，时值不符的小节标有 `!!`。
3. 对照扫描谱校对，补上指法、把位、弓法和力度。识别结果不含指法。
4. 把小提琴版移低纯五度，与中提琴版逐音比对。不一致处放大原谱确认。

## 校订记录

改动和疑点见 [REVIEW.md](REVIEW.md)。两册其余的差异看似改编所致，均照录。

MuseScore 稿保留源谱强制显示的提示性临时记号。部分颤音在导入后会多出临时记号，这些位置改用 tr 符号，回放可能与原生颤音不同。第 41 首的双音颤音分写在两个声部。

原书的少数细节没有重排，例如虚线末端的小钩、双音之间成对连线中的一条、中提琴 41 第 22、23、45、80 小节的小号低音，以及颤音后倚音符尾上的斜线。
