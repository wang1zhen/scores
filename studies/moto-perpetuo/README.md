# Paganini · Moto Perpetuo, Op. 11

Alan Bonds 改编的 F 大调中提琴独奏版，共 148 小节。印刷排版以 [LilyPond 谱稿](ly/moto-perpetuo.ly) 为准。
另存 [MuseScore 工作稿](musescore/moto-perpetuo.mscz) 和 [MusicXML 存档](musescore/moto-perpetuo.musicxml)。

## 参考谱

| 版本 | 校对内容 |
| --- | --- |
| [Alan Bonds 中提琴 PDF](source/moto-perpetuo-viola.pdf) | 音高、节奏、反复和小节划分 |
| [Schirmer 小提琴分谱](source/moto-perpetuo-violin.pdf) | Leopold Lichtenberg 编订的指法、表情和力度标记 |
| [C 大调小提琴 MuseScore 谱](source/moto-perpetuo-violin.mscz) | 移低纯五度后核对音高，回放速度用作节拍器标记（♩ = 144） |

三份参考谱均与[原谱档案](../../originals/moto-perpetuo/)中的对应文件内容相同。
[版本对照](source/comparison.md)记录了小节对应关系、音高差异和两处经人工确认的指法。

## 编译

在仓库根目录运行以下命令，使用 LilyPond 2.24.4 生成三页 A4 乐谱和 MIDI。

```sh
mkdir -p build/moto-perpetuo/tmp build/moto-perpetuo/cache
TMPDIR="$PWD/build/moto-perpetuo/tmp" XDG_CACHE_HOME="$PWD/build/moto-perpetuo/cache" \
  lilypond -dno-point-and-click -o build/moto-perpetuo/moto-perpetuo studies/moto-perpetuo/ly/moto-perpetuo.ly
```
