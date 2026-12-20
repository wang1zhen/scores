# Paganini · Moto Perpetuo, Op. 11

Alan Bonds 改编的 F 大调中提琴独奏版，共 148 小节。印刷排版以 [LilyPond 谱稿](ly/moto-perpetuo.ly) 为准。
另存 [MuseScore 工作稿](musescore/moto-perpetuo.mscz) 和 [MusicXML 存档](musescore/moto-perpetuo.musicxml)。

## 排版

全曲采用 LilyPond 谱表尺寸 20，第一线至第五线约 7.03 毫米。指法数字加粗，字号为 `-2`，指法与谱表的最小间距 `Fingering.staff-padding` 为 1.15，避让间距 `Fingering.padding` 为 0.65。

五页依次从第 1、29、60、88、118 小节开始，共 59 行。两个反复结尾都在第 2 页。印刷版与 MuseScore 工作稿采用双面 A4，内侧留 17 毫米，外侧留 11 毫米。MusicXML 导入时会重新计算谱行宽度，因此存档采用 13 毫米内边距和 6.5 毫米外边距，部分换行位置与印刷版不同。

## 参考谱

| 版本 | 校对内容 |
| --- | --- |
| [Alan Bonds 中提琴 PDF](source/moto-perpetuo-viola.pdf) | 音高、节奏、反复和小节划分 |
| [Schirmer 小提琴分谱](source/moto-perpetuo-violin.pdf) | Leopold Lichtenberg 编订的指法、表情和力度标记 |
| [C 大调小提琴 MuseScore 谱](source/moto-perpetuo-violin.mscz) | 移低纯五度后核对音高，回放速度用作节拍器标记（♩ = 144） |

三份参考谱均与[原谱档案](../../originals/moto-perpetuo/)中的对应文件内容相同。
[版本对照](source/comparison.md)记录了小节对应关系、音高差异和两处经人工确认的指法。

## 编译与下载

在仓库根目录运行以下命令，使用 LilyPond 2.24.4 生成五页 A4 乐谱和 MIDI。

```sh
make moto-perpetuo
```

本地输出为 `build/moto-perpetuo/moto-perpetuo.pdf` 和同名的 `.midi` 文件。
每次推送分支或标签都会触发编译。全部检查和编译通过后，GitHub Actions 会创建一条新的正式发布。
[下载最新中提琴谱](https://github.com/wang1zhen/scores/releases/latest/download/Moto-Perpetuo-Viola.pdf) · [查看历史版本](https://github.com/wang1zhen/scores/releases)
