\version "2.24.4"

% Pattern VII, G and D Strings
% Written by generate.py; edit the rules there.

"viola-71" = \absolute {
  \clef alto \key c \major \numericTimeSignature \time 4/4
  \voiceOne
  \bar ".|:"
  \mark \markup \small \bold "1st Position · A" a'2^3\downbow b'4^4\upbow( a') \bar ":..:" % 1
  \mark \markup \small \bold "B" a'2 b' \bar ":..:" % 2
  \mark \markup \small \bold "C" a'8^( b' a' b') a'^( b' a' b') \bar ":..:" \sheetBreak % 3
  \mark \markup \small \bold "D" a'4( b') a'( b') \bar ":..:" % 4
  \mark \markup \small \bold "E" a'8 b' a' b' a' b' a' b' \bar ":..:" \break % 5
  \mark \markup \small \bold "F" a'8^( b' a' b') a'^( b' a' b') \bar ":..:" % 6
  \mark \markup \small \bold "G" a'8^( b' a' b') a'^( b' a' b') \bar ":..:" \sheetBreak % 7
  \mark \markup \small \bold "H" \onString "Lift Fingers" a'8\startTextSpan^( b' a' b') a'^( b' a' b') \bar ":..:" % 8
  \mark \markup \small \bold "I" a'8^( b' a' b') a'^( b' a' b')\stopTextSpan \bar ":|." % 9
  a'2\downbow^\markup \italic "vib." b'\upbow^\markup \italic "vib." | % 10
  a'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 11
  \oneVoice \stemDown a8\downbow b a' b' b' a' b a | % 12
  \oneVoice \stemDown a8 b a' b' b' a' b^"*"^( a) \bar ":..:" % 13
  \oneVoice \stemDown a8\upbow b a' b' b' a' b a | % 14
  \oneVoice \stemDown a8 b a' b' b' a' b^"*"^( a) \bar ":..:" \break % 15
  \oneVoice \stemDown \tuplet 3/2 4 { a8\downbow b a' b' a' b a b a' b' a' b } \bar ":..:" % 16
  \oneVoice \stemDown \tuplet 3/2 4 { b'8\downbow a' b a b a' b' a' b a b a' } \bar ":..:" \break % 17
  \oneVoice \stemDown a8\downbow a' b^"†" b' a a' b b' \bar ":..:" % 18
  \oneVoice \stemDown a'8\downbow a b'^"†" b a' a b' b \bar ":..:" % 19
  \oneVoice \stemDown b8\downbow a' a^"‡" b' b a' a b' \bar ":..:" % 20
  \oneVoice \stemDown a'8\downbow b b'^"‡" a a' b b' a \bar ":..:" \break % 21
  \oneVoice \stemDown a8\downbow b a' b' a b a' b' \bar ":..:" % 22
  \oneVoice \stemDown b'8\downbow a' b a b' a' b a \bar ":|." % 23
  \voiceOne a'1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 24
  \voiceOne \mark \markup \small \bold "2nd Position · A" b'2^3\downbow c''4^4\upbow( b') \bar ":..:" % 25
  \mark \markup \small \bold "B" b'2 c'' \bar ":..:" % 26
  \mark \markup \small \bold "C" b'8^( c'' b' c'') b'^( c'' b' c'') \bar ":..:" \sheetBreak % 27
  \mark \markup \small \bold "D" b'4( c'') b'( c'') \bar ":..:" % 28
  \mark \markup \small \bold "E" b'8 c'' b' c'' b' c'' b' c'' \bar ":..:" \break % 29
  \mark \markup \small \bold "F" b'8^( c'' b' c'') b'^( c'' b' c'') \bar ":..:" % 30
  \mark \markup \small \bold "G" b'8^( c'' b' c'') b'^( c'' b' c'') \bar ":..:" \sheetBreak % 31
  \mark \markup \small \bold "H" \onString "Lift Fingers" b'8\startTextSpan^( c'' b' c'') b'^( c'' b' c'') \bar ":..:" % 32
  \mark \markup \small \bold "I" b'8^( c'' b' c'') b'^( c'' b' c'')\stopTextSpan \bar ":|." % 33
  b'2\downbow^\markup \italic "vib." c''\upbow^\markup \italic "vib." | % 34
  b'1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 35
  \oneVoice \stemDown b8\downbow c' b' c'' c'' b' c' b | % 36
  \oneVoice \stemDown b8 c' b' c'' c'' b' c'^"*"^( b) \bar ":..:" % 37
  \oneVoice \stemDown b8\upbow c' b' c'' c'' b' c' b | % 38
  \oneVoice \stemDown b8 c' b' c'' c'' b' c'^"*"^( b) \bar ":..:" \break % 39
  \oneVoice \stemDown \tuplet 3/2 4 { b8\downbow c' b' c'' b' c' b c' b' c'' b' c' } \bar ":..:" % 40
  \oneVoice \stemDown \tuplet 3/2 4 { c''8\downbow b' c' b c' b' c'' b' c' b c' b' } \bar ":..:" \break % 41
  \oneVoice \stemDown b8\downbow b' c'^"†" c'' b b' c' c'' \bar ":..:" % 42
  \oneVoice \stemDown b'8\downbow b c''^"†" c' b' b c'' c' \bar ":..:" % 43
  \oneVoice \stemDown c'8\downbow b' b^"‡" c'' c' b' b c'' \bar ":..:" % 44
  \oneVoice \stemDown b'8\downbow c' c''^"‡" b b' c' c'' b \bar ":..:" \break % 45
  \oneVoice \stemDown b8\downbow c' b' c'' b c' b' c'' \bar ":..:" % 46
  \oneVoice \stemDown c''8\downbow b' c' b c'' b' c' b \bar ":|." % 47
  \voiceOne b'1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 48
  \voiceOne \mark \markup \small \bold "3rd Position · A" c''2^3\downbow d''4^4\upbow( c'') \bar ":..:" % 49
  \mark \markup \small \bold "B" c''2 d'' \bar ":..:" % 50
  \mark \markup \small \bold "C" c''8^( d'' c'' d'') c''^( d'' c'' d'') \bar ":..:" \sheetBreak % 51
  \mark \markup \small \bold "D" c''4( d'') c''( d'') \bar ":..:" % 52
  \mark \markup \small \bold "E" c''8 d'' c'' d'' c'' d'' c'' d'' \bar ":..:" \break % 53
  \mark \markup \small \bold "F" c''8^( d'' c'' d'') c''^( d'' c'' d'') \bar ":..:" % 54
  \mark \markup \small \bold "G" c''8^( d'' c'' d'') c''^( d'' c'' d'') \bar ":..:" \sheetBreak % 55
  \mark \markup \small \bold "H" \onString "Lift Fingers" c''8\startTextSpan^( d'' c'' d'') c''^( d'' c'' d'') \bar ":..:" % 56
  \mark \markup \small \bold "I" c''8^( d'' c'' d'') c''^( d'' c'' d'')\stopTextSpan \bar ":|." % 57
  c''2\downbow^\markup \italic "vib." d''\upbow^\markup \italic "vib." | % 58
  c''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 59
  \oneVoice \stemDown c'8\downbow d' c'' d'' d'' c'' d' c' | % 60
  \oneVoice \stemDown c'8 d' c'' d'' d'' c'' d'^"*"^( c') \bar ":..:" % 61
  \oneVoice \stemDown c'8\upbow d' c'' d'' d'' c'' d' c' | % 62
  \oneVoice \stemDown c'8 d' c'' d'' d'' c'' d'^"*"^( c') \bar ":..:" \break % 63
  \oneVoice \stemDown \tuplet 3/2 4 { c'8\downbow d' c'' d'' c'' d' c' d' c'' d'' c'' d' } \bar ":..:" % 64
  \oneVoice \stemDown \tuplet 3/2 4 { d''8\downbow c'' d' c' d' c'' d'' c'' d' c' d' c'' } \bar ":..:" \break % 65
  \oneVoice \stemDown c'8\downbow c'' d'^"†" d'' c' c'' d' d'' \bar ":..:" % 66
  \oneVoice \stemDown c''8\downbow c' d''^"†" d' c'' c' d'' d' \bar ":..:" % 67
  \oneVoice \stemDown d'8\downbow c'' c'^"‡" d'' d' c'' c' d'' \bar ":..:" % 68
  \oneVoice \stemDown c''8\downbow d' d''^"‡" c' c'' d' d'' c' \bar ":..:" \break % 69
  \oneVoice \stemDown c'8\downbow d' c'' d'' c' d' c'' d'' \bar ":..:" % 70
  \oneVoice \stemDown d''8\downbow c'' d' c' d'' c'' d' c' \bar ":|." % 71
  \voiceOne c''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 72
  \voiceOne \mark \markup \small \bold "4th Position · A" d''2^3\downbow e''4^4\upbow( d'') \bar ":..:" % 73
  \mark \markup \small \bold "B" d''2 e'' \bar ":..:" % 74
  \mark \markup \small \bold "C" d''8^( e'' d'' e'') d''^( e'' d'' e'') \bar ":..:" \sheetBreak % 75
  \mark \markup \small \bold "D" d''4( e'') d''( e'') \bar ":..:" % 76
  \mark \markup \small \bold "E" d''8 e'' d'' e'' d'' e'' d'' e'' \bar ":..:" \break % 77
  \mark \markup \small \bold "F" d''8^( e'' d'' e'') d''^( e'' d'' e'') \bar ":..:" % 78
  \mark \markup \small \bold "G" d''8^( e'' d'' e'') d''^( e'' d'' e'') \bar ":..:" \sheetBreak % 79
  \mark \markup \small \bold "H" \onString "Lift Fingers" d''8\startTextSpan^( e'' d'' e'') d''^( e'' d'' e'') \bar ":..:" % 80
  \mark \markup \small \bold "I" d''8^( e'' d'' e'') d''^( e'' d'' e'')\stopTextSpan \bar ":|." % 81
  d''2\downbow^\markup \italic "vib." e''\upbow^\markup \italic "vib." | % 82
  d''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 83
  \oneVoice \stemDown d'8\downbow e' d'' e'' e'' d'' e' d' | % 84
  \oneVoice \stemDown d'8 e' d'' e'' e'' d'' e'^"*"^( d') \bar ":..:" % 85
  \oneVoice \stemDown d'8\upbow e' d'' e'' e'' d'' e' d' | % 86
  \oneVoice \stemDown d'8 e' d'' e'' e'' d'' e'^"*"^( d') \bar ":..:" \break % 87
  \oneVoice \stemDown \tuplet 3/2 4 { d'8\downbow e' d'' e'' d'' e' d' e' d'' e'' d'' e' } \bar ":..:" % 88
  \oneVoice \stemDown \tuplet 3/2 4 { e''8\downbow d'' e' d' e' d'' e'' d'' e' d' e' d'' } \bar ":..:" \break % 89
  \oneVoice \stemDown d'8\downbow d'' e'^"†" e'' d' d'' e' e'' \bar ":..:" % 90
  \oneVoice \stemDown d''8\downbow d' e''^"†" e' d'' d' e'' e' \bar ":..:" % 91
  \oneVoice \stemDown e'8\downbow d'' d'^"‡" e'' e' d'' d' e'' \bar ":..:" % 92
  \oneVoice \stemDown d''8\downbow e' e''^"‡" d' d'' e' e'' d' \bar ":..:" \break % 93
  \oneVoice \stemDown d'8\downbow e' d'' e'' d' e' d'' e'' \bar ":..:" % 94
  \oneVoice \stemDown e''8\downbow d'' e' d' e'' d'' e' d' \bar ":|." % 95
  \voiceOne d''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 96
  \voiceOne \mark \markup \small \bold "5th Position · A" e''2^3\downbow f''4^4\upbow( e'') \bar ":..:" % 97
  \mark \markup \small \bold "B" e''2 f'' \bar ":..:" % 98
  \mark \markup \small \bold "C" e''8^( f'' e'' f'') e''^( f'' e'' f'') \bar ":..:" \sheetBreak % 99
  \mark \markup \small \bold "D" e''4( f'') e''( f'') \bar ":..:" % 100
  \mark \markup \small \bold "E" e''8 f'' e'' f'' e'' f'' e'' f'' \bar ":..:" \break % 101
  \mark \markup \small \bold "F" e''8^( f'' e'' f'') e''^( f'' e'' f'') \bar ":..:" % 102
  \mark \markup \small \bold "G" e''8^( f'' e'' f'') e''^( f'' e'' f'') \bar ":..:" \sheetBreak % 103
  \mark \markup \small \bold "H" \onString "Lift Fingers" e''8\startTextSpan^( f'' e'' f'') e''^( f'' e'' f'') \bar ":..:" % 104
  \mark \markup \small \bold "I" e''8^( f'' e'' f'') e''^( f'' e'' f'')\stopTextSpan \bar ":|." % 105
  e''2\downbow^\markup \italic "vib." f''\upbow^\markup \italic "vib." | % 106
  e''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 107
  \oneVoice \stemDown e'8\downbow f' e'' f'' f'' e'' f' e' | % 108
  \oneVoice \stemDown e'8 f' e'' f'' f'' e'' f'^"*"^( e') \bar ":..:" % 109
  \oneVoice \stemDown e'8\upbow f' e'' f'' f'' e'' f' e' | % 110
  \oneVoice \stemDown e'8 f' e'' f'' f'' e'' f'^"*"^( e') \bar ":..:" \break % 111
  \oneVoice \stemDown \tuplet 3/2 4 { e'8\downbow f' e'' f'' e'' f' e' f' e'' f'' e'' f' } \bar ":..:" % 112
  \oneVoice \stemDown \tuplet 3/2 4 { f''8\downbow e'' f' e' f' e'' f'' e'' f' e' f' e'' } \bar ":..:" \break % 113
  \oneVoice \stemDown e'8\downbow e'' f'^"†" f'' e' e'' f' f'' \bar ":..:" % 114
  \oneVoice \stemDown e''8\downbow e' f''^"†" f' e'' e' f'' f' \bar ":..:" % 115
  \oneVoice \stemDown f'8\downbow e'' e'^"‡" f'' f' e'' e' f'' \bar ":..:" % 116
  \oneVoice \stemDown e''8\downbow f' f''^"‡" e' e'' f' f'' e' \bar ":..:" \break % 117
  \oneVoice \stemDown e'8\downbow f' e'' f'' e' f' e'' f'' \bar ":..:" % 118
  \oneVoice \stemDown f''8\downbow e'' f' e' f'' e'' f' e' \bar ":|." % 119
  \voiceOne e''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 120
  \voiceOne \mark \markup \small \bold "6th Position · A" f''2^3\downbow g''4^4\upbow( f'') \bar ":..:" % 121
  \mark \markup \small \bold "B" f''2 g'' \bar ":..:" % 122
  \mark \markup \small \bold "C" f''8^( g'' f'' g'') f''^( g'' f'' g'') \bar ":..:" \sheetBreak % 123
  \mark \markup \small \bold "D" f''4( g'') f''( g'') \bar ":..:" % 124
  \mark \markup \small \bold "E" f''8 g'' f'' g'' f'' g'' f'' g'' \bar ":..:" \break % 125
  \mark \markup \small \bold "F" f''8^( g'' f'' g'') f''^( g'' f'' g'') \bar ":..:" % 126
  \mark \markup \small \bold "G" f''8^( g'' f'' g'') f''^( g'' f'' g'') \bar ":..:" \sheetBreak % 127
  \mark \markup \small \bold "H" \onString "Lift Fingers" f''8\startTextSpan^( g'' f'' g'') f''^( g'' f'' g'') \bar ":..:" % 128
  \mark \markup \small \bold "I" f''8^( g'' f'' g'') f''^( g'' f'' g'')\stopTextSpan \bar ":|." % 129
  f''2\downbow^\markup \italic "vib." g''\upbow^\markup \italic "vib." | % 130
  f''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 131
  \oneVoice \stemDown f'8\downbow g' f'' g'' g'' f'' g' f' | % 132
  \oneVoice \stemDown f'8 g' f'' g'' g'' f'' g'^"*"^( f') \bar ":..:" % 133
  \oneVoice \stemDown f'8\upbow g' f'' g'' g'' f'' g' f' | % 134
  \oneVoice \stemDown f'8 g' f'' g'' g'' f'' g'^"*"^( f') \bar ":..:" \break % 135
  \oneVoice \stemDown \tuplet 3/2 4 { f'8\downbow g' f'' g'' f'' g' f' g' f'' g'' f'' g' } \bar ":..:" % 136
  \oneVoice \stemDown \tuplet 3/2 4 { g''8\downbow f'' g' f' g' f'' g'' f'' g' f' g' f'' } \bar ":..:" \break % 137
  \oneVoice \stemDown f'8\downbow f'' g'^"†" g'' f' f'' g' g'' \bar ":..:" % 138
  \oneVoice \stemDown f''8\downbow f' g''^"†" g' f'' f' g'' g' \bar ":..:" % 139
  \oneVoice \stemDown g'8\downbow f'' f'^"‡" g'' g' f'' f' g'' \bar ":..:" % 140
  \oneVoice \stemDown f''8\downbow g' g''^"‡" f' f'' g' g'' f' \bar ":..:" \break % 141
  \oneVoice \stemDown f'8\downbow g' f'' g'' f' g' f'' g'' \bar ":..:" % 142
  \oneVoice \stemDown g''8\downbow f'' g' f' g'' f'' g' f' \bar ":|." % 143
  \voiceOne f''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 144
  \voiceOne \clef treble \mark \markup \small \bold "7th Position · A" g''2^3\downbow a''4^4\upbow( g'') \bar ":..:" % 145
  \mark \markup \small \bold "B" g''2 a'' \bar ":..:" % 146
  \mark \markup \small \bold "C" g''8^( a'' g'' a'') g''^( a'' g'' a'') \bar ":..:" \sheetBreak % 147
  \mark \markup \small \bold "D" g''4( a'') g''( a'') \bar ":..:" % 148
  \mark \markup \small \bold "E" g''8 a'' g'' a'' g'' a'' g'' a'' \bar ":..:" \break % 149
  \mark \markup \small \bold "F" g''8^( a'' g'' a'') g''^( a'' g'' a'') \bar ":..:" % 150
  \mark \markup \small \bold "G" g''8^( a'' g'' a'') g''^( a'' g'' a'') \bar ":..:" \sheetBreak % 151
  \mark \markup \small \bold "H" \onString "Lift Fingers" g''8\startTextSpan^( a'' g'' a'') g''^( a'' g'' a'') \bar ":..:" % 152
  \mark \markup \small \bold "I" g''8^( a'' g'' a'') g''^( a'' g'' a'')\stopTextSpan \bar ":|." % 153
  g''2\downbow^\markup \italic "vib." a''\upbow^\markup \italic "vib." | % 154
  g''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 155
  \oneVoice \stemDown g'8\downbow a' g'' a'' a'' g'' a' g' | % 156
  \oneVoice \stemDown g'8 a' g'' a'' a'' g'' a'^"*"^( g') \bar ":..:" % 157
  \oneVoice \stemDown g'8\upbow a' g'' a'' a'' g'' a' g' | % 158
  \oneVoice \stemDown g'8 a' g'' a'' a'' g'' a'^"*"^( g') \bar ":..:" \break % 159
  \oneVoice \stemDown \tuplet 3/2 4 { g'8\downbow a' g'' a'' g'' a' g' a' g'' a'' g'' a' } \bar ":..:" % 160
  \oneVoice \stemDown \tuplet 3/2 4 { a''8\downbow g'' a' g' a' g'' a'' g'' a' g' a' g'' } \bar ":..:" \break % 161
  \oneVoice \stemDown g'8\downbow g'' a'^"†" a'' g' g'' a' a'' \bar ":..:" % 162
  \oneVoice \stemDown g''8\downbow g' a''^"†" a' g'' g' a'' a' \bar ":..:" % 163
  \oneVoice \stemDown a'8\downbow g'' g'^"‡" a'' a' g'' g' a'' \bar ":..:" % 164
  \oneVoice \stemDown g''8\downbow a' a''^"‡" g' g'' a' a'' g' \bar ":..:" \break % 165
  \oneVoice \stemDown g'8\downbow a' g'' a'' g' a' g'' a'' \bar ":..:" % 166
  \oneVoice \stemDown a''8\downbow g'' a' g' a'' g'' a' g' \bar ":|." % 167
  \voiceOne g''1^\markup \italic "vib." \bar "|." % 168
}

"viola-71-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  \bar ".|:"
  a4_1( b)_2 b2 \bar ":..:" % 1
  a8_( b a b) a_( b a b) \bar ":..:" % 2
  a2 b \bar ":..:" \sheetBreak % 3
  a8 b a b a b a b \bar ":..:" % 4
  a4( b) a( b) \bar ":..:" \break % 5
  a8_( b a b) a_( b a b) \bar ":..:" % 6
  b8_( a b a) b_( a b a) \bar ":..:" \sheetBreak % 7
  a8_( b a b) a_( b a b) \bar ":..:" % 8
  b8_( a b a) b_( a b a) \bar ":|." % 9
  a2 b | % 10
  a1 \bar "||" \break \bar ".|:" % 11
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
  a1 \bar "||" \pageBreak \bar ".|:" % 24
  b4_1( c')_2 c'2 \bar ":..:" % 25
  b8_( c' b c') b_( c' b c') \bar ":..:" % 26
  b2 c' \bar ":..:" \sheetBreak % 27
  b8 c' b c' b c' b c' \bar ":..:" % 28
  b4( c') b( c') \bar ":..:" \break % 29
  b8_( c' b c') b_( c' b c') \bar ":..:" % 30
  c'8_( b c' b) c'_( b c' b) \bar ":..:" \sheetBreak % 31
  b8_( c' b c') b_( c' b c') \bar ":..:" % 32
  c'8_( b c' b) c'_( b c' b) \bar ":|." % 33
  b2 c' | % 34
  b1 \bar "||" \break \bar ".|:" % 35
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
  b1 \bar "||" \break \sheetPage \bar ".|:" % 48
  c'4_1( d')_2 d'2 \bar ":..:" % 49
  c'8_( d' c' d') c'_( d' c' d') \bar ":..:" % 50
  c'2 d' \bar ":..:" \sheetBreak % 51
  c'8 d' c' d' c' d' c' d' \bar ":..:" % 52
  c'4( d') c'( d') \bar ":..:" \break % 53
  c'8_( d' c' d') c'_( d' c' d') \bar ":..:" % 54
  d'8_( c' d' c') d'_( c' d' c') \bar ":..:" \sheetBreak % 55
  c'8_( d' c' d') c'_( d' c' d') \bar ":..:" % 56
  d'8_( c' d' c') d'_( c' d' c') \bar ":|." % 57
  c'2 d' | % 58
  c'1 \bar "||" \break \bar ".|:" % 59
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
  c'1 \bar "||" \pageBreak \bar ".|:" % 72
  d'4_1( e')_2 e'2 \bar ":..:" % 73
  d'8_( e' d' e') d'_( e' d' e') \bar ":..:" % 74
  d'2 e' \bar ":..:" \sheetBreak % 75
  d'8 e' d' e' d' e' d' e' \bar ":..:" % 76
  d'4( e') d'( e') \bar ":..:" \break % 77
  d'8_( e' d' e') d'_( e' d' e') \bar ":..:" % 78
  e'8_( d' e' d') e'_( d' e' d') \bar ":..:" \sheetBreak % 79
  d'8_( e' d' e') d'_( e' d' e') \bar ":..:" % 80
  e'8_( d' e' d') e'_( d' e' d') \bar ":|." % 81
  d'2 e' | % 82
  d'1 \bar "||" \break \bar ".|:" % 83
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
  d'1 \bar "||" \break \sheetPage \bar ".|:" % 96
  e'4_1( f')_2 f'2 \bar ":..:" % 97
  e'8_( f' e' f') e'_( f' e' f') \bar ":..:" % 98
  e'2 f' \bar ":..:" \sheetBreak % 99
  e'8 f' e' f' e' f' e' f' \bar ":..:" % 100
  e'4( f') e'( f') \bar ":..:" \break % 101
  e'8_( f' e' f') e'_( f' e' f') \bar ":..:" % 102
  f'8_( e' f' e') f'_( e' f' e') \bar ":..:" \sheetBreak % 103
  e'8_( f' e' f') e'_( f' e' f') \bar ":..:" % 104
  f'8_( e' f' e') f'_( e' f' e') \bar ":|." % 105
  e'2 f' | % 106
  e'1 \bar "||" \break \bar ".|:" % 107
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
  e'1 \bar "||" \pageBreak \bar ".|:" % 120
  f'4_1( g')_2 g'2 \bar ":..:" % 121
  f'8_( g' f' g') f'_( g' f' g') \bar ":..:" % 122
  f'2 g' \bar ":..:" \sheetBreak % 123
  f'8 g' f' g' f' g' f' g' \bar ":..:" % 124
  f'4( g') f'( g') \bar ":..:" \break % 125
  f'8_( g' f' g') f'_( g' f' g') \bar ":..:" % 126
  g'8_( f' g' f') g'_( f' g' f') \bar ":..:" \sheetBreak % 127
  f'8_( g' f' g') f'_( g' f' g') \bar ":..:" % 128
  g'8_( f' g' f') g'_( f' g' f') \bar ":|." % 129
  f'2 g' | % 130
  f'1 \bar "||" \break \bar ".|:" % 131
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
  f'1 \bar "||" \break \sheetPage \bar ".|:" % 144
  g'4_1( a')_2 a'2 \bar ":..:" % 145
  g'8_( a' g' a') g'_( a' g' a') \bar ":..:" % 146
  g'2 a' \bar ":..:" \sheetBreak % 147
  g'8 a' g' a' g' a' g' a' \bar ":..:" % 148
  g'4( a') g'( a') \bar ":..:" \break % 149
  g'8_( a' g' a') g'_( a' g' a') \bar ":..:" % 150
  a'8_( g' a' g') a'_( g' a' g') \bar ":..:" \sheetBreak % 151
  g'8_( a' g' a') g'_( a' g' a') \bar ":..:" % 152
  a'8_( g' a' g') a'_( g' a' g') \bar ":|." % 153
  g'2 a' | % 154
  g'1 \bar "||" \break \bar ".|:" % 155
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
  g'1 \bar "|." % 168
}
