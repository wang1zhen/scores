# LOVE 2000 弦乐四重奏

[MuseScore 四重奏工作稿](musescore/love-2000-string-quartet.mscz) 用于人工编辑。[钢琴原谱](source/love-2000-piano.mscz) 仅供参考。
[手排总谱](ly/score.ly) 引用 [edition](ly/edition/) 内的独立声部，保留原有的排练标记与 MIDI 速度。

从仓库根目录运行以下命令。

```sh
make score parts midi PROJECT=love-2000
make ai-begin PROJECT=love-2000
# 编辑 arrangements/love-2000/ly/*.ily
make ai-finish PROJECT=love-2000
```

首次导入前，构建命令使用手排稿。首次导入时可在 `inbox/current.musicxml` 提供从 MuseScore 导出的文件，也可指定 `SOURCE="路径"`。都未提供时，工具从四重奏工作稿导出 MusicXML。
成功导入后，项目配置切换为使用 `ly/*.ily` 构建。手排版及原生工作稿保持原样。

在 MuseScore 中审阅 `build/love-2000/review/love-2000.musicxml`。人工修改后重新导出至收件目录。没有新导出时，下一轮继承上轮检查通过的审阅稿。会话快照位于 `build/love-2000/cycles/`。
