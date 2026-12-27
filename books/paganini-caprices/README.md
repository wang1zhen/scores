# Paganini · 随想曲 24 首（中提琴版）

依据安徽文艺出版社的扫描谱重排，王昌海编著。不含原书序言。

[扫描谱](../../originals/paganini-caprices/Paganini-24-caprice-arr-viola.pdf) · [LilyPond 合册](viola.ly) · [MuseScore 稿](musescore/viola/) · [待确认的疑似误印](REVIEW.md)

24 首均已录入，含指法、弓法、弦名和力度。

成书第 1 页为双语封面，第 2 页为可跳转的目录，按曲号和调性列出 24 首随想曲。正文从 PDF 第 3 页起单独编号。直接编译 LilyPond 入口仅生成正文。

## 源文件

`ly/viola/NN.ily` 是唯一的编辑入口，每行一小节。

```sh
make paganini            # build/paganini/book/viola.pdf
make paganini-musescore  # 重导有变化的 MuseScore 稿并逐音核对，ALL=1 时全部重导
```

谱表尺寸、语法范围和核对方式与 [Kreutzer](../kreutzer-etudes/README.md) 相同，共用 [solo.ily](../shared/solo.ily) 和 [solo_export.py](../../scripts/common/solo_export.py)。
`book.json` 的 `measure_spacing` 只调整 MuseScore 稿的横向间距，不缩小谱表。

## 与原书排法不同之处

- 第 6 首的分弓震音用 `\repeat tremolo` 记写，旋律另立声部。
- 双音颤音分写在两个声部，因为 MuseScore 每个和弦只保留一个颤音。
- 第 5、17 等首的无节拍华彩用 `\hiddenTime` 按实际时值成小节，不印拍号。
- 第 5 首的脚注排在所注的音旁。
