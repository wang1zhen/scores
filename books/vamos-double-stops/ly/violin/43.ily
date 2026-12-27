\version "2.24.4"

% Pattern IV, A and E Strings
% Written by generate.py; edit the rules there.

"violin-43" = \absolute {
  \clef treble \key c \major \numericTimeSignature \time 4/4
  \voiceOne
  \bar ".|:"
  \mark \markup \small \bold "1st Position · A" f''2^1\downbow g''4\upbow( f'') \bar ":..:" % 1
  \mark \markup \small \bold "B" f''2 g'' \bar ":..:" % 2
  \mark \markup \small \bold "C" f''8^( g'' f'' g'') f''^( g'' f'' g'') \bar ":..:" \sheetBreak % 3
  \mark \markup \small \bold "D" f''4( g'') f''( g'') \bar ":..:" % 4
  \mark \markup \small \bold "E" f''8 g'' f'' g'' f'' g'' f'' g'' \bar ":..:" \break % 5
  \mark \markup \small \bold "F" f''8^( g'' f'' g'') f''^( g'' f'' g'') \bar ":..:" % 6
  \mark \markup \small \bold "G" f''8^( g'' f'' g'') f''^( g'' f'' g'') \bar ":..:" \sheetBreak % 7
  \mark \markup \small \bold "H" \onString "Lift Fingers" f''8\startTextSpan^( g'' f'' g'') f''^( g'' f'' g'') \bar ":..:" % 8
  \mark \markup \small \bold "I" f''8^( g'' f'' g'') f''^( g'' f'' g'')\stopTextSpan \bar ":|." % 9
  f''2\downbow^\markup \italic "vib." g''\upbow^\markup \italic "vib." | % 10
  f''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 11
  \oneVoice \stemDown d''8\downbow e'' f'' g'' g'' f'' e'' d'' | % 12
  \oneVoice \stemDown d''8 e'' f'' g'' g'' f'' e''^"*"^( d'') \bar ":..:" % 13
  \oneVoice \stemDown d''8\upbow e'' f'' g'' g'' f'' e'' d'' | % 14
  \oneVoice \stemDown d''8 e'' f'' g'' g'' f'' e''^"*"^( d'') \bar ":..:" \break % 15
  \oneVoice \stemDown \tuplet 3/2 4 { d''8\downbow e'' f'' g'' f'' e'' d'' e'' f'' g'' f'' e'' } \bar ":..:" % 16
  \oneVoice \stemDown \tuplet 3/2 4 { g''8\downbow f'' e'' d'' e'' f'' g'' f'' e'' d'' e'' f'' } \bar ":..:" \break % 17
  \oneVoice \stemDown d''8\downbow f'' e''^"†" g'' d'' f'' e'' g'' \bar ":..:" % 18
  \oneVoice \stemDown f''8\downbow d'' g''^"†" e'' f'' d'' g'' e'' \bar ":..:" % 19
  \oneVoice \stemDown e''8\downbow f'' d''^"‡" g'' e'' f'' d'' g'' \bar ":..:" % 20
  \oneVoice \stemDown f''8\downbow e'' g''^"‡" d'' f'' e'' g'' d'' \bar ":..:" \break % 21
  \oneVoice \stemDown d''8\downbow e'' f'' g'' d'' e'' f'' g'' \bar ":..:" % 22
  \oneVoice \stemDown g''8\downbow f'' e'' d'' g'' f'' e'' d'' \bar ":|." % 23
  \voiceOne f''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 24
  \voiceOne \mark \markup \small \bold "2nd Position · A" g''2^1\downbow a''4\upbow( g'') \bar ":..:" % 25
  \mark \markup \small \bold "B" g''2 a'' \bar ":..:" % 26
  \mark \markup \small \bold "C" g''8^( a'' g'' a'') g''^( a'' g'' a'') \bar ":..:" \sheetBreak % 27
  \mark \markup \small \bold "D" g''4( a'') g''( a'') \bar ":..:" % 28
  \mark \markup \small \bold "E" g''8 a'' g'' a'' g'' a'' g'' a'' \bar ":..:" \break % 29
  \mark \markup \small \bold "F" g''8^( a'' g'' a'') g''^( a'' g'' a'') \bar ":..:" % 30
  \mark \markup \small \bold "G" g''8^( a'' g'' a'') g''^( a'' g'' a'') \bar ":..:" \sheetBreak % 31
  \mark \markup \small \bold "H" \onString "Lift Fingers" g''8\startTextSpan^( a'' g'' a'') g''^( a'' g'' a'') \bar ":..:" % 32
  \mark \markup \small \bold "I" g''8^( a'' g'' a'') g''^( a'' g'' a'')\stopTextSpan \bar ":|." % 33
  g''2\downbow^\markup \italic "vib." a''\upbow^\markup \italic "vib." | % 34
  g''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 35
  \oneVoice \stemDown e''8\downbow f'' g'' a'' a'' g'' f'' e'' | % 36
  \oneVoice \stemDown e''8 f'' g'' a'' a'' g'' f''^"*"^( e'') \bar ":..:" % 37
  \oneVoice \stemDown e''8\upbow f'' g'' a'' a'' g'' f'' e'' | % 38
  \oneVoice \stemDown e''8 f'' g'' a'' a'' g'' f''^"*"^( e'') \bar ":..:" \break % 39
  \oneVoice \stemDown \tuplet 3/2 4 { e''8\downbow f'' g'' a'' g'' f'' e'' f'' g'' a'' g'' f'' } \bar ":..:" % 40
  \oneVoice \stemDown \tuplet 3/2 4 { a''8\downbow g'' f'' e'' f'' g'' a'' g'' f'' e'' f'' g'' } \bar ":..:" \break % 41
  \oneVoice \stemDown e''8\downbow g'' f''^"†" a'' e'' g'' f'' a'' \bar ":..:" % 42
  \oneVoice \stemDown g''8\downbow e'' a''^"†" f'' g'' e'' a'' f'' \bar ":..:" % 43
  \oneVoice \stemDown f''8\downbow g'' e''^"‡" a'' f'' g'' e'' a'' \bar ":..:" % 44
  \oneVoice \stemDown g''8\downbow f'' a''^"‡" e'' g'' f'' a'' e'' \bar ":..:" \break % 45
  \oneVoice \stemDown e''8\downbow f'' g'' a'' e'' f'' g'' a'' \bar ":..:" % 46
  \oneVoice \stemDown a''8\downbow g'' f'' e'' a'' g'' f'' e'' \bar ":|." % 47
  \voiceOne g''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 48
  \voiceOne \mark \markup \small \bold "3rd Position · A" a''2^1\downbow b''4\upbow( a'') \bar ":..:" % 49
  \mark \markup \small \bold "B" a''2 b'' \bar ":..:" % 50
  \mark \markup \small \bold "C" a''8^( b'' a'' b'') a''^( b'' a'' b'') \bar ":..:" \sheetBreak % 51
  \mark \markup \small \bold "D" a''4( b'') a''( b'') \bar ":..:" % 52
  \mark \markup \small \bold "E" a''8 b'' a'' b'' a'' b'' a'' b'' \bar ":..:" \break % 53
  \mark \markup \small \bold "F" a''8^( b'' a'' b'') a''^( b'' a'' b'') \bar ":..:" % 54
  \mark \markup \small \bold "G" a''8^( b'' a'' b'') a''^( b'' a'' b'') \bar ":..:" \sheetBreak % 55
  \mark \markup \small \bold "H" \onString "Lift Fingers" a''8\startTextSpan^( b'' a'' b'') a''^( b'' a'' b'') \bar ":..:" % 56
  \mark \markup \small \bold "I" a''8^( b'' a'' b'') a''^( b'' a'' b'')\stopTextSpan \bar ":|." % 57
  a''2\downbow^\markup \italic "vib." b''\upbow^\markup \italic "vib." | % 58
  a''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 59
  \oneVoice \stemDown f''8\downbow g'' a'' b'' b'' a'' g'' f'' | % 60
  \oneVoice \stemDown f''8 g'' a'' b'' b'' a'' g''^"*"^( f'') \bar ":..:" % 61
  \oneVoice \stemDown f''8\upbow g'' a'' b'' b'' a'' g'' f'' | % 62
  \oneVoice \stemDown f''8 g'' a'' b'' b'' a'' g''^"*"^( f'') \bar ":..:" \break % 63
  \oneVoice \stemDown \tuplet 3/2 4 { f''8\downbow g'' a'' b'' a'' g'' f'' g'' a'' b'' a'' g'' } \bar ":..:" % 64
  \oneVoice \stemDown \tuplet 3/2 4 { b''8\downbow a'' g'' f'' g'' a'' b'' a'' g'' f'' g'' a'' } \bar ":..:" \break % 65
  \oneVoice \stemDown f''8\downbow a'' g''^"†" b'' f'' a'' g'' b'' \bar ":..:" % 66
  \oneVoice \stemDown a''8\downbow f'' b''^"†" g'' a'' f'' b'' g'' \bar ":..:" % 67
  \oneVoice \stemDown g''8\downbow a'' f''^"‡" b'' g'' a'' f'' b'' \bar ":..:" % 68
  \oneVoice \stemDown a''8\downbow g'' b''^"‡" f'' a'' g'' b'' f'' \bar ":..:" \break % 69
  \oneVoice \stemDown f''8\downbow g'' a'' b'' f'' g'' a'' b'' \bar ":..:" % 70
  \oneVoice \stemDown b''8\downbow a'' g'' f'' b'' a'' g'' f'' \bar ":|." % 71
  \voiceOne a''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 72
  \voiceOne \mark \markup \small \bold "4th Position · A" b''2^1\downbow c'''4\upbow( b'') \bar ":..:" % 73
  \mark \markup \small \bold "B" b''2 c''' \bar ":..:" % 74
  \mark \markup \small \bold "C" b''8^( c''' b'' c''') b''^( c''' b'' c''') \bar ":..:" \sheetBreak % 75
  \mark \markup \small \bold "D" b''4( c''') b''( c''') \bar ":..:" % 76
  \mark \markup \small \bold "E" b''8 c''' b'' c''' b'' c''' b'' c''' \bar ":..:" \break % 77
  \mark \markup \small \bold "F" b''8^( c''' b'' c''') b''^( c''' b'' c''') \bar ":..:" % 78
  \mark \markup \small \bold "G" b''8^( c''' b'' c''') b''^( c''' b'' c''') \bar ":..:" \sheetBreak % 79
  \mark \markup \small \bold "H" \onString "Lift Fingers" b''8\startTextSpan^( c''' b'' c''') b''^( c''' b'' c''') \bar ":..:" % 80
  \mark \markup \small \bold "I" b''8^( c''' b'' c''') b''^( c''' b'' c''')\stopTextSpan \bar ":|." % 81
  b''2\downbow^\markup \italic "vib." c'''\upbow^\markup \italic "vib." | % 82
  b''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 83
  \oneVoice \stemDown g''8\downbow a'' b'' c''' c''' b'' a'' g'' | % 84
  \oneVoice \stemDown g''8 a'' b'' c''' c''' b'' a''^"*"^( g'') \bar ":..:" % 85
  \oneVoice \stemDown g''8\upbow a'' b'' c''' c''' b'' a'' g'' | % 86
  \oneVoice \stemDown g''8 a'' b'' c''' c''' b'' a''^"*"^( g'') \bar ":..:" \break % 87
  \oneVoice \stemDown \tuplet 3/2 4 { g''8\downbow a'' b'' c''' b'' a'' g'' a'' b'' c''' b'' a'' } \bar ":..:" % 88
  \oneVoice \stemDown \tuplet 3/2 4 { c'''8\downbow b'' a'' g'' a'' b'' c''' b'' a'' g'' a'' b'' } \bar ":..:" \break % 89
  \oneVoice \stemDown g''8\downbow b'' a''^"†" c''' g'' b'' a'' c''' \bar ":..:" % 90
  \oneVoice \stemDown b''8\downbow g'' c'''^"†" a'' b'' g'' c''' a'' \bar ":..:" % 91
  \oneVoice \stemDown a''8\downbow b'' g''^"‡" c''' a'' b'' g'' c''' \bar ":..:" % 92
  \oneVoice \stemDown b''8\downbow a'' c'''^"‡" g'' b'' a'' c''' g'' \bar ":..:" \break % 93
  \oneVoice \stemDown g''8\downbow a'' b'' c''' g'' a'' b'' c''' \bar ":..:" % 94
  \oneVoice \stemDown c'''8\downbow b'' a'' g'' c''' b'' a'' g'' \bar ":|." % 95
  \voiceOne b''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 96
  \voiceOne \mark \markup \small \bold "5th Position · A" c'''2^1\downbow d'''4\upbow( c''') \bar ":..:" % 97
  \mark \markup \small \bold "B" c'''2 d''' \bar ":..:" % 98
  \mark \markup \small \bold "C" c'''8^( d''' c''' d''') c'''^( d''' c''' d''') \bar ":..:" \sheetBreak % 99
  \mark \markup \small \bold "D" c'''4( d''') c'''( d''') \bar ":..:" % 100
  \mark \markup \small \bold "E" c'''8 d''' c''' d''' c''' d''' c''' d''' \bar ":..:" \break % 101
  \mark \markup \small \bold "F" c'''8^( d''' c''' d''') c'''^( d''' c''' d''') \bar ":..:" % 102
  \mark \markup \small \bold "G" c'''8^( d''' c''' d''') c'''^( d''' c''' d''') \bar ":..:" \sheetBreak % 103
  \mark \markup \small \bold "H" \onString "Lift Fingers" c'''8\startTextSpan^( d''' c''' d''') c'''^( d''' c''' d''') \bar ":..:" % 104
  \mark \markup \small \bold "I" c'''8^( d''' c''' d''') c'''^( d''' c''' d''')\stopTextSpan \bar ":|." % 105
  c'''2\downbow^\markup \italic "vib." d'''\upbow^\markup \italic "vib." | % 106
  c'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 107
  \oneVoice \stemDown a''8\downbow b'' c''' d''' d''' c''' b'' a'' | % 108
  \oneVoice \stemDown a''8 b'' c''' d''' d''' c''' b''^"*"^( a'') \bar ":..:" % 109
  \oneVoice \stemDown a''8\upbow b'' c''' d''' d''' c''' b'' a'' | % 110
  \oneVoice \stemDown a''8 b'' c''' d''' d''' c''' b''^"*"^( a'') \bar ":..:" \break % 111
  \oneVoice \stemDown \tuplet 3/2 4 { a''8\downbow b'' c''' d''' c''' b'' a'' b'' c''' d''' c''' b'' } \bar ":..:" % 112
  \oneVoice \stemDown \tuplet 3/2 4 { d'''8\downbow c''' b'' a'' b'' c''' d''' c''' b'' a'' b'' c''' } \bar ":..:" \break % 113
  \oneVoice \stemDown a''8\downbow c''' b''^"†" d''' a'' c''' b'' d''' \bar ":..:" % 114
  \oneVoice \stemDown c'''8\downbow a'' d'''^"†" b'' c''' a'' d''' b'' \bar ":..:" % 115
  \oneVoice \stemDown b''8\downbow c''' a''^"‡" d''' b'' c''' a'' d''' \bar ":..:" % 116
  \oneVoice \stemDown c'''8\downbow b'' d'''^"‡" a'' c''' b'' d''' a'' \bar ":..:" \break % 117
  \oneVoice \stemDown a''8\downbow b'' c''' d''' a'' b'' c''' d''' \bar ":..:" % 118
  \oneVoice \stemDown d'''8\downbow c''' b'' a'' d''' c''' b'' a'' \bar ":|." % 119
  \voiceOne c'''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 120
  \voiceOne \mark \markup \small \bold "6th Position · A" d'''2^1\downbow e'''4\upbow( d''') \bar ":..:" % 121
  \mark \markup \small \bold "B" d'''2 e''' \bar ":..:" % 122
  \mark \markup \small \bold "C" d'''8^( e''' d''' e''') d'''^( e''' d''' e''') \bar ":..:" \sheetBreak % 123
  \mark \markup \small \bold "D" d'''4( e''') d'''( e''') \bar ":..:" % 124
  \mark \markup \small \bold "E" d'''8 e''' d''' e''' d''' e''' d''' e''' \bar ":..:" \break % 125
  \mark \markup \small \bold "F" d'''8^( e''' d''' e''') d'''^( e''' d''' e''') \bar ":..:" % 126
  \mark \markup \small \bold "G" d'''8^( e''' d''' e''') d'''^( e''' d''' e''') \bar ":..:" \sheetBreak % 127
  \mark \markup \small \bold "H" \onString "Lift Fingers" d'''8\startTextSpan^( e''' d''' e''') d'''^( e''' d''' e''') \bar ":..:" % 128
  \mark \markup \small \bold "I" d'''8^( e''' d''' e''') d'''^( e''' d''' e''')\stopTextSpan \bar ":|." % 129
  d'''2\downbow^\markup \italic "vib." e'''\upbow^\markup \italic "vib." | % 130
  d'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 131
  \oneVoice \stemDown b''8\downbow c''' d''' e''' e''' d''' c''' b'' | % 132
  \oneVoice \stemDown b''8 c''' d''' e''' e''' d''' c'''^"*"^( b'') \bar ":..:" % 133
  \oneVoice \stemDown b''8\upbow c''' d''' e''' e''' d''' c''' b'' | % 134
  \oneVoice \stemDown b''8 c''' d''' e''' e''' d''' c'''^"*"^( b'') \bar ":..:" \break % 135
  \oneVoice \stemDown \tuplet 3/2 4 { b''8\downbow c''' d''' e''' d''' c''' b'' c''' d''' e''' d''' c''' } \bar ":..:" % 136
  \oneVoice \stemDown \tuplet 3/2 4 { e'''8\downbow d''' c''' b'' c''' d''' e''' d''' c''' b'' c''' d''' } \bar ":..:" \break % 137
  \oneVoice \stemDown b''8\downbow d''' c'''^"†" e''' b'' d''' c''' e''' \bar ":..:" % 138
  \oneVoice \stemDown d'''8\downbow b'' e'''^"†" c''' d''' b'' e''' c''' \bar ":..:" % 139
  \oneVoice \stemDown c'''8\downbow d''' b''^"‡" e''' c''' d''' b'' e''' \bar ":..:" % 140
  \oneVoice \stemDown d'''8\downbow c''' e'''^"‡" b'' d''' c''' e''' b'' \bar ":..:" \break % 141
  \oneVoice \stemDown b''8\downbow c''' d''' e''' b'' c''' d''' e''' \bar ":..:" % 142
  \oneVoice \stemDown e'''8\downbow d''' c''' b'' e''' d''' c''' b'' \bar ":|." % 143
  \voiceOne d'''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 144
  \voiceOne \mark \markup \small \bold "7th Position · A" e'''2^1\downbow f'''4\upbow( e''') \bar ":..:" % 145
  \mark \markup \small \bold "B" e'''2 f''' \bar ":..:" % 146
  \mark \markup \small \bold "C" e'''8^( f''' e''' f''') e'''^( f''' e''' f''') \bar ":..:" \sheetBreak % 147
  \mark \markup \small \bold "D" e'''4( f''') e'''( f''') \bar ":..:" % 148
  \mark \markup \small \bold "E" e'''8 f''' e''' f''' e''' f''' e''' f''' \bar ":..:" \break % 149
  \mark \markup \small \bold "F" e'''8^( f''' e''' f''') e'''^( f''' e''' f''') \bar ":..:" % 150
  \mark \markup \small \bold "G" e'''8^( f''' e''' f''') e'''^( f''' e''' f''') \bar ":..:" \sheetBreak % 151
  \mark \markup \small \bold "H" \onString "Lift Fingers" e'''8\startTextSpan^( f''' e''' f''') e'''^( f''' e''' f''') \bar ":..:" % 152
  \mark \markup \small \bold "I" e'''8^( f''' e''' f''') e'''^( f''' e''' f''')\stopTextSpan \bar ":|." % 153
  e'''2\downbow^\markup \italic "vib." f'''\upbow^\markup \italic "vib." | % 154
  e'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 155
  \oneVoice \stemDown c'''8\downbow d''' e''' f''' f''' e''' d''' c''' | % 156
  \oneVoice \stemDown c'''8 d''' e''' f''' f''' e''' d'''^"*"^( c''') \bar ":..:" % 157
  \oneVoice \stemDown c'''8\upbow d''' e''' f''' f''' e''' d''' c''' | % 158
  \oneVoice \stemDown c'''8 d''' e''' f''' f''' e''' d'''^"*"^( c''') \bar ":..:" \break % 159
  \oneVoice \stemDown \tuplet 3/2 4 { c'''8\downbow d''' e''' f''' e''' d''' c''' d''' e''' f''' e''' d''' } \bar ":..:" % 160
  \oneVoice \stemDown \tuplet 3/2 4 { f'''8\downbow e''' d''' c''' d''' e''' f''' e''' d''' c''' d''' e''' } \bar ":..:" \break % 161
  \oneVoice \stemDown c'''8\downbow e''' d'''^"†" f''' c''' e''' d''' f''' \bar ":..:" % 162
  \oneVoice \stemDown e'''8\downbow c''' f'''^"†" d''' e''' c''' f''' d''' \bar ":..:" % 163
  \oneVoice \stemDown d'''8\downbow e''' c'''^"‡" f''' d''' e''' c''' f''' \bar ":..:" % 164
  \oneVoice \stemDown e'''8\downbow d''' f'''^"‡" c''' e''' d''' f''' c''' \bar ":..:" \break % 165
  \oneVoice \stemDown c'''8\downbow d''' e''' f''' c''' d''' e''' f''' \bar ":..:" % 166
  \oneVoice \stemDown f'''8\downbow e''' d''' c''' f''' e''' d''' c''' \bar ":|." % 167
  \voiceOne e'''1^\markup \italic "vib." \bar "|." % 168
}

"violin-43-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  \bar ".|:"
  d''4_3( e'') e''2 \bar ":..:" % 1
  d''8_( e'' d'' e'') d''_( e'' d'' e'') \bar ":..:" % 2
  d''2 e'' \bar ":..:" \sheetBreak % 3
  d''8 e'' d'' e'' d'' e'' d'' e'' \bar ":..:" % 4
  d''4( e'') d''( e'') \bar ":..:" \break % 5
  d''8_( e'' d'' e'') d''_( e'' d'' e'') \bar ":..:" % 6
  e''8_( d'' e'' d'') e''_( d'' e'' d'') \bar ":..:" \sheetBreak % 7
  d''8_( e'' d'' e'') d''_( e'' d'' e'') \bar ":..:" % 8
  e''8_( d'' e'' d'') e''_( d'' e'' d'') \bar ":|." % 9
  d''2 e'' | % 10
  d''1 \bar "||" \break \bar ".|:" % 11
  s1 | % 12
  s1 \bar ":..:" % 13
  s1 | % 14
  s1 \bar ":..:" \break % 15
  s1 \bar ":..:" % 16
  s1 \bar ":..:" \break % 17
  s1 \bar ":..:" % 18
  s1 \bar ":..:" % 19
  s1 \bar ":..:" % 20
  s1 \bar ":..:" \break % 21
  s1 \bar ":..:" % 22
  s1 \bar ":|." % 23
  d''1 \bar "||" \pageBreak \bar ".|:" % 24
  e''4_3( f'') f''2 \bar ":..:" % 25
  e''8_( f'' e'' f'') e''_( f'' e'' f'') \bar ":..:" % 26
  e''2 f'' \bar ":..:" \sheetBreak % 27
  e''8 f'' e'' f'' e'' f'' e'' f'' \bar ":..:" % 28
  e''4( f'') e''( f'') \bar ":..:" \break % 29
  e''8_( f'' e'' f'') e''_( f'' e'' f'') \bar ":..:" % 30
  f''8_( e'' f'' e'') f''_( e'' f'' e'') \bar ":..:" \sheetBreak % 31
  e''8_( f'' e'' f'') e''_( f'' e'' f'') \bar ":..:" % 32
  f''8_( e'' f'' e'') f''_( e'' f'' e'') \bar ":|." % 33
  e''2 f'' | % 34
  e''1 \bar "||" \break \bar ".|:" % 35
  s1 | % 36
  s1 \bar ":..:" % 37
  s1 | % 38
  s1 \bar ":..:" \break % 39
  s1 \bar ":..:" % 40
  s1 \bar ":..:" \break % 41
  s1 \bar ":..:" % 42
  s1 \bar ":..:" % 43
  s1 \bar ":..:" % 44
  s1 \bar ":..:" \break % 45
  s1 \bar ":..:" % 46
  s1 \bar ":|." % 47
  e''1 \bar "||" \break \sheetPage \bar ".|:" % 48
  f''4_3( g'') g''2 \bar ":..:" % 49
  f''8_( g'' f'' g'') f''_( g'' f'' g'') \bar ":..:" % 50
  f''2 g'' \bar ":..:" \sheetBreak % 51
  f''8 g'' f'' g'' f'' g'' f'' g'' \bar ":..:" % 52
  f''4( g'') f''( g'') \bar ":..:" \break % 53
  f''8_( g'' f'' g'') f''_( g'' f'' g'') \bar ":..:" % 54
  g''8_( f'' g'' f'') g''_( f'' g'' f'') \bar ":..:" \sheetBreak % 55
  f''8_( g'' f'' g'') f''_( g'' f'' g'') \bar ":..:" % 56
  g''8_( f'' g'' f'') g''_( f'' g'' f'') \bar ":|." % 57
  f''2 g'' | % 58
  f''1 \bar "||" \break \bar ".|:" % 59
  s1 | % 60
  s1 \bar ":..:" % 61
  s1 | % 62
  s1 \bar ":..:" \break % 63
  s1 \bar ":..:" % 64
  s1 \bar ":..:" \break % 65
  s1 \bar ":..:" % 66
  s1 \bar ":..:" % 67
  s1 \bar ":..:" % 68
  s1 \bar ":..:" \break % 69
  s1 \bar ":..:" % 70
  s1 \bar ":|." % 71
  f''1 \bar "||" \pageBreak \bar ".|:" % 72
  g''4_3( a'') a''2 \bar ":..:" % 73
  g''8_( a'' g'' a'') g''_( a'' g'' a'') \bar ":..:" % 74
  g''2 a'' \bar ":..:" \sheetBreak % 75
  g''8 a'' g'' a'' g'' a'' g'' a'' \bar ":..:" % 76
  g''4( a'') g''( a'') \bar ":..:" \break % 77
  g''8_( a'' g'' a'') g''_( a'' g'' a'') \bar ":..:" % 78
  a''8_( g'' a'' g'') a''_( g'' a'' g'') \bar ":..:" \sheetBreak % 79
  g''8_( a'' g'' a'') g''_( a'' g'' a'') \bar ":..:" % 80
  a''8_( g'' a'' g'') a''_( g'' a'' g'') \bar ":|." % 81
  g''2 a'' | % 82
  g''1 \bar "||" \break \bar ".|:" % 83
  s1 | % 84
  s1 \bar ":..:" % 85
  s1 | % 86
  s1 \bar ":..:" \break % 87
  s1 \bar ":..:" % 88
  s1 \bar ":..:" \break % 89
  s1 \bar ":..:" % 90
  s1 \bar ":..:" % 91
  s1 \bar ":..:" % 92
  s1 \bar ":..:" \break % 93
  s1 \bar ":..:" % 94
  s1 \bar ":|." % 95
  g''1 \bar "||" \break \sheetPage \bar ".|:" % 96
  a''4_3( b'') b''2 \bar ":..:" % 97
  a''8_( b'' a'' b'') a''_( b'' a'' b'') \bar ":..:" % 98
  a''2 b'' \bar ":..:" \sheetBreak % 99
  a''8 b'' a'' b'' a'' b'' a'' b'' \bar ":..:" % 100
  a''4( b'') a''( b'') \bar ":..:" \break % 101
  a''8_( b'' a'' b'') a''_( b'' a'' b'') \bar ":..:" % 102
  b''8_( a'' b'' a'') b''_( a'' b'' a'') \bar ":..:" \sheetBreak % 103
  a''8_( b'' a'' b'') a''_( b'' a'' b'') \bar ":..:" % 104
  b''8_( a'' b'' a'') b''_( a'' b'' a'') \bar ":|." % 105
  a''2 b'' | % 106
  a''1 \bar "||" \break \bar ".|:" % 107
  s1 | % 108
  s1 \bar ":..:" % 109
  s1 | % 110
  s1 \bar ":..:" \break % 111
  s1 \bar ":..:" % 112
  s1 \bar ":..:" \break % 113
  s1 \bar ":..:" % 114
  s1 \bar ":..:" % 115
  s1 \bar ":..:" % 116
  s1 \bar ":..:" \break % 117
  s1 \bar ":..:" % 118
  s1 \bar ":|." % 119
  a''1 \bar "||" \pageBreak \bar ".|:" % 120
  b''4_3( c''') c'''2 \bar ":..:" % 121
  b''8_( c''' b'' c''') b''_( c''' b'' c''') \bar ":..:" % 122
  b''2 c''' \bar ":..:" \sheetBreak % 123
  b''8 c''' b'' c''' b'' c''' b'' c''' \bar ":..:" % 124
  b''4( c''') b''( c''') \bar ":..:" \break % 125
  b''8_( c''' b'' c''') b''_( c''' b'' c''') \bar ":..:" % 126
  c'''8_( b'' c''' b'') c'''_( b'' c''' b'') \bar ":..:" \sheetBreak % 127
  b''8_( c''' b'' c''') b''_( c''' b'' c''') \bar ":..:" % 128
  c'''8_( b'' c''' b'') c'''_( b'' c''' b'') \bar ":|." % 129
  b''2 c''' | % 130
  b''1 \bar "||" \break \bar ".|:" % 131
  s1 | % 132
  s1 \bar ":..:" % 133
  s1 | % 134
  s1 \bar ":..:" \break % 135
  s1 \bar ":..:" % 136
  s1 \bar ":..:" \break % 137
  s1 \bar ":..:" % 138
  s1 \bar ":..:" % 139
  s1 \bar ":..:" % 140
  s1 \bar ":..:" \break % 141
  s1 \bar ":..:" % 142
  s1 \bar ":|." % 143
  b''1 \bar "||" \break \sheetPage \bar ".|:" % 144
  c'''4_3( d''') d'''2 \bar ":..:" % 145
  c'''8_( d''' c''' d''') c'''_( d''' c''' d''') \bar ":..:" % 146
  c'''2 d''' \bar ":..:" \sheetBreak % 147
  c'''8 d''' c''' d''' c''' d''' c''' d''' \bar ":..:" % 148
  c'''4( d''') c'''( d''') \bar ":..:" \break % 149
  c'''8_( d''' c''' d''') c'''_( d''' c''' d''') \bar ":..:" % 150
  d'''8_( c''' d''' c''') d'''_( c''' d''' c''') \bar ":..:" \sheetBreak % 151
  c'''8_( d''' c''' d''') c'''_( d''' c''' d''') \bar ":..:" % 152
  d'''8_( c''' d''' c''') d'''_( c''' d''' c''') \bar ":|." % 153
  c'''2 d''' | % 154
  c'''1 \bar "||" \break \bar ".|:" % 155
  s1 | % 156
  s1 \bar ":..:" % 157
  s1 | % 158
  s1 \bar ":..:" \break % 159
  s1 \bar ":..:" % 160
  s1 \bar ":..:" \break % 161
  s1 \bar ":..:" % 162
  s1 \bar ":..:" % 163
  s1 \bar ":..:" % 164
  s1 \bar ":..:" \break % 165
  s1 \bar ":..:" % 166
  s1 \bar ":|." % 167
  c'''1 \bar "|." % 168
}
