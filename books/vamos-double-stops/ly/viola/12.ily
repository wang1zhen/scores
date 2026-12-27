\version "2.24.4"

% Pattern I, C and G Strings
% Written by generate.py; edit the rules there.

"viola-12" = \absolute {
  \clef alto \key c \major \numericTimeSignature \time 4/4
  \voiceOne
  \bar ".|:"
  \mark \markup \small \bold "1st Position · A" b2^2\downbow d'4\upbow( b) \bar ":..:" % 1
  \mark \markup \small \bold "B" b2 d' \bar ":..:" % 2
  \mark \markup \small \bold "C" b8^( d' b d') b^( d' b d') \bar ":..:" \sheetBreak % 3
  \mark \markup \small \bold "D" b4( d') b( d') \bar ":..:" % 4
  \mark \markup \small \bold "E" b8 d' b d' b d' b d' \bar ":..:" \break % 5
  \mark \markup \small \bold "F" b8^( d' b d') b^( d' b d') \bar ":..:" % 6
  \mark \markup \small \bold "G" b8^( d' b d') b^( d' b d') \bar ":..:" \sheetBreak % 7
  \mark \markup \small \bold "H" \onString "Lift Fingers" b8\startTextSpan^( d' b d') b^( d' b d') \bar ":..:" % 8
  \mark \markup \small \bold "I" b8^( d' b d') b^( d' b d')\stopTextSpan \bar ":|." % 9
  b2\downbow^\markup \italic "vib." d'\upbow^\markup \italic "vib." | % 10
  b1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 11
  \oneVoice \stemDown d8\downbow f\upbow b d' d' b f d | % 12
  \oneVoice \stemDown d8 f b d' d' b f^"*"^( d) \bar ":..:" % 13
  \oneVoice \stemDown d8\upbow f\downbow b d' d' b f d | % 14
  \oneVoice \stemDown d8 f b d' d' b f^"*"^( d) \bar ":..:" \break % 15
  \oneVoice \stemDown \tuplet 3/2 4 { d8\downbow f b d' b f d f b d' b f } \bar ":..:" % 16
  \oneVoice \stemDown \tuplet 3/2 4 { d'8\downbow b f d f b d' b f d f b } \bar ":..:" \break % 17
  \oneVoice \stemDown d8\downbow b f^"†" d' d b f d' \bar ":..:" % 18
  \oneVoice \stemDown b8\downbow d d'^"†" f b d d' f \bar ":..:" % 19
  \oneVoice \stemDown f8\downbow b d^"‡" d' f b d d' \bar ":..:" % 20
  \oneVoice \stemDown b8\downbow f d'^"‡" d b f d' d \bar ":..:" \break % 21
  \oneVoice \stemDown d8\downbow f b d' d f b d' \bar ":..:" % 22
  \oneVoice \stemDown d'8\downbow b f d d' b f d \bar ":|." % 23
  \voiceOne b1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 24
  \voiceOne \mark \markup \small \bold "2nd Position · A" c'2^2\downbow e'4\upbow( c') \bar ":..:" % 25
  \mark \markup \small \bold "B" c'2 e' \bar ":..:" % 26
  \mark \markup \small \bold "C" c'8^( e' c' e') c'^( e' c' e') \bar ":..:" \sheetBreak % 27
  \mark \markup \small \bold "D" c'4( e') c'( e') \bar ":..:" % 28
  \mark \markup \small \bold "E" c'8 e' c' e' c' e' c' e' \bar ":..:" \break % 29
  \mark \markup \small \bold "F" c'8^( e' c' e') c'^( e' c' e') \bar ":..:" % 30
  \mark \markup \small \bold "G" c'8^( e' c' e') c'^( e' c' e') \bar ":..:" \sheetBreak % 31
  \mark \markup \small \bold "H" \onString "Lift Fingers" c'8\startTextSpan^( e' c' e') c'^( e' c' e') \bar ":..:" % 32
  \mark \markup \small \bold "I" c'8^( e' c' e') c'^( e' c' e')\stopTextSpan \bar ":|." % 33
  c'2\downbow^\markup \italic "vib." e'\upbow^\markup \italic "vib." | % 34
  c'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 35
  \oneVoice \stemDown e8\downbow g\upbow c' e' e' c' g e | % 36
  \oneVoice \stemDown e8 g c' e' e' c' g^"*"^( e) \bar ":..:" % 37
  \oneVoice \stemDown e8\upbow g\downbow c' e' e' c' g e | % 38
  \oneVoice \stemDown e8 g c' e' e' c' g^"*"^( e) \bar ":..:" \break % 39
  \oneVoice \stemDown \tuplet 3/2 4 { e8\downbow g c' e' c' g e g c' e' c' g } \bar ":..:" % 40
  \oneVoice \stemDown \tuplet 3/2 4 { e'8\downbow c' g e g c' e' c' g e g c' } \bar ":..:" \break % 41
  \oneVoice \stemDown e8\downbow c' g^"†" e' e c' g e' \bar ":..:" % 42
  \oneVoice \stemDown c'8\downbow e e'^"†" g c' e e' g \bar ":..:" % 43
  \oneVoice \stemDown g8\downbow c' e^"‡" e' g c' e e' \bar ":..:" % 44
  \oneVoice \stemDown c'8\downbow g e'^"‡" e c' g e' e \bar ":..:" \break % 45
  \oneVoice \stemDown e8\downbow g c' e' e g c' e' \bar ":..:" % 46
  \oneVoice \stemDown e'8\downbow c' g e e' c' g e \bar ":|." % 47
  \voiceOne c'1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 48
  \voiceOne \mark \markup \small \bold "3rd Position · A" d'2^2\downbow f'4\upbow( d') \bar ":..:" % 49
  \mark \markup \small \bold "B" d'2 f' \bar ":..:" % 50
  \mark \markup \small \bold "C" d'8^( f' d' f') d'^( f' d' f') \bar ":..:" \sheetBreak % 51
  \mark \markup \small \bold "D" d'4( f') d'( f') \bar ":..:" % 52
  \mark \markup \small \bold "E" d'8 f' d' f' d' f' d' f' \bar ":..:" \break % 53
  \mark \markup \small \bold "F" d'8^( f' d' f') d'^( f' d' f') \bar ":..:" % 54
  \mark \markup \small \bold "G" d'8^( f' d' f') d'^( f' d' f') \bar ":..:" \sheetBreak % 55
  \mark \markup \small \bold "H" \onString "Lift Fingers" d'8\startTextSpan^( f' d' f') d'^( f' d' f') \bar ":..:" % 56
  \mark \markup \small \bold "I" d'8^( f' d' f') d'^( f' d' f')\stopTextSpan \bar ":|." % 57
  d'2\downbow^\markup \italic "vib." f'\upbow^\markup \italic "vib." | % 58
  d'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 59
  \oneVoice \stemDown f8\downbow a\upbow d' f' f' d' a f | % 60
  \oneVoice \stemDown f8 a d' f' f' d' a^"*"^( f) \bar ":..:" % 61
  \oneVoice \stemDown f8\upbow a\downbow d' f' f' d' a f | % 62
  \oneVoice \stemDown f8 a d' f' f' d' a^"*"^( f) \bar ":..:" \break % 63
  \oneVoice \stemDown \tuplet 3/2 4 { f8\downbow a d' f' d' a f a d' f' d' a } \bar ":..:" % 64
  \oneVoice \stemDown \tuplet 3/2 4 { f'8\downbow d' a f a d' f' d' a f a d' } \bar ":..:" \break % 65
  \oneVoice \stemDown f8\downbow d' a^"†" f' f d' a f' \bar ":..:" % 66
  \oneVoice \stemDown d'8\downbow f f'^"†" a d' f f' a \bar ":..:" % 67
  \oneVoice \stemDown a8\downbow d' f^"‡" f' a d' f f' \bar ":..:" % 68
  \oneVoice \stemDown d'8\downbow a f'^"‡" f d' a f' f \bar ":..:" \break % 69
  \oneVoice \stemDown f8\downbow a d' f' f a d' f' \bar ":..:" % 70
  \oneVoice \stemDown f'8\downbow d' a f f' d' a f \bar ":|." % 71
  \voiceOne d'1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 72
  \voiceOne \mark \markup \small \bold "4th Position · A" e'2^2\downbow g'4\upbow( e') \bar ":..:" % 73
  \mark \markup \small \bold "B" e'2 g' \bar ":..:" % 74
  \mark \markup \small \bold "C" e'8^( g' e' g') e'^( g' e' g') \bar ":..:" \sheetBreak % 75
  \mark \markup \small \bold "D" e'4( g') e'( g') \bar ":..:" % 76
  \mark \markup \small \bold "E" e'8 g' e' g' e' g' e' g' \bar ":..:" \break % 77
  \mark \markup \small \bold "F" e'8^( g' e' g') e'^( g' e' g') \bar ":..:" % 78
  \mark \markup \small \bold "G" e'8^( g' e' g') e'^( g' e' g') \bar ":..:" \sheetBreak % 79
  \mark \markup \small \bold "H" \onString "Lift Fingers" e'8\startTextSpan^( g' e' g') e'^( g' e' g') \bar ":..:" % 80
  \mark \markup \small \bold "I" e'8^( g' e' g') e'^( g' e' g')\stopTextSpan \bar ":|." % 81
  e'2\downbow^\markup \italic "vib." g'\upbow^\markup \italic "vib." | % 82
  e'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 83
  \oneVoice \stemDown g8\downbow b\upbow e' g' g' e' b g | % 84
  \oneVoice \stemDown g8 b e' g' g' e' b^"*"^( g) \bar ":..:" % 85
  \oneVoice \stemDown g8\upbow b\downbow e' g' g' e' b g | % 86
  \oneVoice \stemDown g8 b e' g' g' e' b^"*"^( g) \bar ":..:" \break % 87
  \oneVoice \stemDown \tuplet 3/2 4 { g8\downbow b e' g' e' b g b e' g' e' b } \bar ":..:" % 88
  \oneVoice \stemDown \tuplet 3/2 4 { g'8\downbow e' b g b e' g' e' b g b e' } \bar ":..:" \break % 89
  \oneVoice \stemDown g8\downbow e' b^"†" g' g e' b g' \bar ":..:" % 90
  \oneVoice \stemDown e'8\downbow g g'^"†" b e' g g' b \bar ":..:" % 91
  \oneVoice \stemDown b8\downbow e' g^"‡" g' b e' g g' \bar ":..:" % 92
  \oneVoice \stemDown e'8\downbow b g'^"‡" g e' b g' g \bar ":..:" \break % 93
  \oneVoice \stemDown g8\downbow b e' g' g b e' g' \bar ":..:" % 94
  \oneVoice \stemDown g'8\downbow e' b g g' e' b g \bar ":|." % 95
  \voiceOne e'1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 96
  \voiceOne \mark \markup \small \bold "5th Position · A" f'2^2\downbow a'4\upbow( f') \bar ":..:" % 97
  \mark \markup \small \bold "B" f'2 a' \bar ":..:" % 98
  \mark \markup \small \bold "C" f'8^( a' f' a') f'^( a' f' a') \bar ":..:" \sheetBreak % 99
  \mark \markup \small \bold "D" f'4( a') f'( a') \bar ":..:" % 100
  \mark \markup \small \bold "E" f'8 a' f' a' f' a' f' a' \bar ":..:" \break % 101
  \mark \markup \small \bold "F" f'8^( a' f' a') f'^( a' f' a') \bar ":..:" % 102
  \mark \markup \small \bold "G" f'8^( a' f' a') f'^( a' f' a') \bar ":..:" \sheetBreak % 103
  \mark \markup \small \bold "H" \onString "Lift Fingers" f'8\startTextSpan^( a' f' a') f'^( a' f' a') \bar ":..:" % 104
  \mark \markup \small \bold "I" f'8^( a' f' a') f'^( a' f' a')\stopTextSpan \bar ":|." % 105
  f'2\downbow^\markup \italic "vib." a'\upbow^\markup \italic "vib." | % 106
  f'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 107
  \oneVoice \stemDown a8\downbow c'\upbow f' a' a' f' c' a | % 108
  \oneVoice \stemDown a8 c' f' a' a' f' c'^"*"^( a) \bar ":..:" % 109
  \oneVoice \stemDown a8\upbow c'\downbow f' a' a' f' c' a | % 110
  \oneVoice \stemDown a8 c' f' a' a' f' c'^"*"^( a) \bar ":..:" \break % 111
  \oneVoice \stemDown \tuplet 3/2 4 { a8\downbow c' f' a' f' c' a c' f' a' f' c' } \bar ":..:" % 112
  \oneVoice \stemDown \tuplet 3/2 4 { a'8\downbow f' c' a c' f' a' f' c' a c' f' } \bar ":..:" \break % 113
  \oneVoice \stemDown a8\downbow f' c'^"†" a' a f' c' a' \bar ":..:" % 114
  \oneVoice \stemDown f'8\downbow a a'^"†" c' f' a a' c' \bar ":..:" % 115
  \oneVoice \stemDown c'8\downbow f' a^"‡" a' c' f' a a' \bar ":..:" % 116
  \oneVoice \stemDown f'8\downbow c' a'^"‡" a f' c' a' a \bar ":..:" \break % 117
  \oneVoice \stemDown a8\downbow c' f' a' a c' f' a' \bar ":..:" % 118
  \oneVoice \stemDown a'8\downbow f' c' a a' f' c' a \bar ":|." % 119
  \voiceOne f'1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 120
  \voiceOne \mark \markup \small \bold "6th Position · A" g'2^2\downbow b'4\upbow( g') \bar ":..:" % 121
  \mark \markup \small \bold "B" g'2 b' \bar ":..:" % 122
  \mark \markup \small \bold "C" g'8^( b' g' b') g'^( b' g' b') \bar ":..:" \sheetBreak % 123
  \mark \markup \small \bold "D" g'4( b') g'( b') \bar ":..:" % 124
  \mark \markup \small \bold "E" g'8 b' g' b' g' b' g' b' \bar ":..:" \break % 125
  \mark \markup \small \bold "F" g'8^( b' g' b') g'^( b' g' b') \bar ":..:" % 126
  \mark \markup \small \bold "G" g'8^( b' g' b') g'^( b' g' b') \bar ":..:" \sheetBreak % 127
  \mark \markup \small \bold "H" \onString "Lift Fingers" g'8\startTextSpan^( b' g' b') g'^( b' g' b') \bar ":..:" % 128
  \mark \markup \small \bold "I" g'8^( b' g' b') g'^( b' g' b')\stopTextSpan \bar ":|." % 129
  g'2\downbow^\markup \italic "vib." b'\upbow^\markup \italic "vib." | % 130
  g'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 131
  \oneVoice \stemDown b8\downbow d'\upbow g' b' b' g' d' b | % 132
  \oneVoice \stemDown b8 d' g' b' b' g' d'^"*"^( b) \bar ":..:" % 133
  \oneVoice \stemDown b8\upbow d'\downbow g' b' b' g' d' b | % 134
  \oneVoice \stemDown b8 d' g' b' b' g' d'^"*"^( b) \bar ":..:" \break % 135
  \oneVoice \stemDown \tuplet 3/2 4 { b8\downbow d' g' b' g' d' b d' g' b' g' d' } \bar ":..:" % 136
  \oneVoice \stemDown \tuplet 3/2 4 { b'8\downbow g' d' b d' g' b' g' d' b d' g' } \bar ":..:" \break % 137
  \oneVoice \stemDown b8\downbow g' d'^"†" b' b g' d' b' \bar ":..:" % 138
  \oneVoice \stemDown g'8\downbow b b'^"†" d' g' b b' d' \bar ":..:" % 139
  \oneVoice \stemDown d'8\downbow g' b^"‡" b' d' g' b b' \bar ":..:" % 140
  \oneVoice \stemDown g'8\downbow d' b'^"‡" b g' d' b' b \bar ":..:" \break % 141
  \oneVoice \stemDown b8\downbow d' g' b' b d' g' b' \bar ":..:" % 142
  \oneVoice \stemDown b'8\downbow g' d' b b' g' d' b \bar ":|." % 143
  \voiceOne g'1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 144
  \voiceOne \mark \markup \small \bold "7th Position · A" a'2^2\downbow c''4\upbow( a') \bar ":..:" % 145
  \mark \markup \small \bold "B" a'2 c'' \bar ":..:" % 146
  \mark \markup \small \bold "C" a'8^( c'' a' c'') a'^( c'' a' c'') \bar ":..:" \sheetBreak % 147
  \mark \markup \small \bold "D" a'4( c'') a'( c'') \bar ":..:" % 148
  \mark \markup \small \bold "E" a'8 c'' a' c'' a' c'' a' c'' \bar ":..:" \break % 149
  \mark \markup \small \bold "F" a'8^( c'' a' c'') a'^( c'' a' c'') \bar ":..:" % 150
  \mark \markup \small \bold "G" a'8^( c'' a' c'') a'^( c'' a' c'') \bar ":..:" \sheetBreak % 151
  \mark \markup \small \bold "H" \onString "Lift Fingers" a'8\startTextSpan^( c'' a' c'') a'^( c'' a' c'') \bar ":..:" % 152
  \mark \markup \small \bold "I" a'8^( c'' a' c'') a'^( c'' a' c'')\stopTextSpan \bar ":|." % 153
  a'2\downbow^\markup \italic "vib." c''\upbow^\markup \italic "vib." | % 154
  a'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 155
  \oneVoice \stemDown c'8\downbow e'\upbow a' c'' c'' a' e' c' | % 156
  \oneVoice \stemDown c'8 e' a' c'' c'' a' e'^"*"^( c') \bar ":..:" % 157
  \oneVoice \stemDown c'8\upbow e'\downbow a' c'' c'' a' e' c' | % 158
  \oneVoice \stemDown c'8 e' a' c'' c'' a' e'^"*"^( c') \bar ":..:" \break % 159
  \oneVoice \stemDown \tuplet 3/2 4 { c'8\downbow e' a' c'' a' e' c' e' a' c'' a' e' } \bar ":..:" % 160
  \oneVoice \stemDown \tuplet 3/2 4 { c''8\downbow a' e' c' e' a' c'' a' e' c' e' a' } \bar ":..:" \break % 161
  \oneVoice \stemDown c'8\downbow a' e'^"†" c'' c' a' e' c'' \bar ":..:" % 162
  \oneVoice \stemDown a'8\downbow c' c''^"†" e' a' c' c'' e' \bar ":..:" % 163
  \oneVoice \stemDown e'8\downbow a' c'^"‡" c'' e' a' c' c'' \bar ":..:" % 164
  \oneVoice \stemDown a'8\downbow e' c''^"‡" c' a' e' c'' c' \bar ":..:" \break % 165
  \oneVoice \stemDown c'8\downbow e' a' c'' c' e' a' c'' \bar ":..:" % 166
  \oneVoice \stemDown c''8\downbow a' e' c' c'' a' e' c' \bar ":|." % 167
  \voiceOne a'1^\markup \italic "vib." \bar "|." % 168
}

"viola-12-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  \bar ".|:"
  d4_1( f) f2 \bar ":..:" % 1
  d8_( f d f) d_( f d f) \bar ":..:" % 2
  d2 f \bar ":..:" \sheetBreak % 3
  d8 f d f d f d f \bar ":..:" % 4
  d4( f) d( f) \bar ":..:" \break % 5
  d8_( f d f) d_( f d f) \bar ":..:" % 6
  f8_( d f d) f_( d f d) \bar ":..:" \sheetBreak % 7
  d8_( f d f) d_( f d f) \bar ":..:" % 8
  f8_( d f d) f_( d f d) \bar ":|." % 9
  d2 f | % 10
  d1 \bar "||" \break \bar ".|:" % 11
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
  d1 \bar "||" \pageBreak \bar ".|:" % 24
  e4_1( g) g2 \bar ":..:" % 25
  e8_( g e g) e_( g e g) \bar ":..:" % 26
  e2 g \bar ":..:" \sheetBreak % 27
  e8 g e g e g e g \bar ":..:" % 28
  e4( g) e( g) \bar ":..:" \break % 29
  e8_( g e g) e_( g e g) \bar ":..:" % 30
  g8_( e g e) g_( e g e) \bar ":..:" \sheetBreak % 31
  e8_( g e g) e_( g e g) \bar ":..:" % 32
  g8_( e g e) g_( e g e) \bar ":|." % 33
  e2 g | % 34
  e1 \bar "||" \break \bar ".|:" % 35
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
  e1 \bar "||" \break \sheetPage \bar ".|:" % 48
  f4_1( a) a2 \bar ":..:" % 49
  f8_( a f a) f_( a f a) \bar ":..:" % 50
  f2 a \bar ":..:" \sheetBreak % 51
  f8 a f a f a f a \bar ":..:" % 52
  f4( a) f( a) \bar ":..:" \break % 53
  f8_( a f a) f_( a f a) \bar ":..:" % 54
  a8_( f a f) a_( f a f) \bar ":..:" \sheetBreak % 55
  f8_( a f a) f_( a f a) \bar ":..:" % 56
  a8_( f a f) a_( f a f) \bar ":|." % 57
  f2 a | % 58
  f1 \bar "||" \break \bar ".|:" % 59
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
  f1 \bar "||" \pageBreak \bar ".|:" % 72
  g4_1( b) b2 \bar ":..:" % 73
  g8_( b g b) g_( b g b) \bar ":..:" % 74
  g2 b \bar ":..:" \sheetBreak % 75
  g8 b g b g b g b \bar ":..:" % 76
  g4( b) g( b) \bar ":..:" \break % 77
  g8_( b g b) g_( b g b) \bar ":..:" % 78
  b8_( g b g) b_( g b g) \bar ":..:" \sheetBreak % 79
  g8_( b g b) g_( b g b) \bar ":..:" % 80
  b8_( g b g) b_( g b g) \bar ":|." % 81
  g2 b | % 82
  g1 \bar "||" \break \bar ".|:" % 83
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
  g1 \bar "||" \break \sheetPage \bar ".|:" % 96
  a4_1( c') c'2 \bar ":..:" % 97
  a8_( c' a c') a_( c' a c') \bar ":..:" % 98
  a2 c' \bar ":..:" \sheetBreak % 99
  a8 c' a c' a c' a c' \bar ":..:" % 100
  a4( c') a( c') \bar ":..:" \break % 101
  a8_( c' a c') a_( c' a c') \bar ":..:" % 102
  c'8_( a c' a) c'_( a c' a) \bar ":..:" \sheetBreak % 103
  a8_( c' a c') a_( c' a c') \bar ":..:" % 104
  c'8_( a c' a) c'_( a c' a) \bar ":|." % 105
  a2 c' | % 106
  a1 \bar "||" \break \bar ".|:" % 107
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
  a1 \bar "||" \pageBreak \bar ".|:" % 120
  b4_1( d') d'2 \bar ":..:" % 121
  b8_( d' b d') b_( d' b d') \bar ":..:" % 122
  b2 d' \bar ":..:" \sheetBreak % 123
  b8 d' b d' b d' b d' \bar ":..:" % 124
  b4( d') b( d') \bar ":..:" \break % 125
  b8_( d' b d') b_( d' b d') \bar ":..:" % 126
  d'8_( b d' b) d'_( b d' b) \bar ":..:" \sheetBreak % 127
  b8_( d' b d') b_( d' b d') \bar ":..:" % 128
  d'8_( b d' b) d'_( b d' b) \bar ":|." % 129
  b2 d' | % 130
  b1 \bar "||" \break \bar ".|:" % 131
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
  b1 \bar "||" \break \sheetPage \bar ".|:" % 144
  c'4_1( e') e'2 \bar ":..:" % 145
  c'8_( e' c' e') c'_( e' c' e') \bar ":..:" % 146
  c'2 e' \bar ":..:" \sheetBreak % 147
  c'8 e' c' e' c' e' c' e' \bar ":..:" % 148
  c'4( e') c'( e') \bar ":..:" \break % 149
  c'8_( e' c' e') c'_( e' c' e') \bar ":..:" % 150
  e'8_( c' e' c') e'_( c' e' c') \bar ":..:" \sheetBreak % 151
  c'8_( e' c' e') c'_( e' c' e') \bar ":..:" % 152
  e'8_( c' e' c') e'_( c' e' c') \bar ":|." % 153
  c'2 e' | % 154
  c'1 \bar "||" \break \bar ".|:" % 155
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
  c'1 \bar "|." % 168
}
