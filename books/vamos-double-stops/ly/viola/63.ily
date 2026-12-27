\version "2.24.4"

% Pattern VI, D and A Strings
% Written by generate.py; edit the rules there.

"viola-63" = \absolute {
  \clef alto \key c \major \numericTimeSignature \time 4/4
  \voiceOne
  \bar ".|:"
  \mark \markup \small \bold "1st Position · A" b'2^1\downbow d''4\upbow( b') \bar ":..:" % 1
  \mark \markup \small \bold "B" b'2 d'' \bar ":..:" % 2
  \mark \markup \small \bold "C" b'8^( d'' b' d'') b'^( d'' b' d'') \bar ":..:" \sheetBreak % 3
  \mark \markup \small \bold "D" b'4( d'') b'( d'') \bar ":..:" % 4
  \mark \markup \small \bold "E" b'8 d'' b' d'' b' d'' b' d'' \bar ":..:" \break % 5
  \mark \markup \small \bold "F" b'8^( d'' b' d'') b'^( d'' b' d'') \bar ":..:" % 6
  \mark \markup \small \bold "G" b'8^( d'' b' d'') b'^( d'' b' d'') \bar ":..:" \sheetBreak % 7
  \mark \markup \small \bold "H" \onString "Lift Fingers" b'8\startTextSpan^( d'' b' d'') b'^( d'' b' d'') \bar ":..:" % 8
  \mark \markup \small \bold "I" b'8^( d'' b' d'') b'^( d'' b' d'')\stopTextSpan \bar ":|." % 9
  b'2\downbow^\markup \italic "vib." d''\upbow^\markup \italic "vib." | % 10
  b'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 11
  \oneVoice \stemDown f'8\downbow a' b' d'' d'' b' a' f' | % 12
  \oneVoice \stemDown f'8 a' b' d'' d'' b' a'^"*"^( f') \bar ":..:" % 13
  \oneVoice \stemDown f'8\upbow a' b' d'' d'' b' a' f' | % 14
  \oneVoice \stemDown f'8 a' b' d'' d'' b' a'^"*"^( f') \bar ":..:" \break % 15
  \oneVoice \stemDown \tuplet 3/2 4 { f'8\downbow a' b' d'' b' a' f' a' b' d'' b' a' } \bar ":..:" % 16
  \oneVoice \stemDown \tuplet 3/2 4 { d''8\downbow b' a' f' a' b' d'' b' a' f' a' b' } \bar ":..:" \break % 17
  \oneVoice \stemDown f'8\downbow b' a'^"†" d'' f' b' a' d'' \bar ":..:" % 18
  \oneVoice \stemDown b'8\downbow f' d''^"†" a' b' f' d'' a' \bar ":..:" % 19
  \oneVoice \stemDown a'8\downbow b' f'^"‡" d'' a' b' f' d'' \bar ":..:" % 20
  \oneVoice \stemDown b'8\downbow a' d''^"‡" f' b' a' d'' f' \bar ":..:" \break % 21
  \oneVoice \stemDown f'8\downbow a' b' d'' f' a' b' d'' \bar ":..:" % 22
  \oneVoice \stemDown d''8\downbow b' a' f' d'' b' a' f' \bar ":|." % 23
  \voiceOne b'1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 24
  \voiceOne \mark \markup \small \bold "2nd Position · A" c''2^1\downbow e''4\upbow( c'') \bar ":..:" % 25
  \mark \markup \small \bold "B" c''2 e'' \bar ":..:" % 26
  \mark \markup \small \bold "C" c''8^( e'' c'' e'') c''^( e'' c'' e'') \bar ":..:" \sheetBreak % 27
  \mark \markup \small \bold "D" c''4( e'') c''( e'') \bar ":..:" % 28
  \mark \markup \small \bold "E" c''8 e'' c'' e'' c'' e'' c'' e'' \bar ":..:" \break % 29
  \mark \markup \small \bold "F" c''8^( e'' c'' e'') c''^( e'' c'' e'') \bar ":..:" % 30
  \mark \markup \small \bold "G" c''8^( e'' c'' e'') c''^( e'' c'' e'') \bar ":..:" \sheetBreak % 31
  \mark \markup \small \bold "H" \onString "Lift Fingers" c''8\startTextSpan^( e'' c'' e'') c''^( e'' c'' e'') \bar ":..:" % 32
  \mark \markup \small \bold "I" c''8^( e'' c'' e'') c''^( e'' c'' e'')\stopTextSpan \bar ":|." % 33
  c''2\downbow^\markup \italic "vib." e''\upbow^\markup \italic "vib." | % 34
  c''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 35
  \oneVoice \stemDown g'8\downbow b' c'' e'' e'' c'' b' g' | % 36
  \oneVoice \stemDown g'8 b' c'' e'' e'' c'' b'^"*"^( g') \bar ":..:" % 37
  \oneVoice \stemDown g'8\upbow b' c'' e'' e'' c'' b' g' | % 38
  \oneVoice \stemDown g'8 b' c'' e'' e'' c'' b'^"*"^( g') \bar ":..:" \break % 39
  \oneVoice \stemDown \tuplet 3/2 4 { g'8\downbow b' c'' e'' c'' b' g' b' c'' e'' c'' b' } \bar ":..:" % 40
  \oneVoice \stemDown \tuplet 3/2 4 { e''8\downbow c'' b' g' b' c'' e'' c'' b' g' b' c'' } \bar ":..:" \break % 41
  \oneVoice \stemDown g'8\downbow c'' b'^"†" e'' g' c'' b' e'' \bar ":..:" % 42
  \oneVoice \stemDown c''8\downbow g' e''^"†" b' c'' g' e'' b' \bar ":..:" % 43
  \oneVoice \stemDown b'8\downbow c'' g'^"‡" e'' b' c'' g' e'' \bar ":..:" % 44
  \oneVoice \stemDown c''8\downbow b' e''^"‡" g' c'' b' e'' g' \bar ":..:" \break % 45
  \oneVoice \stemDown g'8\downbow b' c'' e'' g' b' c'' e'' \bar ":..:" % 46
  \oneVoice \stemDown e''8\downbow c'' b' g' e'' c'' b' g' \bar ":|." % 47
  \voiceOne c''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 48
  \voiceOne \mark \markup \small \bold "3rd Position · A" d''2^1\downbow f''4\upbow( d'') \bar ":..:" % 49
  \mark \markup \small \bold "B" d''2 f'' \bar ":..:" % 50
  \mark \markup \small \bold "C" d''8^( f'' d'' f'') d''^( f'' d'' f'') \bar ":..:" \sheetBreak % 51
  \mark \markup \small \bold "D" d''4( f'') d''( f'') \bar ":..:" % 52
  \mark \markup \small \bold "E" d''8 f'' d'' f'' d'' f'' d'' f'' \bar ":..:" \break % 53
  \mark \markup \small \bold "F" d''8^( f'' d'' f'') d''^( f'' d'' f'') \bar ":..:" % 54
  \mark \markup \small \bold "G" d''8^( f'' d'' f'') d''^( f'' d'' f'') \bar ":..:" \sheetBreak % 55
  \mark \markup \small \bold "H" \onString "Lift Fingers" d''8\startTextSpan^( f'' d'' f'') d''^( f'' d'' f'') \bar ":..:" % 56
  \mark \markup \small \bold "I" d''8^( f'' d'' f'') d''^( f'' d'' f'')\stopTextSpan \bar ":|." % 57
  d''2\downbow^\markup \italic "vib." f''\upbow^\markup \italic "vib." | % 58
  d''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 59
  \oneVoice \stemDown a'8\downbow c'' d'' f'' f'' d'' c'' a' | % 60
  \oneVoice \stemDown a'8 c'' d'' f'' f'' d'' c''^"*"^( a') \bar ":..:" % 61
  \oneVoice \stemDown a'8\upbow c'' d'' f'' f'' d'' c'' a' | % 62
  \oneVoice \stemDown a'8 c'' d'' f'' f'' d'' c''^"*"^( a') \bar ":..:" \break % 63
  \oneVoice \stemDown \tuplet 3/2 4 { a'8\downbow c'' d'' f'' d'' c'' a' c'' d'' f'' d'' c'' } \bar ":..:" % 64
  \oneVoice \stemDown \tuplet 3/2 4 { f''8\downbow d'' c'' a' c'' d'' f'' d'' c'' a' c'' d'' } \bar ":..:" \break % 65
  \oneVoice \stemDown a'8\downbow d'' c''^"†" f'' a' d'' c'' f'' \bar ":..:" % 66
  \oneVoice \stemDown d''8\downbow a' f''^"†" c'' d'' a' f'' c'' \bar ":..:" % 67
  \oneVoice \stemDown c''8\downbow d'' a'^"‡" f'' c'' d'' a' f'' \bar ":..:" % 68
  \oneVoice \stemDown d''8\downbow c'' f''^"‡" a' d'' c'' f'' a' \bar ":..:" \break % 69
  \oneVoice \stemDown a'8\downbow c'' d'' f'' a' c'' d'' f'' \bar ":..:" % 70
  \oneVoice \stemDown f''8\downbow d'' c'' a' f'' d'' c'' a' \bar ":|." % 71
  \voiceOne d''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 72
  \voiceOne \mark \markup \small \bold "4th Position · A" e''2^1\downbow g''4\upbow( e'') \bar ":..:" % 73
  \mark \markup \small \bold "B" e''2 g'' \bar ":..:" % 74
  \mark \markup \small \bold "C" e''8^( g'' e'' g'') e''^( g'' e'' g'') \bar ":..:" \sheetBreak % 75
  \mark \markup \small \bold "D" e''4( g'') e''( g'') \bar ":..:" % 76
  \mark \markup \small \bold "E" e''8 g'' e'' g'' e'' g'' e'' g'' \bar ":..:" \break % 77
  \mark \markup \small \bold "F" e''8^( g'' e'' g'') e''^( g'' e'' g'') \bar ":..:" % 78
  \mark \markup \small \bold "G" e''8^( g'' e'' g'') e''^( g'' e'' g'') \bar ":..:" \sheetBreak % 79
  \mark \markup \small \bold "H" \onString "Lift Fingers" e''8\startTextSpan^( g'' e'' g'') e''^( g'' e'' g'') \bar ":..:" % 80
  \mark \markup \small \bold "I" e''8^( g'' e'' g'') e''^( g'' e'' g'')\stopTextSpan \bar ":|." % 81
  e''2\downbow^\markup \italic "vib." g''\upbow^\markup \italic "vib." | % 82
  e''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 83
  \oneVoice \stemDown b'8\downbow d'' e'' g'' g'' e'' d'' b' | % 84
  \oneVoice \stemDown b'8 d'' e'' g'' g'' e'' d''^"*"^( b') \bar ":..:" % 85
  \oneVoice \stemDown b'8\upbow d'' e'' g'' g'' e'' d'' b' | % 86
  \oneVoice \stemDown b'8 d'' e'' g'' g'' e'' d''^"*"^( b') \bar ":..:" \break % 87
  \oneVoice \stemDown \tuplet 3/2 4 { b'8\downbow d'' e'' g'' e'' d'' b' d'' e'' g'' e'' d'' } \bar ":..:" % 88
  \oneVoice \stemDown \tuplet 3/2 4 { g''8\downbow e'' d'' b' d'' e'' g'' e'' d'' b' d'' e'' } \bar ":..:" \break % 89
  \oneVoice \stemDown b'8\downbow e'' d''^"†" g'' b' e'' d'' g'' \bar ":..:" % 90
  \oneVoice \stemDown e''8\downbow b' g''^"†" d'' e'' b' g'' d'' \bar ":..:" % 91
  \oneVoice \stemDown d''8\downbow e'' b'^"‡" g'' d'' e'' b' g'' \bar ":..:" % 92
  \oneVoice \stemDown e''8\downbow d'' g''^"‡" b' e'' d'' g'' b' \bar ":..:" \break % 93
  \oneVoice \stemDown b'8\downbow d'' e'' g'' b' d'' e'' g'' \bar ":..:" % 94
  \oneVoice \stemDown g''8\downbow e'' d'' b' g'' e'' d'' b' \bar ":|." % 95
  \voiceOne e''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 96
  \voiceOne \clef treble \mark \markup \small \bold "5th Position · A" f''2^1\downbow a''4\upbow( f'') \bar ":..:" % 97
  \mark \markup \small \bold "B" f''2 a'' \bar ":..:" % 98
  \mark \markup \small \bold "C" f''8^( a'' f'' a'') f''^( a'' f'' a'') \bar ":..:" \sheetBreak % 99
  \mark \markup \small \bold "D" f''4( a'') f''( a'') \bar ":..:" % 100
  \mark \markup \small \bold "E" f''8 a'' f'' a'' f'' a'' f'' a'' \bar ":..:" \break % 101
  \mark \markup \small \bold "F" f''8^( a'' f'' a'') f''^( a'' f'' a'') \bar ":..:" % 102
  \mark \markup \small \bold "G" f''8^( a'' f'' a'') f''^( a'' f'' a'') \bar ":..:" \sheetBreak % 103
  \mark \markup \small \bold "H" \onString "Lift Fingers" f''8\startTextSpan^( a'' f'' a'') f''^( a'' f'' a'') \bar ":..:" % 104
  \mark \markup \small \bold "I" f''8^( a'' f'' a'') f''^( a'' f'' a'')\stopTextSpan \bar ":|." % 105
  f''2\downbow^\markup \italic "vib." a''\upbow^\markup \italic "vib." | % 106
  f''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 107
  \oneVoice \stemDown c''8\downbow e'' f'' a'' a'' f'' e'' c'' | % 108
  \oneVoice \stemDown c''8 e'' f'' a'' a'' f'' e''^"*"^( c'') \bar ":..:" % 109
  \oneVoice \stemDown c''8\upbow e'' f'' a'' a'' f'' e'' c'' | % 110
  \oneVoice \stemDown c''8 e'' f'' a'' a'' f'' e''^"*"^( c'') \bar ":..:" \break % 111
  \oneVoice \stemDown \tuplet 3/2 4 { c''8\downbow e'' f'' a'' f'' e'' c'' e'' f'' a'' f'' e'' } \bar ":..:" % 112
  \oneVoice \stemDown \tuplet 3/2 4 { a''8\downbow f'' e'' c'' e'' f'' a'' f'' e'' c'' e'' f'' } \bar ":..:" \break % 113
  \oneVoice \stemDown c''8\downbow f'' e''^"†" a'' c'' f'' e'' a'' \bar ":..:" % 114
  \oneVoice \stemDown f''8\downbow c'' a''^"†" e'' f'' c'' a'' e'' \bar ":..:" % 115
  \oneVoice \stemDown e''8\downbow f'' c''^"‡" a'' e'' f'' c'' a'' \bar ":..:" % 116
  \oneVoice \stemDown f''8\downbow e'' a''^"‡" c'' f'' e'' a'' c'' \bar ":..:" \break % 117
  \oneVoice \stemDown c''8\downbow e'' f'' a'' c'' e'' f'' a'' \bar ":..:" % 118
  \oneVoice \stemDown a''8\downbow f'' e'' c'' a'' f'' e'' c'' \bar ":|." % 119
  \voiceOne f''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 120
  \voiceOne \mark \markup \small \bold "6th Position · A" g''2^1\downbow b''4\upbow( g'') \bar ":..:" % 121
  \mark \markup \small \bold "B" g''2 b'' \bar ":..:" % 122
  \mark \markup \small \bold "C" g''8^( b'' g'' b'') g''^( b'' g'' b'') \bar ":..:" \sheetBreak % 123
  \mark \markup \small \bold "D" g''4( b'') g''( b'') \bar ":..:" % 124
  \mark \markup \small \bold "E" g''8 b'' g'' b'' g'' b'' g'' b'' \bar ":..:" \break % 125
  \mark \markup \small \bold "F" g''8^( b'' g'' b'') g''^( b'' g'' b'') \bar ":..:" % 126
  \mark \markup \small \bold "G" g''8^( b'' g'' b'') g''^( b'' g'' b'') \bar ":..:" \sheetBreak % 127
  \mark \markup \small \bold "H" \onString "Lift Fingers" g''8\startTextSpan^( b'' g'' b'') g''^( b'' g'' b'') \bar ":..:" % 128
  \mark \markup \small \bold "I" g''8^( b'' g'' b'') g''^( b'' g'' b'')\stopTextSpan \bar ":|." % 129
  g''2\downbow^\markup \italic "vib." b''\upbow^\markup \italic "vib." | % 130
  g''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 131
  \oneVoice \stemDown d''8\downbow f'' g'' b'' b'' g'' f'' d'' | % 132
  \oneVoice \stemDown d''8 f'' g'' b'' b'' g'' f''^"*"^( d'') \bar ":..:" % 133
  \oneVoice \stemDown d''8\upbow f'' g'' b'' b'' g'' f'' d'' | % 134
  \oneVoice \stemDown d''8 f'' g'' b'' b'' g'' f''^"*"^( d'') \bar ":..:" \break % 135
  \oneVoice \stemDown \tuplet 3/2 4 { d''8\downbow f'' g'' b'' g'' f'' d'' f'' g'' b'' g'' f'' } \bar ":..:" % 136
  \oneVoice \stemDown \tuplet 3/2 4 { b''8\downbow g'' f'' d'' f'' g'' b'' g'' f'' d'' f'' g'' } \bar ":..:" \break % 137
  \oneVoice \stemDown d''8\downbow g'' f''^"†" b'' d'' g'' f'' b'' \bar ":..:" % 138
  \oneVoice \stemDown g''8\downbow d'' b''^"†" f'' g'' d'' b'' f'' \bar ":..:" % 139
  \oneVoice \stemDown f''8\downbow g'' d''^"‡" b'' f'' g'' d'' b'' \bar ":..:" % 140
  \oneVoice \stemDown g''8\downbow f'' b''^"‡" d'' g'' f'' b'' d'' \bar ":..:" \break % 141
  \oneVoice \stemDown d''8\downbow f'' g'' b'' d'' f'' g'' b'' \bar ":..:" % 142
  \oneVoice \stemDown b''8\downbow g'' f'' d'' b'' g'' f'' d'' \bar ":|." % 143
  \voiceOne g''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 144
  \voiceOne \mark \markup \small \bold "7th Position · A" a''2^1\downbow c'''4\upbow( a'') \bar ":..:" % 145
  \mark \markup \small \bold "B" a''2 c''' \bar ":..:" % 146
  \mark \markup \small \bold "C" a''8^( c''' a'' c''') a''^( c''' a'' c''') \bar ":..:" \sheetBreak % 147
  \mark \markup \small \bold "D" a''4( c''') a''( c''') \bar ":..:" % 148
  \mark \markup \small \bold "E" a''8 c''' a'' c''' a'' c''' a'' c''' \bar ":..:" \break % 149
  \mark \markup \small \bold "F" a''8^( c''' a'' c''') a''^( c''' a'' c''') \bar ":..:" % 150
  \mark \markup \small \bold "G" a''8^( c''' a'' c''') a''^( c''' a'' c''') \bar ":..:" \sheetBreak % 151
  \mark \markup \small \bold "H" \onString "Lift Fingers" a''8\startTextSpan^( c''' a'' c''') a''^( c''' a'' c''') \bar ":..:" % 152
  \mark \markup \small \bold "I" a''8^( c''' a'' c''') a''^( c''' a'' c''')\stopTextSpan \bar ":|." % 153
  a''2\downbow^\markup \italic "vib." c'''\upbow^\markup \italic "vib." | % 154
  a''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 155
  \oneVoice \stemDown e''8\downbow g'' a'' c''' c''' a'' g'' e'' | % 156
  \oneVoice \stemDown e''8 g'' a'' c''' c''' a'' g''^"*"^( e'') \bar ":..:" % 157
  \oneVoice \stemDown e''8\upbow g'' a'' c''' c''' a'' g'' e'' | % 158
  \oneVoice \stemDown e''8 g'' a'' c''' c''' a'' g''^"*"^( e'') \bar ":..:" \break % 159
  \oneVoice \stemDown \tuplet 3/2 4 { e''8\downbow g'' a'' c''' a'' g'' e'' g'' a'' c''' a'' g'' } \bar ":..:" % 160
  \oneVoice \stemDown \tuplet 3/2 4 { c'''8\downbow a'' g'' e'' g'' a'' c''' a'' g'' e'' g'' a'' } \bar ":..:" \break % 161
  \oneVoice \stemDown e''8\downbow a'' g''^"†" c''' e'' a'' g'' c''' \bar ":..:" % 162
  \oneVoice \stemDown a''8\downbow e'' c'''^"†" g'' a'' e'' c''' g'' \bar ":..:" % 163
  \oneVoice \stemDown g''8\downbow a'' e''^"‡" c''' g'' a'' e'' c''' \bar ":..:" % 164
  \oneVoice \stemDown a''8\downbow g'' c'''^"‡" e'' a'' g'' c''' e'' \bar ":..:" \break % 165
  \oneVoice \stemDown e''8\downbow g'' a'' c''' e'' g'' a'' c''' \bar ":..:" % 166
  \oneVoice \stemDown c'''8\downbow a'' g'' e'' c''' a'' g'' e'' \bar ":|." % 167
  \voiceOne a''1^\markup \italic "vib." \bar "|." % 168
}

"viola-63-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  \bar ".|:"
  f'4_2( a') a'2 \bar ":..:" % 1
  f'8_( a' f' a') f'_( a' f' a') \bar ":..:" % 2
  f'2 a' \bar ":..:" \sheetBreak % 3
  f'8 a' f' a' f' a' f' a' \bar ":..:" % 4
  f'4( a') f'( a') \bar ":..:" \break % 5
  f'8_( a' f' a') f'_( a' f' a') \bar ":..:" % 6
  a'8_( f' a' f') a'_( f' a' f') \bar ":..:" \sheetBreak % 7
  f'8_( a' f' a') f'_( a' f' a') \bar ":..:" % 8
  a'8_( f' a' f') a'_( f' a' f') \bar ":|." % 9
  f'2 a' | % 10
  f'1 \bar "||" \break \bar ".|:" % 11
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
  f'1 \bar "||" \pageBreak \bar ".|:" % 24
  g'4_2( b') b'2 \bar ":..:" % 25
  g'8_( b' g' b') g'_( b' g' b') \bar ":..:" % 26
  g'2 b' \bar ":..:" \sheetBreak % 27
  g'8 b' g' b' g' b' g' b' \bar ":..:" % 28
  g'4( b') g'( b') \bar ":..:" \break % 29
  g'8_( b' g' b') g'_( b' g' b') \bar ":..:" % 30
  b'8_( g' b' g') b'_( g' b' g') \bar ":..:" \sheetBreak % 31
  g'8_( b' g' b') g'_( b' g' b') \bar ":..:" % 32
  b'8_( g' b' g') b'_( g' b' g') \bar ":|." % 33
  g'2 b' | % 34
  g'1 \bar "||" \break \bar ".|:" % 35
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
  g'1 \bar "||" \break \sheetPage \bar ".|:" % 48
  a'4_2( c'') c''2 \bar ":..:" % 49
  a'8_( c'' a' c'') a'_( c'' a' c'') \bar ":..:" % 50
  a'2 c'' \bar ":..:" \sheetBreak % 51
  a'8 c'' a' c'' a' c'' a' c'' \bar ":..:" % 52
  a'4( c'') a'( c'') \bar ":..:" \break % 53
  a'8_( c'' a' c'') a'_( c'' a' c'') \bar ":..:" % 54
  c''8_( a' c'' a') c''_( a' c'' a') \bar ":..:" \sheetBreak % 55
  a'8_( c'' a' c'') a'_( c'' a' c'') \bar ":..:" % 56
  c''8_( a' c'' a') c''_( a' c'' a') \bar ":|." % 57
  a'2 c'' | % 58
  a'1 \bar "||" \break \bar ".|:" % 59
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
  a'1 \bar "||" \pageBreak \bar ".|:" % 72
  b'4_2( d'') d''2 \bar ":..:" % 73
  b'8_( d'' b' d'') b'_( d'' b' d'') \bar ":..:" % 74
  b'2 d'' \bar ":..:" \sheetBreak % 75
  b'8 d'' b' d'' b' d'' b' d'' \bar ":..:" % 76
  b'4( d'') b'( d'') \bar ":..:" \break % 77
  b'8_( d'' b' d'') b'_( d'' b' d'') \bar ":..:" % 78
  d''8_( b' d'' b') d''_( b' d'' b') \bar ":..:" \sheetBreak % 79
  b'8_( d'' b' d'') b'_( d'' b' d'') \bar ":..:" % 80
  d''8_( b' d'' b') d''_( b' d'' b') \bar ":|." % 81
  b'2 d'' | % 82
  b'1 \bar "||" \break \bar ".|:" % 83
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
  b'1 \bar "||" \break \sheetPage \bar ".|:" % 96
  c''4_2( e'') e''2 \bar ":..:" % 97
  c''8_( e'' c'' e'') c''_( e'' c'' e'') \bar ":..:" % 98
  c''2 e'' \bar ":..:" \sheetBreak % 99
  c''8 e'' c'' e'' c'' e'' c'' e'' \bar ":..:" % 100
  c''4( e'') c''( e'') \bar ":..:" \break % 101
  c''8_( e'' c'' e'') c''_( e'' c'' e'') \bar ":..:" % 102
  e''8_( c'' e'' c'') e''_( c'' e'' c'') \bar ":..:" \sheetBreak % 103
  c''8_( e'' c'' e'') c''_( e'' c'' e'') \bar ":..:" % 104
  e''8_( c'' e'' c'') e''_( c'' e'' c'') \bar ":|." % 105
  c''2 e'' | % 106
  c''1 \bar "||" \break \bar ".|:" % 107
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
  c''1 \bar "||" \pageBreak \bar ".|:" % 120
  d''4_2( f'') f''2 \bar ":..:" % 121
  d''8_( f'' d'' f'') d''_( f'' d'' f'') \bar ":..:" % 122
  d''2 f'' \bar ":..:" \sheetBreak % 123
  d''8 f'' d'' f'' d'' f'' d'' f'' \bar ":..:" % 124
  d''4( f'') d''( f'') \bar ":..:" \break % 125
  d''8_( f'' d'' f'') d''_( f'' d'' f'') \bar ":..:" % 126
  f''8_( d'' f'' d'') f''_( d'' f'' d'') \bar ":..:" \sheetBreak % 127
  d''8_( f'' d'' f'') d''_( f'' d'' f'') \bar ":..:" % 128
  f''8_( d'' f'' d'') f''_( d'' f'' d'') \bar ":|." % 129
  d''2 f'' | % 130
  d''1 \bar "||" \break \bar ".|:" % 131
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
  d''1 \bar "||" \break \sheetPage \bar ".|:" % 144
  e''4_2( g'') g''2 \bar ":..:" % 145
  e''8_( g'' e'' g'') e''_( g'' e'' g'') \bar ":..:" % 146
  e''2 g'' \bar ":..:" \sheetBreak % 147
  e''8 g'' e'' g'' e'' g'' e'' g'' \bar ":..:" % 148
  e''4( g'') e''( g'') \bar ":..:" \break % 149
  e''8_( g'' e'' g'') e''_( g'' e'' g'') \bar ":..:" % 150
  g''8_( e'' g'' e'') g''_( e'' g'' e'') \bar ":..:" \sheetBreak % 151
  e''8_( g'' e'' g'') e''_( g'' e'' g'') \bar ":..:" % 152
  g''8_( e'' g'' e'') g''_( e'' g'' e'') \bar ":|." % 153
  e''2 g'' | % 154
  e''1 \bar "||" \break \bar ".|:" % 155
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
  e''1 \bar "|." % 168
}
