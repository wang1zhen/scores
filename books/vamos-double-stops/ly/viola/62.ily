\version "2.24.4"

% Pattern VI, C and G Strings
% Written by generate.py; edit the rules there.

"viola-62" = \absolute {
  \clef alto \key c \major \numericTimeSignature \time 4/4
  \voiceOne
  \bar ".|:"
  \mark \markup \small \bold "1st Position · A" a2^1\downbow c'4\upbow( a) \bar ":..:" % 1
  \mark \markup \small \bold "B" a2 c' \bar ":..:" % 2
  \mark \markup \small \bold "C" a8^( c' a c') a^( c' a c') \bar ":..:" \sheetBreak % 3
  \mark \markup \small \bold "D" a4( c') a( c') \bar ":..:" % 4
  \mark \markup \small \bold "E" a8 c' a c' a c' a c' \bar ":..:" \break % 5
  \mark \markup \small \bold "F" a8^( c' a c') a^( c' a c') \bar ":..:" % 6
  \mark \markup \small \bold "G" a8^( c' a c') a^( c' a c') \bar ":..:" \sheetBreak % 7
  \mark \markup \small \bold "H" \onString "Lift Fingers" a8\startTextSpan^( c' a c') a^( c' a c') \bar ":..:" % 8
  \mark \markup \small \bold "I" a8^( c' a c') a^( c' a c')\stopTextSpan \bar ":|." % 9
  a2\downbow^\markup \italic "vib." c'\upbow^\markup \italic "vib." | % 10
  a1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 11
  \oneVoice \stemDown e8\downbow g a c' c' a g e | % 12
  \oneVoice \stemDown e8 g a c' c' a g^"*"^( e) \bar ":..:" % 13
  \oneVoice \stemDown e8\upbow g a c' c' a g e | % 14
  \oneVoice \stemDown e8 g a c' c' a g^"*"^( e) \bar ":..:" \break % 15
  \oneVoice \stemDown \tuplet 3/2 4 { e8\downbow g a c' a g e g a c' a g } \bar ":..:" % 16
  \oneVoice \stemDown \tuplet 3/2 4 { c'8\downbow a g e g a c' a g e g a } \bar ":..:" \break % 17
  \oneVoice \stemDown e8\downbow a g^"†" c' e a g c' \bar ":..:" % 18
  \oneVoice \stemDown a8\downbow e c'^"†" g a e c' g \bar ":..:" % 19
  \oneVoice \stemDown g8\downbow a e^"‡" c' g a e c' \bar ":..:" % 20
  \oneVoice \stemDown a8\downbow g c'^"‡" e a g c' e \bar ":..:" \break % 21
  \oneVoice \stemDown e8\downbow g a c' e g a c' \bar ":..:" % 22
  \oneVoice \stemDown c'8\downbow a g e c' a g e \bar ":|." % 23
  \voiceOne a1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 24
  \voiceOne \mark \markup \small \bold "2nd Position · A" b2^1\downbow d'4\upbow( b) \bar ":..:" % 25
  \mark \markup \small \bold "B" b2 d' \bar ":..:" % 26
  \mark \markup \small \bold "C" b8^( d' b d') b^( d' b d') \bar ":..:" \sheetBreak % 27
  \mark \markup \small \bold "D" b4( d') b( d') \bar ":..:" % 28
  \mark \markup \small \bold "E" b8 d' b d' b d' b d' \bar ":..:" \break % 29
  \mark \markup \small \bold "F" b8^( d' b d') b^( d' b d') \bar ":..:" % 30
  \mark \markup \small \bold "G" b8^( d' b d') b^( d' b d') \bar ":..:" \sheetBreak % 31
  \mark \markup \small \bold "H" \onString "Lift Fingers" b8\startTextSpan^( d' b d') b^( d' b d') \bar ":..:" % 32
  \mark \markup \small \bold "I" b8^( d' b d') b^( d' b d')\stopTextSpan \bar ":|." % 33
  b2\downbow^\markup \italic "vib." d'\upbow^\markup \italic "vib." | % 34
  b1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 35
  \oneVoice \stemDown f8\downbow a b d' d' b a f | % 36
  \oneVoice \stemDown f8 a b d' d' b a^"*"^( f) \bar ":..:" % 37
  \oneVoice \stemDown f8\upbow a b d' d' b a f | % 38
  \oneVoice \stemDown f8 a b d' d' b a^"*"^( f) \bar ":..:" \break % 39
  \oneVoice \stemDown \tuplet 3/2 4 { f8\downbow a b d' b a f a b d' b a } \bar ":..:" % 40
  \oneVoice \stemDown \tuplet 3/2 4 { d'8\downbow b a f a b d' b a f a b } \bar ":..:" \break % 41
  \oneVoice \stemDown f8\downbow b a^"†" d' f b a d' \bar ":..:" % 42
  \oneVoice \stemDown b8\downbow f d'^"†" a b f d' a \bar ":..:" % 43
  \oneVoice \stemDown a8\downbow b f^"‡" d' a b f d' \bar ":..:" % 44
  \oneVoice \stemDown b8\downbow a d'^"‡" f b a d' f \bar ":..:" \break % 45
  \oneVoice \stemDown f8\downbow a b d' f a b d' \bar ":..:" % 46
  \oneVoice \stemDown d'8\downbow b a f d' b a f \bar ":|." % 47
  \voiceOne b1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 48
  \voiceOne \mark \markup \small \bold "3rd Position · A" c'2^1\downbow e'4\upbow( c') \bar ":..:" % 49
  \mark \markup \small \bold "B" c'2 e' \bar ":..:" % 50
  \mark \markup \small \bold "C" c'8^( e' c' e') c'^( e' c' e') \bar ":..:" \sheetBreak % 51
  \mark \markup \small \bold "D" c'4( e') c'( e') \bar ":..:" % 52
  \mark \markup \small \bold "E" c'8 e' c' e' c' e' c' e' \bar ":..:" \break % 53
  \mark \markup \small \bold "F" c'8^( e' c' e') c'^( e' c' e') \bar ":..:" % 54
  \mark \markup \small \bold "G" c'8^( e' c' e') c'^( e' c' e') \bar ":..:" \sheetBreak % 55
  \mark \markup \small \bold "H" \onString "Lift Fingers" c'8\startTextSpan^( e' c' e') c'^( e' c' e') \bar ":..:" % 56
  \mark \markup \small \bold "I" c'8^( e' c' e') c'^( e' c' e')\stopTextSpan \bar ":|." % 57
  c'2\downbow^\markup \italic "vib." e'\upbow^\markup \italic "vib." | % 58
  c'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 59
  \oneVoice \stemDown g8\downbow b c' e' e' c' b g | % 60
  \oneVoice \stemDown g8 b c' e' e' c' b^"*"^( g) \bar ":..:" % 61
  \oneVoice \stemDown g8\upbow b c' e' e' c' b g | % 62
  \oneVoice \stemDown g8 b c' e' e' c' b^"*"^( g) \bar ":..:" \break % 63
  \oneVoice \stemDown \tuplet 3/2 4 { g8\downbow b c' e' c' b g b c' e' c' b } \bar ":..:" % 64
  \oneVoice \stemDown \tuplet 3/2 4 { e'8\downbow c' b g b c' e' c' b g b c' } \bar ":..:" \break % 65
  \oneVoice \stemDown g8\downbow c' b^"†" e' g c' b e' \bar ":..:" % 66
  \oneVoice \stemDown c'8\downbow g e'^"†" b c' g e' b \bar ":..:" % 67
  \oneVoice \stemDown b8\downbow c' g^"‡" e' b c' g e' \bar ":..:" % 68
  \oneVoice \stemDown c'8\downbow b e'^"‡" g c' b e' g \bar ":..:" \break % 69
  \oneVoice \stemDown g8\downbow b c' e' g b c' e' \bar ":..:" % 70
  \oneVoice \stemDown e'8\downbow c' b g e' c' b g \bar ":|." % 71
  \voiceOne c'1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 72
  \voiceOne \mark \markup \small \bold "4th Position · A" d'2^1\downbow f'4\upbow( d') \bar ":..:" % 73
  \mark \markup \small \bold "B" d'2 f' \bar ":..:" % 74
  \mark \markup \small \bold "C" d'8^( f' d' f') d'^( f' d' f') \bar ":..:" \sheetBreak % 75
  \mark \markup \small \bold "D" d'4( f') d'( f') \bar ":..:" % 76
  \mark \markup \small \bold "E" d'8 f' d' f' d' f' d' f' \bar ":..:" \break % 77
  \mark \markup \small \bold "F" d'8^( f' d' f') d'^( f' d' f') \bar ":..:" % 78
  \mark \markup \small \bold "G" d'8^( f' d' f') d'^( f' d' f') \bar ":..:" \sheetBreak % 79
  \mark \markup \small \bold "H" \onString "Lift Fingers" d'8\startTextSpan^( f' d' f') d'^( f' d' f') \bar ":..:" % 80
  \mark \markup \small \bold "I" d'8^( f' d' f') d'^( f' d' f')\stopTextSpan \bar ":|." % 81
  d'2\downbow^\markup \italic "vib." f'\upbow^\markup \italic "vib." | % 82
  d'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 83
  \oneVoice \stemDown a8\downbow c' d' f' f' d' c' a | % 84
  \oneVoice \stemDown a8 c' d' f' f' d' c'^"*"^( a) \bar ":..:" % 85
  \oneVoice \stemDown a8\upbow c' d' f' f' d' c' a | % 86
  \oneVoice \stemDown a8 c' d' f' f' d' c'^"*"^( a) \bar ":..:" \break % 87
  \oneVoice \stemDown \tuplet 3/2 4 { a8\downbow c' d' f' d' c' a c' d' f' d' c' } \bar ":..:" % 88
  \oneVoice \stemDown \tuplet 3/2 4 { f'8\downbow d' c' a c' d' f' d' c' a c' d' } \bar ":..:" \break % 89
  \oneVoice \stemDown a8\downbow d' c'^"†" f' a d' c' f' \bar ":..:" % 90
  \oneVoice \stemDown d'8\downbow a f'^"†" c' d' a f' c' \bar ":..:" % 91
  \oneVoice \stemDown c'8\downbow d' a^"‡" f' c' d' a f' \bar ":..:" % 92
  \oneVoice \stemDown d'8\downbow c' f'^"‡" a d' c' f' a \bar ":..:" \break % 93
  \oneVoice \stemDown a8\downbow c' d' f' a c' d' f' \bar ":..:" % 94
  \oneVoice \stemDown f'8\downbow d' c' a f' d' c' a \bar ":|." % 95
  \voiceOne d'1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 96
  \voiceOne \mark \markup \small \bold "5th Position · A" e'2^1\downbow g'4\upbow( e') \bar ":..:" % 97
  \mark \markup \small \bold "B" e'2 g' \bar ":..:" % 98
  \mark \markup \small \bold "C" e'8^( g' e' g') e'^( g' e' g') \bar ":..:" \sheetBreak % 99
  \mark \markup \small \bold "D" e'4( g') e'( g') \bar ":..:" % 100
  \mark \markup \small \bold "E" e'8 g' e' g' e' g' e' g' \bar ":..:" \break % 101
  \mark \markup \small \bold "F" e'8^( g' e' g') e'^( g' e' g') \bar ":..:" % 102
  \mark \markup \small \bold "G" e'8^( g' e' g') e'^( g' e' g') \bar ":..:" \sheetBreak % 103
  \mark \markup \small \bold "H" \onString "Lift Fingers" e'8\startTextSpan^( g' e' g') e'^( g' e' g') \bar ":..:" % 104
  \mark \markup \small \bold "I" e'8^( g' e' g') e'^( g' e' g')\stopTextSpan \bar ":|." % 105
  e'2\downbow^\markup \italic "vib." g'\upbow^\markup \italic "vib." | % 106
  e'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 107
  \oneVoice \stemDown b8\downbow d' e' g' g' e' d' b | % 108
  \oneVoice \stemDown b8 d' e' g' g' e' d'^"*"^( b) \bar ":..:" % 109
  \oneVoice \stemDown b8\upbow d' e' g' g' e' d' b | % 110
  \oneVoice \stemDown b8 d' e' g' g' e' d'^"*"^( b) \bar ":..:" \break % 111
  \oneVoice \stemDown \tuplet 3/2 4 { b8\downbow d' e' g' e' d' b d' e' g' e' d' } \bar ":..:" % 112
  \oneVoice \stemDown \tuplet 3/2 4 { g'8\downbow e' d' b d' e' g' e' d' b d' e' } \bar ":..:" \break % 113
  \oneVoice \stemDown b8\downbow e' d'^"†" g' b e' d' g' \bar ":..:" % 114
  \oneVoice \stemDown e'8\downbow b g'^"†" d' e' b g' d' \bar ":..:" % 115
  \oneVoice \stemDown d'8\downbow e' b^"‡" g' d' e' b g' \bar ":..:" % 116
  \oneVoice \stemDown e'8\downbow d' g'^"‡" b e' d' g' b \bar ":..:" \break % 117
  \oneVoice \stemDown b8\downbow d' e' g' b d' e' g' \bar ":..:" % 118
  \oneVoice \stemDown g'8\downbow e' d' b g' e' d' b \bar ":|." % 119
  \voiceOne e'1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 120
  \voiceOne \mark \markup \small \bold "6th Position · A" f'2^1\downbow a'4\upbow( f') \bar ":..:" % 121
  \mark \markup \small \bold "B" f'2 a' \bar ":..:" % 122
  \mark \markup \small \bold "C" f'8^( a' f' a') f'^( a' f' a') \bar ":..:" \sheetBreak % 123
  \mark \markup \small \bold "D" f'4( a') f'( a') \bar ":..:" % 124
  \mark \markup \small \bold "E" f'8 a' f' a' f' a' f' a' \bar ":..:" \break % 125
  \mark \markup \small \bold "F" f'8^( a' f' a') f'^( a' f' a') \bar ":..:" % 126
  \mark \markup \small \bold "G" f'8^( a' f' a') f'^( a' f' a') \bar ":..:" \sheetBreak % 127
  \mark \markup \small \bold "H" \onString "Lift Fingers" f'8\startTextSpan^( a' f' a') f'^( a' f' a') \bar ":..:" % 128
  \mark \markup \small \bold "I" f'8^( a' f' a') f'^( a' f' a')\stopTextSpan \bar ":|." % 129
  f'2\downbow^\markup \italic "vib." a'\upbow^\markup \italic "vib." | % 130
  f'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 131
  \oneVoice \stemDown c'8\downbow e' f' a' a' f' e' c' | % 132
  \oneVoice \stemDown c'8 e' f' a' a' f' e'^"*"^( c') \bar ":..:" % 133
  \oneVoice \stemDown c'8\upbow e' f' a' a' f' e' c' | % 134
  \oneVoice \stemDown c'8 e' f' a' a' f' e'^"*"^( c') \bar ":..:" \break % 135
  \oneVoice \stemDown \tuplet 3/2 4 { c'8\downbow e' f' a' f' e' c' e' f' a' f' e' } \bar ":..:" % 136
  \oneVoice \stemDown \tuplet 3/2 4 { a'8\downbow f' e' c' e' f' a' f' e' c' e' f' } \bar ":..:" \break % 137
  \oneVoice \stemDown c'8\downbow f' e'^"†" a' c' f' e' a' \bar ":..:" % 138
  \oneVoice \stemDown f'8\downbow c' a'^"†" e' f' c' a' e' \bar ":..:" % 139
  \oneVoice \stemDown e'8\downbow f' c'^"‡" a' e' f' c' a' \bar ":..:" % 140
  \oneVoice \stemDown f'8\downbow e' a'^"‡" c' f' e' a' c' \bar ":..:" \break % 141
  \oneVoice \stemDown c'8\downbow e' f' a' c' e' f' a' \bar ":..:" % 142
  \oneVoice \stemDown a'8\downbow f' e' c' a' f' e' c' \bar ":|." % 143
  \voiceOne f'1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 144
  \voiceOne \mark \markup \small \bold "7th Position · A" g'2^1\downbow b'4\upbow( g') \bar ":..:" % 145
  \mark \markup \small \bold "B" g'2 b' \bar ":..:" % 146
  \mark \markup \small \bold "C" g'8^( b' g' b') g'^( b' g' b') \bar ":..:" \sheetBreak % 147
  \mark \markup \small \bold "D" g'4( b') g'( b') \bar ":..:" % 148
  \mark \markup \small \bold "E" g'8 b' g' b' g' b' g' b' \bar ":..:" \break % 149
  \mark \markup \small \bold "F" g'8^( b' g' b') g'^( b' g' b') \bar ":..:" % 150
  \mark \markup \small \bold "G" g'8^( b' g' b') g'^( b' g' b') \bar ":..:" \sheetBreak % 151
  \mark \markup \small \bold "H" \onString "Lift Fingers" g'8\startTextSpan^( b' g' b') g'^( b' g' b') \bar ":..:" % 152
  \mark \markup \small \bold "I" g'8^( b' g' b') g'^( b' g' b')\stopTextSpan \bar ":|." % 153
  g'2\downbow^\markup \italic "vib." b'\upbow^\markup \italic "vib." | % 154
  g'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 155
  \oneVoice \stemDown d'8\downbow f' g' b' b' g' f' d' | % 156
  \oneVoice \stemDown d'8 f' g' b' b' g' f'^"*"^( d') \bar ":..:" % 157
  \oneVoice \stemDown d'8\upbow f' g' b' b' g' f' d' | % 158
  \oneVoice \stemDown d'8 f' g' b' b' g' f'^"*"^( d') \bar ":..:" \break % 159
  \oneVoice \stemDown \tuplet 3/2 4 { d'8\downbow f' g' b' g' f' d' f' g' b' g' f' } \bar ":..:" % 160
  \oneVoice \stemDown \tuplet 3/2 4 { b'8\downbow g' f' d' f' g' b' g' f' d' f' g' } \bar ":..:" \break % 161
  \oneVoice \stemDown d'8\downbow g' f'^"†" b' d' g' f' b' \bar ":..:" % 162
  \oneVoice \stemDown g'8\downbow d' b'^"†" f' g' d' b' f' \bar ":..:" % 163
  \oneVoice \stemDown f'8\downbow g' d'^"‡" b' f' g' d' b' \bar ":..:" % 164
  \oneVoice \stemDown g'8\downbow f' b'^"‡" d' g' f' b' d' \bar ":..:" \break % 165
  \oneVoice \stemDown d'8\downbow f' g' b' d' f' g' b' \bar ":..:" % 166
  \oneVoice \stemDown b'8\downbow g' f' d' b' g' f' d' \bar ":|." % 167
  \voiceOne g'1^\markup \italic "vib." \bar "|." % 168
}

"viola-62-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  \bar ".|:"
  e4_2( g) g2 \bar ":..:" % 1
  e8_( g e g) e_( g e g) \bar ":..:" % 2
  e2 g \bar ":..:" \sheetBreak % 3
  e8 g e g e g e g \bar ":..:" % 4
  e4( g) e( g) \bar ":..:" \break % 5
  e8_( g e g) e_( g e g) \bar ":..:" % 6
  g8_( e g e) g_( e g e) \bar ":..:" \sheetBreak % 7
  e8_( g e g) e_( g e g) \bar ":..:" % 8
  g8_( e g e) g_( e g e) \bar ":|." % 9
  e2 g | % 10
  e1 \bar "||" \break \bar ".|:" % 11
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
  e1 \bar "||" \pageBreak \bar ".|:" % 24
  f4_2( a) a2 \bar ":..:" % 25
  f8_( a f a) f_( a f a) \bar ":..:" % 26
  f2 a \bar ":..:" \sheetBreak % 27
  f8 a f a f a f a \bar ":..:" % 28
  f4( a) f( a) \bar ":..:" \break % 29
  f8_( a f a) f_( a f a) \bar ":..:" % 30
  a8_( f a f) a_( f a f) \bar ":..:" \sheetBreak % 31
  f8_( a f a) f_( a f a) \bar ":..:" % 32
  a8_( f a f) a_( f a f) \bar ":|." % 33
  f2 a | % 34
  f1 \bar "||" \break \bar ".|:" % 35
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
  f1 \bar "||" \break \sheetPage \bar ".|:" % 48
  g4_2( b) b2 \bar ":..:" % 49
  g8_( b g b) g_( b g b) \bar ":..:" % 50
  g2 b \bar ":..:" \sheetBreak % 51
  g8 b g b g b g b \bar ":..:" % 52
  g4( b) g( b) \bar ":..:" \break % 53
  g8_( b g b) g_( b g b) \bar ":..:" % 54
  b8_( g b g) b_( g b g) \bar ":..:" \sheetBreak % 55
  g8_( b g b) g_( b g b) \bar ":..:" % 56
  b8_( g b g) b_( g b g) \bar ":|." % 57
  g2 b | % 58
  g1 \bar "||" \break \bar ".|:" % 59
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
  g1 \bar "||" \pageBreak \bar ".|:" % 72
  a4_2( c') c'2 \bar ":..:" % 73
  a8_( c' a c') a_( c' a c') \bar ":..:" % 74
  a2 c' \bar ":..:" \sheetBreak % 75
  a8 c' a c' a c' a c' \bar ":..:" % 76
  a4( c') a( c') \bar ":..:" \break % 77
  a8_( c' a c') a_( c' a c') \bar ":..:" % 78
  c'8_( a c' a) c'_( a c' a) \bar ":..:" \sheetBreak % 79
  a8_( c' a c') a_( c' a c') \bar ":..:" % 80
  c'8_( a c' a) c'_( a c' a) \bar ":|." % 81
  a2 c' | % 82
  a1 \bar "||" \break \bar ".|:" % 83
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
  a1 \bar "||" \break \sheetPage \bar ".|:" % 96
  b4_2( d') d'2 \bar ":..:" % 97
  b8_( d' b d') b_( d' b d') \bar ":..:" % 98
  b2 d' \bar ":..:" \sheetBreak % 99
  b8 d' b d' b d' b d' \bar ":..:" % 100
  b4( d') b( d') \bar ":..:" \break % 101
  b8_( d' b d') b_( d' b d') \bar ":..:" % 102
  d'8_( b d' b) d'_( b d' b) \bar ":..:" \sheetBreak % 103
  b8_( d' b d') b_( d' b d') \bar ":..:" % 104
  d'8_( b d' b) d'_( b d' b) \bar ":|." % 105
  b2 d' | % 106
  b1 \bar "||" \break \bar ".|:" % 107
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
  b1 \bar "||" \pageBreak \bar ".|:" % 120
  c'4_2( e') e'2 \bar ":..:" % 121
  c'8_( e' c' e') c'_( e' c' e') \bar ":..:" % 122
  c'2 e' \bar ":..:" \sheetBreak % 123
  c'8 e' c' e' c' e' c' e' \bar ":..:" % 124
  c'4( e') c'( e') \bar ":..:" \break % 125
  c'8_( e' c' e') c'_( e' c' e') \bar ":..:" % 126
  e'8_( c' e' c') e'_( c' e' c') \bar ":..:" \sheetBreak % 127
  c'8_( e' c' e') c'_( e' c' e') \bar ":..:" % 128
  e'8_( c' e' c') e'_( c' e' c') \bar ":|." % 129
  c'2 e' | % 130
  c'1 \bar "||" \break \bar ".|:" % 131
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
  c'1 \bar "||" \break \sheetPage \bar ".|:" % 144
  d'4_2( f') f'2 \bar ":..:" % 145
  d'8_( f' d' f') d'_( f' d' f') \bar ":..:" % 146
  d'2 f' \bar ":..:" \sheetBreak % 147
  d'8 f' d' f' d' f' d' f' \bar ":..:" % 148
  d'4( f') d'( f') \bar ":..:" \break % 149
  d'8_( f' d' f') d'_( f' d' f') \bar ":..:" % 150
  f'8_( d' f' d') f'_( d' f' d') \bar ":..:" \sheetBreak % 151
  d'8_( f' d' f') d'_( f' d' f') \bar ":..:" % 152
  f'8_( d' f' d') f'_( d' f' d') \bar ":|." % 153
  d'2 f' | % 154
  d'1 \bar "||" \break \bar ".|:" % 155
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
  d'1 \bar "|." % 168
}
