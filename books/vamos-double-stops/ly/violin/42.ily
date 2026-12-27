\version "2.24.4"

% Pattern IV, G and D Strings
% Written by generate.py; edit the rules there.

"violin-42" = \absolute {
  \clef treble \key c \major \numericTimeSignature \time 4/4
  \voiceOne
  \bar ".|:"
  \mark \markup \small \bold "1st Position · A" e'2^1\downbow f'4\upbow( e') \bar ":..:" % 1
  \mark \markup \small \bold "B" e'2 f' \bar ":..:" % 2
  \mark \markup \small \bold "C" e'8^( f' e' f') e'^( f' e' f') \bar ":..:" \sheetBreak % 3
  \mark \markup \small \bold "D" e'4( f') e'( f') \bar ":..:" % 4
  \mark \markup \small \bold "E" e'8 f' e' f' e' f' e' f' \bar ":..:" \break % 5
  \mark \markup \small \bold "F" e'8^( f' e' f') e'^( f' e' f') \bar ":..:" % 6
  \mark \markup \small \bold "G" e'8^( f' e' f') e'^( f' e' f') \bar ":..:" \sheetBreak % 7
  \mark \markup \small \bold "H" \onString "Lift Fingers" e'8\startTextSpan^( f' e' f') e'^( f' e' f') \bar ":..:" % 8
  \mark \markup \small \bold "I" e'8^( f' e' f') e'^( f' e' f')\stopTextSpan \bar ":|." % 9
  e'2\downbow^\markup \italic "vib." f'\upbow^\markup \italic "vib." | % 10
  e'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 11
  \oneVoice \stemDown c'8\downbow d' e' f' f' e' d' c' | % 12
  \oneVoice \stemDown c'8 d' e' f' f' e' d'^"*"^( c') \bar ":..:" % 13
  \oneVoice \stemDown c'8\upbow d' e' f' f' e' d' c' | % 14
  \oneVoice \stemDown c'8 d' e' f' f' e' d'^"*"^( c') \bar ":..:" \break % 15
  \oneVoice \stemDown \tuplet 3/2 4 { c'8\downbow d' e' f' e' d' c' d' e' f' e' d' } \bar ":..:" % 16
  \oneVoice \stemDown \tuplet 3/2 4 { f'8\downbow e' d' c' d' e' f' e' d' c' d' e' } \bar ":..:" \break % 17
  \oneVoice \stemDown c'8\downbow e' d'^"†" f' c' e' d' f' \bar ":..:" % 18
  \oneVoice \stemDown e'8\downbow c' f'^"†" d' e' c' f' d' \bar ":..:" % 19
  \oneVoice \stemDown d'8\downbow e' c'^"‡" f' d' e' c' f' \bar ":..:" % 20
  \oneVoice \stemDown e'8\downbow d' f'^"‡" c' e' d' f' c' \bar ":..:" \break % 21
  \oneVoice \stemDown c'8\downbow d' e' f' c' d' e' f' \bar ":..:" % 22
  \oneVoice \stemDown f'8\downbow e' d' c' f' e' d' c' \bar ":|." % 23
  \voiceOne e'1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 24
  \voiceOne \mark \markup \small \bold "2nd Position · A" f'2^1\downbow g'4\upbow( f') \bar ":..:" % 25
  \mark \markup \small \bold "B" f'2 g' \bar ":..:" % 26
  \mark \markup \small \bold "C" f'8^( g' f' g') f'^( g' f' g') \bar ":..:" \sheetBreak % 27
  \mark \markup \small \bold "D" f'4( g') f'( g') \bar ":..:" % 28
  \mark \markup \small \bold "E" f'8 g' f' g' f' g' f' g' \bar ":..:" \break % 29
  \mark \markup \small \bold "F" f'8^( g' f' g') f'^( g' f' g') \bar ":..:" % 30
  \mark \markup \small \bold "G" f'8^( g' f' g') f'^( g' f' g') \bar ":..:" \sheetBreak % 31
  \mark \markup \small \bold "H" \onString "Lift Fingers" f'8\startTextSpan^( g' f' g') f'^( g' f' g') \bar ":..:" % 32
  \mark \markup \small \bold "I" f'8^( g' f' g') f'^( g' f' g')\stopTextSpan \bar ":|." % 33
  f'2\downbow^\markup \italic "vib." g'\upbow^\markup \italic "vib." | % 34
  f'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 35
  \oneVoice \stemDown d'8\downbow e' f' g' g' f' e' d' | % 36
  \oneVoice \stemDown d'8 e' f' g' g' f' e'^"*"^( d') \bar ":..:" % 37
  \oneVoice \stemDown d'8\upbow e' f' g' g' f' e' d' | % 38
  \oneVoice \stemDown d'8 e' f' g' g' f' e'^"*"^( d') \bar ":..:" \break % 39
  \oneVoice \stemDown \tuplet 3/2 4 { d'8\downbow e' f' g' f' e' d' e' f' g' f' e' } \bar ":..:" % 40
  \oneVoice \stemDown \tuplet 3/2 4 { g'8\downbow f' e' d' e' f' g' f' e' d' e' f' } \bar ":..:" \break % 41
  \oneVoice \stemDown d'8\downbow f' e'^"†" g' d' f' e' g' \bar ":..:" % 42
  \oneVoice \stemDown f'8\downbow d' g'^"†" e' f' d' g' e' \bar ":..:" % 43
  \oneVoice \stemDown e'8\downbow f' d'^"‡" g' e' f' d' g' \bar ":..:" % 44
  \oneVoice \stemDown f'8\downbow e' g'^"‡" d' f' e' g' d' \bar ":..:" \break % 45
  \oneVoice \stemDown d'8\downbow e' f' g' d' e' f' g' \bar ":..:" % 46
  \oneVoice \stemDown g'8\downbow f' e' d' g' f' e' d' \bar ":|." % 47
  \voiceOne f'1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 48
  \voiceOne \mark \markup \small \bold "3rd Position · A" g'2^1\downbow a'4\upbow( g') \bar ":..:" % 49
  \mark \markup \small \bold "B" g'2 a' \bar ":..:" % 50
  \mark \markup \small \bold "C" g'8^( a' g' a') g'^( a' g' a') \bar ":..:" \sheetBreak % 51
  \mark \markup \small \bold "D" g'4( a') g'( a') \bar ":..:" % 52
  \mark \markup \small \bold "E" g'8 a' g' a' g' a' g' a' \bar ":..:" \break % 53
  \mark \markup \small \bold "F" g'8^( a' g' a') g'^( a' g' a') \bar ":..:" % 54
  \mark \markup \small \bold "G" g'8^( a' g' a') g'^( a' g' a') \bar ":..:" \sheetBreak % 55
  \mark \markup \small \bold "H" \onString "Lift Fingers" g'8\startTextSpan^( a' g' a') g'^( a' g' a') \bar ":..:" % 56
  \mark \markup \small \bold "I" g'8^( a' g' a') g'^( a' g' a')\stopTextSpan \bar ":|." % 57
  g'2\downbow^\markup \italic "vib." a'\upbow^\markup \italic "vib." | % 58
  g'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 59
  \oneVoice \stemDown e'8\downbow f' g' a' a' g' f' e' | % 60
  \oneVoice \stemDown e'8 f' g' a' a' g' f'^"*"^( e') \bar ":..:" % 61
  \oneVoice \stemDown e'8\upbow f' g' a' a' g' f' e' | % 62
  \oneVoice \stemDown e'8 f' g' a' a' g' f'^"*"^( e') \bar ":..:" \break % 63
  \oneVoice \stemDown \tuplet 3/2 4 { e'8\downbow f' g' a' g' f' e' f' g' a' g' f' } \bar ":..:" % 64
  \oneVoice \stemDown \tuplet 3/2 4 { a'8\downbow g' f' e' f' g' a' g' f' e' f' g' } \bar ":..:" \break % 65
  \oneVoice \stemDown e'8\downbow g' f'^"†" a' e' g' f' a' \bar ":..:" % 66
  \oneVoice \stemDown g'8\downbow e' a'^"†" f' g' e' a' f' \bar ":..:" % 67
  \oneVoice \stemDown f'8\downbow g' e'^"‡" a' f' g' e' a' \bar ":..:" % 68
  \oneVoice \stemDown g'8\downbow f' a'^"‡" e' g' f' a' e' \bar ":..:" \break % 69
  \oneVoice \stemDown e'8\downbow f' g' a' e' f' g' a' \bar ":..:" % 70
  \oneVoice \stemDown a'8\downbow g' f' e' a' g' f' e' \bar ":|." % 71
  \voiceOne g'1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 72
  \voiceOne \mark \markup \small \bold "4th Position · A" a'2^1\downbow b'4\upbow( a') \bar ":..:" % 73
  \mark \markup \small \bold "B" a'2 b' \bar ":..:" % 74
  \mark \markup \small \bold "C" a'8^( b' a' b') a'^( b' a' b') \bar ":..:" \sheetBreak % 75
  \mark \markup \small \bold "D" a'4( b') a'( b') \bar ":..:" % 76
  \mark \markup \small \bold "E" a'8 b' a' b' a' b' a' b' \bar ":..:" \break % 77
  \mark \markup \small \bold "F" a'8^( b' a' b') a'^( b' a' b') \bar ":..:" % 78
  \mark \markup \small \bold "G" a'8^( b' a' b') a'^( b' a' b') \bar ":..:" \sheetBreak % 79
  \mark \markup \small \bold "H" \onString "Lift Fingers" a'8\startTextSpan^( b' a' b') a'^( b' a' b') \bar ":..:" % 80
  \mark \markup \small \bold "I" a'8^( b' a' b') a'^( b' a' b')\stopTextSpan \bar ":|." % 81
  a'2\downbow^\markup \italic "vib." b'\upbow^\markup \italic "vib." | % 82
  a'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 83
  \oneVoice \stemDown f'8\downbow g' a' b' b' a' g' f' | % 84
  \oneVoice \stemDown f'8 g' a' b' b' a' g'^"*"^( f') \bar ":..:" % 85
  \oneVoice \stemDown f'8\upbow g' a' b' b' a' g' f' | % 86
  \oneVoice \stemDown f'8 g' a' b' b' a' g'^"*"^( f') \bar ":..:" \break % 87
  \oneVoice \stemDown \tuplet 3/2 4 { f'8\downbow g' a' b' a' g' f' g' a' b' a' g' } \bar ":..:" % 88
  \oneVoice \stemDown \tuplet 3/2 4 { b'8\downbow a' g' f' g' a' b' a' g' f' g' a' } \bar ":..:" \break % 89
  \oneVoice \stemDown f'8\downbow a' g'^"†" b' f' a' g' b' \bar ":..:" % 90
  \oneVoice \stemDown a'8\downbow f' b'^"†" g' a' f' b' g' \bar ":..:" % 91
  \oneVoice \stemDown g'8\downbow a' f'^"‡" b' g' a' f' b' \bar ":..:" % 92
  \oneVoice \stemDown a'8\downbow g' b'^"‡" f' a' g' b' f' \bar ":..:" \break % 93
  \oneVoice \stemDown f'8\downbow g' a' b' f' g' a' b' \bar ":..:" % 94
  \oneVoice \stemDown b'8\downbow a' g' f' b' a' g' f' \bar ":|." % 95
  \voiceOne a'1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 96
  \voiceOne \mark \markup \small \bold "5th Position · A" b'2^1\downbow c''4\upbow( b') \bar ":..:" % 97
  \mark \markup \small \bold "B" b'2 c'' \bar ":..:" % 98
  \mark \markup \small \bold "C" b'8^( c'' b' c'') b'^( c'' b' c'') \bar ":..:" \sheetBreak % 99
  \mark \markup \small \bold "D" b'4( c'') b'( c'') \bar ":..:" % 100
  \mark \markup \small \bold "E" b'8 c'' b' c'' b' c'' b' c'' \bar ":..:" \break % 101
  \mark \markup \small \bold "F" b'8^( c'' b' c'') b'^( c'' b' c'') \bar ":..:" % 102
  \mark \markup \small \bold "G" b'8^( c'' b' c'') b'^( c'' b' c'') \bar ":..:" \sheetBreak % 103
  \mark \markup \small \bold "H" \onString "Lift Fingers" b'8\startTextSpan^( c'' b' c'') b'^( c'' b' c'') \bar ":..:" % 104
  \mark \markup \small \bold "I" b'8^( c'' b' c'') b'^( c'' b' c'')\stopTextSpan \bar ":|." % 105
  b'2\downbow^\markup \italic "vib." c''\upbow^\markup \italic "vib." | % 106
  b'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 107
  \oneVoice \stemDown g'8\downbow a' b' c'' c'' b' a' g' | % 108
  \oneVoice \stemDown g'8 a' b' c'' c'' b' a'^"*"^( g') \bar ":..:" % 109
  \oneVoice \stemDown g'8\upbow a' b' c'' c'' b' a' g' | % 110
  \oneVoice \stemDown g'8 a' b' c'' c'' b' a'^"*"^( g') \bar ":..:" \break % 111
  \oneVoice \stemDown \tuplet 3/2 4 { g'8\downbow a' b' c'' b' a' g' a' b' c'' b' a' } \bar ":..:" % 112
  \oneVoice \stemDown \tuplet 3/2 4 { c''8\downbow b' a' g' a' b' c'' b' a' g' a' b' } \bar ":..:" \break % 113
  \oneVoice \stemDown g'8\downbow b' a'^"†" c'' g' b' a' c'' \bar ":..:" % 114
  \oneVoice \stemDown b'8\downbow g' c''^"†" a' b' g' c'' a' \bar ":..:" % 115
  \oneVoice \stemDown a'8\downbow b' g'^"‡" c'' a' b' g' c'' \bar ":..:" % 116
  \oneVoice \stemDown b'8\downbow a' c''^"‡" g' b' a' c'' g' \bar ":..:" \break % 117
  \oneVoice \stemDown g'8\downbow a' b' c'' g' a' b' c'' \bar ":..:" % 118
  \oneVoice \stemDown c''8\downbow b' a' g' c'' b' a' g' \bar ":|." % 119
  \voiceOne b'1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 120
  \voiceOne \mark \markup \small \bold "6th Position · A" c''2^1\downbow d''4\upbow( c'') \bar ":..:" % 121
  \mark \markup \small \bold "B" c''2 d'' \bar ":..:" % 122
  \mark \markup \small \bold "C" c''8^( d'' c'' d'') c''^( d'' c'' d'') \bar ":..:" \sheetBreak % 123
  \mark \markup \small \bold "D" c''4( d'') c''( d'') \bar ":..:" % 124
  \mark \markup \small \bold "E" c''8 d'' c'' d'' c'' d'' c'' d'' \bar ":..:" \break % 125
  \mark \markup \small \bold "F" c''8^( d'' c'' d'') c''^( d'' c'' d'') \bar ":..:" % 126
  \mark \markup \small \bold "G" c''8^( d'' c'' d'') c''^( d'' c'' d'') \bar ":..:" \sheetBreak % 127
  \mark \markup \small \bold "H" \onString "Lift Fingers" c''8\startTextSpan^( d'' c'' d'') c''^( d'' c'' d'') \bar ":..:" % 128
  \mark \markup \small \bold "I" c''8^( d'' c'' d'') c''^( d'' c'' d'')\stopTextSpan \bar ":|." % 129
  c''2\downbow^\markup \italic "vib." d''\upbow^\markup \italic "vib." | % 130
  c''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 131
  \oneVoice \stemDown a'8\downbow b' c'' d'' d'' c'' b' a' | % 132
  \oneVoice \stemDown a'8 b' c'' d'' d'' c'' b'^"*"^( a') \bar ":..:" % 133
  \oneVoice \stemDown a'8\upbow b' c'' d'' d'' c'' b' a' | % 134
  \oneVoice \stemDown a'8 b' c'' d'' d'' c'' b'^"*"^( a') \bar ":..:" \break % 135
  \oneVoice \stemDown \tuplet 3/2 4 { a'8\downbow b' c'' d'' c'' b' a' b' c'' d'' c'' b' } \bar ":..:" % 136
  \oneVoice \stemDown \tuplet 3/2 4 { d''8\downbow c'' b' a' b' c'' d'' c'' b' a' b' c'' } \bar ":..:" \break % 137
  \oneVoice \stemDown a'8\downbow c'' b'^"†" d'' a' c'' b' d'' \bar ":..:" % 138
  \oneVoice \stemDown c''8\downbow a' d''^"†" b' c'' a' d'' b' \bar ":..:" % 139
  \oneVoice \stemDown b'8\downbow c'' a'^"‡" d'' b' c'' a' d'' \bar ":..:" % 140
  \oneVoice \stemDown c''8\downbow b' d''^"‡" a' c'' b' d'' a' \bar ":..:" \break % 141
  \oneVoice \stemDown a'8\downbow b' c'' d'' a' b' c'' d'' \bar ":..:" % 142
  \oneVoice \stemDown d''8\downbow c'' b' a' d'' c'' b' a' \bar ":|." % 143
  \voiceOne c''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 144
  \voiceOne \mark \markup \small \bold "7th Position · A" d''2^1\downbow e''4\upbow( d'') \bar ":..:" % 145
  \mark \markup \small \bold "B" d''2 e'' \bar ":..:" % 146
  \mark \markup \small \bold "C" d''8^( e'' d'' e'') d''^( e'' d'' e'') \bar ":..:" \sheetBreak % 147
  \mark \markup \small \bold "D" d''4( e'') d''( e'') \bar ":..:" % 148
  \mark \markup \small \bold "E" d''8 e'' d'' e'' d'' e'' d'' e'' \bar ":..:" \break % 149
  \mark \markup \small \bold "F" d''8^( e'' d'' e'') d''^( e'' d'' e'') \bar ":..:" % 150
  \mark \markup \small \bold "G" d''8^( e'' d'' e'') d''^( e'' d'' e'') \bar ":..:" \sheetBreak % 151
  \mark \markup \small \bold "H" \onString "Lift Fingers" d''8\startTextSpan^( e'' d'' e'') d''^( e'' d'' e'') \bar ":..:" % 152
  \mark \markup \small \bold "I" d''8^( e'' d'' e'') d''^( e'' d'' e'')\stopTextSpan \bar ":|." % 153
  d''2\downbow^\markup \italic "vib." e''\upbow^\markup \italic "vib." | % 154
  d''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 155
  \oneVoice \stemDown b'8\downbow c'' d'' e'' e'' d'' c'' b' | % 156
  \oneVoice \stemDown b'8 c'' d'' e'' e'' d'' c''^"*"^( b') \bar ":..:" % 157
  \oneVoice \stemDown b'8\upbow c'' d'' e'' e'' d'' c'' b' | % 158
  \oneVoice \stemDown b'8 c'' d'' e'' e'' d'' c''^"*"^( b') \bar ":..:" \break % 159
  \oneVoice \stemDown \tuplet 3/2 4 { b'8\downbow c'' d'' e'' d'' c'' b' c'' d'' e'' d'' c'' } \bar ":..:" % 160
  \oneVoice \stemDown \tuplet 3/2 4 { e''8\downbow d'' c'' b' c'' d'' e'' d'' c'' b' c'' d'' } \bar ":..:" \break % 161
  \oneVoice \stemDown b'8\downbow d'' c''^"†" e'' b' d'' c'' e'' \bar ":..:" % 162
  \oneVoice \stemDown d''8\downbow b' e''^"†" c'' d'' b' e'' c'' \bar ":..:" % 163
  \oneVoice \stemDown c''8\downbow d'' b'^"‡" e'' c'' d'' b' e'' \bar ":..:" % 164
  \oneVoice \stemDown d''8\downbow c'' e''^"‡" b' d'' c'' e'' b' \bar ":..:" \break % 165
  \oneVoice \stemDown b'8\downbow c'' d'' e'' b' c'' d'' e'' \bar ":..:" % 166
  \oneVoice \stemDown e''8\downbow d'' c'' b' e'' d'' c'' b' \bar ":|." % 167
  \voiceOne d''1^\markup \italic "vib." \bar "|." % 168
}

"violin-42-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  \bar ".|:"
  c'4_3( d') d'2 \bar ":..:" % 1
  c'8_( d' c' d') c'_( d' c' d') \bar ":..:" % 2
  c'2 d' \bar ":..:" \sheetBreak % 3
  c'8 d' c' d' c' d' c' d' \bar ":..:" % 4
  c'4( d') c'( d') \bar ":..:" \break % 5
  c'8_( d' c' d') c'_( d' c' d') \bar ":..:" % 6
  d'8_( c' d' c') d'_( c' d' c') \bar ":..:" \sheetBreak % 7
  c'8_( d' c' d') c'_( d' c' d') \bar ":..:" % 8
  d'8_( c' d' c') d'_( c' d' c') \bar ":|." % 9
  c'2 d' | % 10
  c'1 \bar "||" \break \bar ".|:" % 11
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
  c'1 \bar "||" \pageBreak \bar ".|:" % 24
  d'4_3( e') e'2 \bar ":..:" % 25
  d'8_( e' d' e') d'_( e' d' e') \bar ":..:" % 26
  d'2 e' \bar ":..:" \sheetBreak % 27
  d'8 e' d' e' d' e' d' e' \bar ":..:" % 28
  d'4( e') d'( e') \bar ":..:" \break % 29
  d'8_( e' d' e') d'_( e' d' e') \bar ":..:" % 30
  e'8_( d' e' d') e'_( d' e' d') \bar ":..:" \sheetBreak % 31
  d'8_( e' d' e') d'_( e' d' e') \bar ":..:" % 32
  e'8_( d' e' d') e'_( d' e' d') \bar ":|." % 33
  d'2 e' | % 34
  d'1 \bar "||" \break \bar ".|:" % 35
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
  d'1 \bar "||" \break \sheetPage \bar ".|:" % 48
  e'4_3( f') f'2 \bar ":..:" % 49
  e'8_( f' e' f') e'_( f' e' f') \bar ":..:" % 50
  e'2 f' \bar ":..:" \sheetBreak % 51
  e'8 f' e' f' e' f' e' f' \bar ":..:" % 52
  e'4( f') e'( f') \bar ":..:" \break % 53
  e'8_( f' e' f') e'_( f' e' f') \bar ":..:" % 54
  f'8_( e' f' e') f'_( e' f' e') \bar ":..:" \sheetBreak % 55
  e'8_( f' e' f') e'_( f' e' f') \bar ":..:" % 56
  f'8_( e' f' e') f'_( e' f' e') \bar ":|." % 57
  e'2 f' | % 58
  e'1 \bar "||" \break \bar ".|:" % 59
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
  e'1 \bar "||" \pageBreak \bar ".|:" % 72
  f'4_3( g') g'2 \bar ":..:" % 73
  f'8_( g' f' g') f'_( g' f' g') \bar ":..:" % 74
  f'2 g' \bar ":..:" \sheetBreak % 75
  f'8 g' f' g' f' g' f' g' \bar ":..:" % 76
  f'4( g') f'( g') \bar ":..:" \break % 77
  f'8_( g' f' g') f'_( g' f' g') \bar ":..:" % 78
  g'8_( f' g' f') g'_( f' g' f') \bar ":..:" \sheetBreak % 79
  f'8_( g' f' g') f'_( g' f' g') \bar ":..:" % 80
  g'8_( f' g' f') g'_( f' g' f') \bar ":|." % 81
  f'2 g' | % 82
  f'1 \bar "||" \break \bar ".|:" % 83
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
  f'1 \bar "||" \break \sheetPage \bar ".|:" % 96
  g'4_3( a') a'2 \bar ":..:" % 97
  g'8_( a' g' a') g'_( a' g' a') \bar ":..:" % 98
  g'2 a' \bar ":..:" \sheetBreak % 99
  g'8 a' g' a' g' a' g' a' \bar ":..:" % 100
  g'4( a') g'( a') \bar ":..:" \break % 101
  g'8_( a' g' a') g'_( a' g' a') \bar ":..:" % 102
  a'8_( g' a' g') a'_( g' a' g') \bar ":..:" \sheetBreak % 103
  g'8_( a' g' a') g'_( a' g' a') \bar ":..:" % 104
  a'8_( g' a' g') a'_( g' a' g') \bar ":|." % 105
  g'2 a' | % 106
  g'1 \bar "||" \break \bar ".|:" % 107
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
  g'1 \bar "||" \pageBreak \bar ".|:" % 120
  a'4_3( b') b'2 \bar ":..:" % 121
  a'8_( b' a' b') a'_( b' a' b') \bar ":..:" % 122
  a'2 b' \bar ":..:" \sheetBreak % 123
  a'8 b' a' b' a' b' a' b' \bar ":..:" % 124
  a'4( b') a'( b') \bar ":..:" \break % 125
  a'8_( b' a' b') a'_( b' a' b') \bar ":..:" % 126
  b'8_( a' b' a') b'_( a' b' a') \bar ":..:" \sheetBreak % 127
  a'8_( b' a' b') a'_( b' a' b') \bar ":..:" % 128
  b'8_( a' b' a') b'_( a' b' a') \bar ":|." % 129
  a'2 b' | % 130
  a'1 \bar "||" \break \bar ".|:" % 131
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
  a'1 \bar "||" \break \sheetPage \bar ".|:" % 144
  b'4_3( c'') c''2 \bar ":..:" % 145
  b'8_( c'' b' c'') b'_( c'' b' c'') \bar ":..:" % 146
  b'2 c'' \bar ":..:" \sheetBreak % 147
  b'8 c'' b' c'' b' c'' b' c'' \bar ":..:" % 148
  b'4( c'') b'( c'') \bar ":..:" \break % 149
  b'8_( c'' b' c'') b'_( c'' b' c'') \bar ":..:" % 150
  c''8_( b' c'' b') c''_( b' c'' b') \bar ":..:" \sheetBreak % 151
  b'8_( c'' b' c'') b'_( c'' b' c'') \bar ":..:" % 152
  c''8_( b' c'' b') c''_( b' c'' b') \bar ":|." % 153
  b'2 c'' | % 154
  b'1 \bar "||" \break \bar ".|:" % 155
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
  b'1 \bar "|." % 168
}
