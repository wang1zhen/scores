\version "2.24.4"

% Pattern VII, A and E Strings
% Written by generate.py; edit the rules there.

"violin-73" = \absolute {
  \clef treble \key c \major \numericTimeSignature \time 4/4
  \voiceOne
  \bar ".|:"
  \mark \markup \small \bold "1st Position · A" b''2^3\downbow c'''4^4\upbow( b'') \bar ":..:" % 1
  \mark \markup \small \bold "B" b''2 c''' \bar ":..:" % 2
  \mark \markup \small \bold "C" b''8^( c''' b'' c''') b''^( c''' b'' c''') \bar ":..:" \sheetBreak % 3
  \mark \markup \small \bold "D" b''4( c''') b''( c''') \bar ":..:" % 4
  \mark \markup \small \bold "E" b''8 c''' b'' c''' b'' c''' b'' c''' \bar ":..:" \break % 5
  \mark \markup \small \bold "F" b''8^( c''' b'' c''') b''^( c''' b'' c''') \bar ":..:" % 6
  \mark \markup \small \bold "G" b''8^( c''' b'' c''') b''^( c''' b'' c''') \bar ":..:" \sheetBreak % 7
  \mark \markup \small \bold "H" \onString "Lift Fingers" b''8\startTextSpan^( c''' b'' c''') b''^( c''' b'' c''') \bar ":..:" % 8
  \mark \markup \small \bold "I" b''8^( c''' b'' c''') b''^( c''' b'' c''')\stopTextSpan \bar ":|." % 9
  b''2\downbow^\markup \italic "vib." c'''\upbow^\markup \italic "vib." | % 10
  b''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 11
  \oneVoice \stemDown b'8\downbow c'' b'' c''' c''' b'' c'' b' | % 12
  \oneVoice \stemDown b'8 c'' b'' c''' c''' b'' c''^"*"^( b') \bar ":..:" % 13
  \oneVoice \stemDown b'8\upbow c'' b'' c''' c''' b'' c'' b' | % 14
  \oneVoice \stemDown b'8 c'' b'' c''' c''' b'' c''^"*"^( b') \bar ":..:" \break % 15
  \oneVoice \stemDown \tuplet 3/2 4 { b'8\downbow c'' b'' c''' b'' c'' b' c'' b'' c''' b'' c'' } \bar ":..:" % 16
  \oneVoice \stemDown \tuplet 3/2 4 { c'''8\downbow b'' c'' b' c'' b'' c''' b'' c'' b' c'' b'' } \bar ":..:" \break % 17
  \oneVoice \stemDown b'8\downbow b'' c''^"†" c''' b' b'' c'' c''' \bar ":..:" % 18
  \oneVoice \stemDown b''8\downbow b' c'''^"†" c'' b'' b' c''' c'' \bar ":..:" % 19
  \oneVoice \stemDown c''8\downbow b'' b'^"‡" c''' c'' b'' b' c''' \bar ":..:" % 20
  \oneVoice \stemDown b''8\downbow c'' c'''^"‡" b' b'' c'' c''' b' \bar ":..:" \break % 21
  \oneVoice \stemDown b'8\downbow c'' b'' c''' b' c'' b'' c''' \bar ":..:" % 22
  \oneVoice \stemDown c'''8\downbow b'' c'' b' c''' b'' c'' b' \bar ":|." % 23
  \voiceOne b''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 24
  \voiceOne \mark \markup \small \bold "2nd Position · A" c'''2^3\downbow d'''4^4\upbow( c''') \bar ":..:" % 25
  \mark \markup \small \bold "B" c'''2 d''' \bar ":..:" % 26
  \mark \markup \small \bold "C" c'''8^( d''' c''' d''') c'''^( d''' c''' d''') \bar ":..:" \sheetBreak % 27
  \mark \markup \small \bold "D" c'''4( d''') c'''( d''') \bar ":..:" % 28
  \mark \markup \small \bold "E" c'''8 d''' c''' d''' c''' d''' c''' d''' \bar ":..:" \break % 29
  \mark \markup \small \bold "F" c'''8^( d''' c''' d''') c'''^( d''' c''' d''') \bar ":..:" % 30
  \mark \markup \small \bold "G" c'''8^( d''' c''' d''') c'''^( d''' c''' d''') \bar ":..:" \sheetBreak % 31
  \mark \markup \small \bold "H" \onString "Lift Fingers" c'''8\startTextSpan^( d''' c''' d''') c'''^( d''' c''' d''') \bar ":..:" % 32
  \mark \markup \small \bold "I" c'''8^( d''' c''' d''') c'''^( d''' c''' d''')\stopTextSpan \bar ":|." % 33
  c'''2\downbow^\markup \italic "vib." d'''\upbow^\markup \italic "vib." | % 34
  c'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 35
  \oneVoice \stemDown c''8\downbow d'' c''' d''' d''' c''' d'' c'' | % 36
  \oneVoice \stemDown c''8 d'' c''' d''' d''' c''' d''^"*"^( c'') \bar ":..:" % 37
  \oneVoice \stemDown c''8\upbow d'' c''' d''' d''' c''' d'' c'' | % 38
  \oneVoice \stemDown c''8 d'' c''' d''' d''' c''' d''^"*"^( c'') \bar ":..:" \break % 39
  \oneVoice \stemDown \tuplet 3/2 4 { c''8\downbow d'' c''' d''' c''' d'' c'' d'' c''' d''' c''' d'' } \bar ":..:" % 40
  \oneVoice \stemDown \tuplet 3/2 4 { d'''8\downbow c''' d'' c'' d'' c''' d''' c''' d'' c'' d'' c''' } \bar ":..:" \break % 41
  \oneVoice \stemDown c''8\downbow c''' d''^"†" d''' c'' c''' d'' d''' \bar ":..:" % 42
  \oneVoice \stemDown c'''8\downbow c'' d'''^"†" d'' c''' c'' d''' d'' \bar ":..:" % 43
  \oneVoice \stemDown d''8\downbow c''' c''^"‡" d''' d'' c''' c'' d''' \bar ":..:" % 44
  \oneVoice \stemDown c'''8\downbow d'' d'''^"‡" c'' c''' d'' d''' c'' \bar ":..:" \break % 45
  \oneVoice \stemDown c''8\downbow d'' c''' d''' c'' d'' c''' d''' \bar ":..:" % 46
  \oneVoice \stemDown d'''8\downbow c''' d'' c'' d''' c''' d'' c'' \bar ":|." % 47
  \voiceOne c'''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 48
  \voiceOne \mark \markup \small \bold "3rd Position · A" d'''2^3\downbow e'''4^4\upbow( d''') \bar ":..:" % 49
  \mark \markup \small \bold "B" d'''2 e''' \bar ":..:" % 50
  \mark \markup \small \bold "C" d'''8^( e''' d''' e''') d'''^( e''' d''' e''') \bar ":..:" \sheetBreak % 51
  \mark \markup \small \bold "D" d'''4( e''') d'''( e''') \bar ":..:" % 52
  \mark \markup \small \bold "E" d'''8 e''' d''' e''' d''' e''' d''' e''' \bar ":..:" \break % 53
  \mark \markup \small \bold "F" d'''8^( e''' d''' e''') d'''^( e''' d''' e''') \bar ":..:" % 54
  \mark \markup \small \bold "G" d'''8^( e''' d''' e''') d'''^( e''' d''' e''') \bar ":..:" \sheetBreak % 55
  \mark \markup \small \bold "H" \onString "Lift Fingers" d'''8\startTextSpan^( e''' d''' e''') d'''^( e''' d''' e''') \bar ":..:" % 56
  \mark \markup \small \bold "I" d'''8^( e''' d''' e''') d'''^( e''' d''' e''')\stopTextSpan \bar ":|." % 57
  d'''2\downbow^\markup \italic "vib." e'''\upbow^\markup \italic "vib." | % 58
  d'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 59
  \oneVoice \stemDown d''8\downbow e'' d''' e''' e''' d''' e'' d'' | % 60
  \oneVoice \stemDown d''8 e'' d''' e''' e''' d''' e''^"*"^( d'') \bar ":..:" % 61
  \oneVoice \stemDown d''8\upbow e'' d''' e''' e''' d''' e'' d'' | % 62
  \oneVoice \stemDown d''8 e'' d''' e''' e''' d''' e''^"*"^( d'') \bar ":..:" \break % 63
  \oneVoice \stemDown \tuplet 3/2 4 { d''8\downbow e'' d''' e''' d''' e'' d'' e'' d''' e''' d''' e'' } \bar ":..:" % 64
  \oneVoice \stemDown \tuplet 3/2 4 { e'''8\downbow d''' e'' d'' e'' d''' e''' d''' e'' d'' e'' d''' } \bar ":..:" \break % 65
  \oneVoice \stemDown d''8\downbow d''' e''^"†" e''' d'' d''' e'' e''' \bar ":..:" % 66
  \oneVoice \stemDown d'''8\downbow d'' e'''^"†" e'' d''' d'' e''' e'' \bar ":..:" % 67
  \oneVoice \stemDown e''8\downbow d''' d''^"‡" e''' e'' d''' d'' e''' \bar ":..:" % 68
  \oneVoice \stemDown d'''8\downbow e'' e'''^"‡" d'' d''' e'' e''' d'' \bar ":..:" \break % 69
  \oneVoice \stemDown d''8\downbow e'' d''' e''' d'' e'' d''' e''' \bar ":..:" % 70
  \oneVoice \stemDown e'''8\downbow d''' e'' d'' e''' d''' e'' d'' \bar ":|." % 71
  \voiceOne d'''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 72
  \voiceOne \mark \markup \small \bold "4th Position · A" e'''2^3\downbow f'''4^4\upbow( e''') \bar ":..:" % 73
  \mark \markup \small \bold "B" e'''2 f''' \bar ":..:" % 74
  \mark \markup \small \bold "C" e'''8^( f''' e''' f''') e'''^( f''' e''' f''') \bar ":..:" \sheetBreak % 75
  \mark \markup \small \bold "D" e'''4( f''') e'''( f''') \bar ":..:" % 76
  \mark \markup \small \bold "E" e'''8 f''' e''' f''' e''' f''' e''' f''' \bar ":..:" \break % 77
  \mark \markup \small \bold "F" e'''8^( f''' e''' f''') e'''^( f''' e''' f''') \bar ":..:" % 78
  \mark \markup \small \bold "G" e'''8^( f''' e''' f''') e'''^( f''' e''' f''') \bar ":..:" \sheetBreak % 79
  \mark \markup \small \bold "H" \onString "Lift Fingers" e'''8\startTextSpan^( f''' e''' f''') e'''^( f''' e''' f''') \bar ":..:" % 80
  \mark \markup \small \bold "I" e'''8^( f''' e''' f''') e'''^( f''' e''' f''')\stopTextSpan \bar ":|." % 81
  e'''2\downbow^\markup \italic "vib." f'''\upbow^\markup \italic "vib." | % 82
  e'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 83
  \oneVoice \stemDown e''8\downbow f'' e''' f''' f''' e''' f'' e'' | % 84
  \oneVoice \stemDown e''8 f'' e''' f''' f''' e''' f''^"*"^( e'') \bar ":..:" % 85
  \oneVoice \stemDown e''8\upbow f'' e''' f''' f''' e''' f'' e'' | % 86
  \oneVoice \stemDown e''8 f'' e''' f''' f''' e''' f''^"*"^( e'') \bar ":..:" \break % 87
  \oneVoice \stemDown \tuplet 3/2 4 { e''8\downbow f'' e''' f''' e''' f'' e'' f'' e''' f''' e''' f'' } \bar ":..:" % 88
  \oneVoice \stemDown \tuplet 3/2 4 { f'''8\downbow e''' f'' e'' f'' e''' f''' e''' f'' e'' f'' e''' } \bar ":..:" \break % 89
  \oneVoice \stemDown e''8\downbow e''' f''^"†" f''' e'' e''' f'' f''' \bar ":..:" % 90
  \oneVoice \stemDown e'''8\downbow e'' f'''^"†" f'' e''' e'' f''' f'' \bar ":..:" % 91
  \oneVoice \stemDown f''8\downbow e''' e''^"‡" f''' f'' e''' e'' f''' \bar ":..:" % 92
  \oneVoice \stemDown e'''8\downbow f'' f'''^"‡" e'' e''' f'' f''' e'' \bar ":..:" \break % 93
  \oneVoice \stemDown e''8\downbow f'' e''' f''' e'' f'' e''' f''' \bar ":..:" % 94
  \oneVoice \stemDown f'''8\downbow e''' f'' e'' f''' e''' f'' e'' \bar ":|." % 95
  \voiceOne e'''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 96
  \voiceOne \mark \markup \small \bold "5th Position · A" f'''2^3\downbow g'''4^4\upbow( f''') \bar ":..:" % 97
  \mark \markup \small \bold "B" f'''2 g''' \bar ":..:" % 98
  \mark \markup \small \bold "C" f'''8^( g''' f''' g''') f'''^( g''' f''' g''') \bar ":..:" \sheetBreak % 99
  \mark \markup \small \bold "D" f'''4( g''') f'''( g''') \bar ":..:" % 100
  \mark \markup \small \bold "E" f'''8 g''' f''' g''' f''' g''' f''' g''' \bar ":..:" \break % 101
  \mark \markup \small \bold "F" f'''8^( g''' f''' g''') f'''^( g''' f''' g''') \bar ":..:" % 102
  \mark \markup \small \bold "G" f'''8^( g''' f''' g''') f'''^( g''' f''' g''') \bar ":..:" \sheetBreak % 103
  \mark \markup \small \bold "H" \onString "Lift Fingers" f'''8\startTextSpan^( g''' f''' g''') f'''^( g''' f''' g''') \bar ":..:" % 104
  \mark \markup \small \bold "I" f'''8^( g''' f''' g''') f'''^( g''' f''' g''')\stopTextSpan \bar ":|." % 105
  f'''2\downbow^\markup \italic "vib." g'''\upbow^\markup \italic "vib." | % 106
  f'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 107
  \oneVoice \stemDown f''8\downbow g'' f''' g''' g''' f''' g'' f'' | % 108
  \oneVoice \stemDown f''8 g'' f''' g''' g''' f''' g''^"*"^( f'') \bar ":..:" % 109
  \oneVoice \stemDown f''8\upbow g'' f''' g''' g''' f''' g'' f'' | % 110
  \oneVoice \stemDown f''8 g'' f''' g''' g''' f''' g''^"*"^( f'') \bar ":..:" \break % 111
  \oneVoice \stemDown \tuplet 3/2 4 { f''8\downbow g'' f''' g''' f''' g'' f'' g'' f''' g''' f''' g'' } \bar ":..:" % 112
  \oneVoice \stemDown \tuplet 3/2 4 { g'''8\downbow f''' g'' f'' g'' f''' g''' f''' g'' f'' g'' f''' } \bar ":..:" \break % 113
  \oneVoice \stemDown f''8\downbow f''' g''^"†" g''' f'' f''' g'' g''' \bar ":..:" % 114
  \oneVoice \stemDown f'''8\downbow f'' g'''^"†" g'' f''' f'' g''' g'' \bar ":..:" % 115
  \oneVoice \stemDown g''8\downbow f''' f''^"‡" g''' g'' f''' f'' g''' \bar ":..:" % 116
  \oneVoice \stemDown f'''8\downbow g'' g'''^"‡" f'' f''' g'' g''' f'' \bar ":..:" \break % 117
  \oneVoice \stemDown f''8\downbow g'' f''' g''' f'' g'' f''' g''' \bar ":..:" % 118
  \oneVoice \stemDown g'''8\downbow f''' g'' f'' g''' f''' g'' f'' \bar ":|." % 119
  \voiceOne f'''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 120
  \voiceOne \mark \markup \small \bold "6th Position · A" g'''2^3\downbow a'''4^4\upbow( g''') \bar ":..:" % 121
  \mark \markup \small \bold "B" g'''2 a''' \bar ":..:" % 122
  \mark \markup \small \bold "C" g'''8^( a''' g''' a''') g'''^( a''' g''' a''') \bar ":..:" \sheetBreak % 123
  \mark \markup \small \bold "D" g'''4( a''') g'''( a''') \bar ":..:" % 124
  \mark \markup \small \bold "E" g'''8 a''' g''' a''' g''' a''' g''' a''' \bar ":..:" \break % 125
  \mark \markup \small \bold "F" g'''8^( a''' g''' a''') g'''^( a''' g''' a''') \bar ":..:" % 126
  \mark \markup \small \bold "G" g'''8^( a''' g''' a''') g'''^( a''' g''' a''') \bar ":..:" \sheetBreak % 127
  \mark \markup \small \bold "H" \onString "Lift Fingers" g'''8\startTextSpan^( a''' g''' a''') g'''^( a''' g''' a''') \bar ":..:" % 128
  \mark \markup \small \bold "I" g'''8^( a''' g''' a''') g'''^( a''' g''' a''')\stopTextSpan \bar ":|." % 129
  g'''2\downbow^\markup \italic "vib." a'''\upbow^\markup \italic "vib." | % 130
  g'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 131
  \oneVoice \stemDown g''8\downbow a'' g''' a''' a''' g''' a'' g'' | % 132
  \oneVoice \stemDown g''8 a'' g''' a''' a''' g''' a''^"*"^( g'') \bar ":..:" % 133
  \oneVoice \stemDown g''8\upbow a'' g''' a''' a''' g''' a'' g'' | % 134
  \oneVoice \stemDown g''8 a'' g''' a''' a''' g''' a''^"*"^( g'') \bar ":..:" \break % 135
  \oneVoice \stemDown \tuplet 3/2 4 { g''8\downbow a'' g''' a''' g''' a'' g'' a'' g''' a''' g''' a'' } \bar ":..:" % 136
  \oneVoice \stemDown \tuplet 3/2 4 { a'''8\downbow g''' a'' g'' a'' g''' a''' g''' a'' g'' a'' g''' } \bar ":..:" \break % 137
  \oneVoice \stemDown g''8\downbow g''' a''^"†" a''' g'' g''' a'' a''' \bar ":..:" % 138
  \oneVoice \stemDown g'''8\downbow g'' a'''^"†" a'' g''' g'' a''' a'' \bar ":..:" % 139
  \oneVoice \stemDown a''8\downbow g''' g''^"‡" a''' a'' g''' g'' a''' \bar ":..:" % 140
  \oneVoice \stemDown g'''8\downbow a'' a'''^"‡" g'' g''' a'' a''' g'' \bar ":..:" \break % 141
  \oneVoice \stemDown g''8\downbow a'' g''' a''' g'' a'' g''' a''' \bar ":..:" % 142
  \oneVoice \stemDown a'''8\downbow g''' a'' g'' a''' g''' a'' g'' \bar ":|." % 143
  \voiceOne g'''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 144
  \voiceOne \mark \markup \small \bold "7th Position · A" a'''2^3\downbow b'''4^4\upbow( a''') \bar ":..:" % 145
  \mark \markup \small \bold "B" a'''2 b''' \bar ":..:" % 146
  \mark \markup \small \bold "C" a'''8^( b''' a''' b''') a'''^( b''' a''' b''') \bar ":..:" \sheetBreak % 147
  \mark \markup \small \bold "D" a'''4( b''') a'''( b''') \bar ":..:" % 148
  \mark \markup \small \bold "E" a'''8 b''' a''' b''' a''' b''' a''' b''' \bar ":..:" \break % 149
  \mark \markup \small \bold "F" a'''8^( b''' a''' b''') a'''^( b''' a''' b''') \bar ":..:" % 150
  \mark \markup \small \bold "G" a'''8^( b''' a''' b''') a'''^( b''' a''' b''') \bar ":..:" \sheetBreak % 151
  \mark \markup \small \bold "H" \onString "Lift Fingers" a'''8\startTextSpan^( b''' a''' b''') a'''^( b''' a''' b''') \bar ":..:" % 152
  \mark \markup \small \bold "I" a'''8^( b''' a''' b''') a'''^( b''' a''' b''')\stopTextSpan \bar ":|." % 153
  a'''2\downbow^\markup \italic "vib." b'''\upbow^\markup \italic "vib." | % 154
  a'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 155
  \oneVoice \stemDown a''8\downbow b'' a''' b''' b''' a''' b'' a'' | % 156
  \oneVoice \stemDown a''8 b'' a''' b''' b''' a''' b''^"*"^( a'') \bar ":..:" % 157
  \oneVoice \stemDown a''8\upbow b'' a''' b''' b''' a''' b'' a'' | % 158
  \oneVoice \stemDown a''8 b'' a''' b''' b''' a''' b''^"*"^( a'') \bar ":..:" \break % 159
  \oneVoice \stemDown \tuplet 3/2 4 { a''8\downbow b'' a''' b''' a''' b'' a'' b'' a''' b''' a''' b'' } \bar ":..:" % 160
  \oneVoice \stemDown \tuplet 3/2 4 { b'''8\downbow a''' b'' a'' b'' a''' b''' a''' b'' a'' b'' a''' } \bar ":..:" \break % 161
  \oneVoice \stemDown a''8\downbow a''' b''^"†" b''' a'' a''' b'' b''' \bar ":..:" % 162
  \oneVoice \stemDown a'''8\downbow a'' b'''^"†" b'' a''' a'' b''' b'' \bar ":..:" % 163
  \oneVoice \stemDown b''8\downbow a''' a''^"‡" b''' b'' a''' a'' b''' \bar ":..:" % 164
  \oneVoice \stemDown a'''8\downbow b'' b'''^"‡" a'' a''' b'' b''' a'' \bar ":..:" \break % 165
  \oneVoice \stemDown a''8\downbow b'' a''' b''' a'' b'' a''' b''' \bar ":..:" % 166
  \oneVoice \stemDown b'''8\downbow a''' b'' a'' b''' a''' b'' a'' \bar ":|." % 167
  \voiceOne a'''1^\markup \italic "vib." \bar "|." % 168
}

"violin-73-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  \bar ".|:"
  b'4_1( c'')_2 c''2 \bar ":..:" % 1
  b'8_( c'' b' c'') b'_( c'' b' c'') \bar ":..:" % 2
  b'2 c'' \bar ":..:" \sheetBreak % 3
  b'8 c'' b' c'' b' c'' b' c'' \bar ":..:" % 4
  b'4( c'') b'( c'') \bar ":..:" \break % 5
  b'8_( c'' b' c'') b'_( c'' b' c'') \bar ":..:" % 6
  c''8_( b' c'' b') c''_( b' c'' b') \bar ":..:" \sheetBreak % 7
  b'8_( c'' b' c'') b'_( c'' b' c'') \bar ":..:" % 8
  c''8_( b' c'' b') c''_( b' c'' b') \bar ":|." % 9
  b'2 c'' | % 10
  b'1 \bar "||" \break \bar ".|:" % 11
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
  b'1 \bar "||" \pageBreak \bar ".|:" % 24
  c''4_1( d'')_2 d''2 \bar ":..:" % 25
  c''8_( d'' c'' d'') c''_( d'' c'' d'') \bar ":..:" % 26
  c''2 d'' \bar ":..:" \sheetBreak % 27
  c''8 d'' c'' d'' c'' d'' c'' d'' \bar ":..:" % 28
  c''4( d'') c''( d'') \bar ":..:" \break % 29
  c''8_( d'' c'' d'') c''_( d'' c'' d'') \bar ":..:" % 30
  d''8_( c'' d'' c'') d''_( c'' d'' c'') \bar ":..:" \sheetBreak % 31
  c''8_( d'' c'' d'') c''_( d'' c'' d'') \bar ":..:" % 32
  d''8_( c'' d'' c'') d''_( c'' d'' c'') \bar ":|." % 33
  c''2 d'' | % 34
  c''1 \bar "||" \break \bar ".|:" % 35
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
  c''1 \bar "||" \break \sheetPage \bar ".|:" % 48
  d''4_1( e'')_2 e''2 \bar ":..:" % 49
  d''8_( e'' d'' e'') d''_( e'' d'' e'') \bar ":..:" % 50
  d''2 e'' \bar ":..:" \sheetBreak % 51
  d''8 e'' d'' e'' d'' e'' d'' e'' \bar ":..:" % 52
  d''4( e'') d''( e'') \bar ":..:" \break % 53
  d''8_( e'' d'' e'') d''_( e'' d'' e'') \bar ":..:" % 54
  e''8_( d'' e'' d'') e''_( d'' e'' d'') \bar ":..:" \sheetBreak % 55
  d''8_( e'' d'' e'') d''_( e'' d'' e'') \bar ":..:" % 56
  e''8_( d'' e'' d'') e''_( d'' e'' d'') \bar ":|." % 57
  d''2 e'' | % 58
  d''1 \bar "||" \break \bar ".|:" % 59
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
  d''1 \bar "||" \pageBreak \bar ".|:" % 72
  e''4_1( f'')_2 f''2 \bar ":..:" % 73
  e''8_( f'' e'' f'') e''_( f'' e'' f'') \bar ":..:" % 74
  e''2 f'' \bar ":..:" \sheetBreak % 75
  e''8 f'' e'' f'' e'' f'' e'' f'' \bar ":..:" % 76
  e''4( f'') e''( f'') \bar ":..:" \break % 77
  e''8_( f'' e'' f'') e''_( f'' e'' f'') \bar ":..:" % 78
  f''8_( e'' f'' e'') f''_( e'' f'' e'') \bar ":..:" \sheetBreak % 79
  e''8_( f'' e'' f'') e''_( f'' e'' f'') \bar ":..:" % 80
  f''8_( e'' f'' e'') f''_( e'' f'' e'') \bar ":|." % 81
  e''2 f'' | % 82
  e''1 \bar "||" \break \bar ".|:" % 83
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
  e''1 \bar "||" \break \sheetPage \bar ".|:" % 96
  f''4_1( g'')_2 g''2 \bar ":..:" % 97
  f''8_( g'' f'' g'') f''_( g'' f'' g'') \bar ":..:" % 98
  f''2 g'' \bar ":..:" \sheetBreak % 99
  f''8 g'' f'' g'' f'' g'' f'' g'' \bar ":..:" % 100
  f''4( g'') f''( g'') \bar ":..:" \break % 101
  f''8_( g'' f'' g'') f''_( g'' f'' g'') \bar ":..:" % 102
  g''8_( f'' g'' f'') g''_( f'' g'' f'') \bar ":..:" \sheetBreak % 103
  f''8_( g'' f'' g'') f''_( g'' f'' g'') \bar ":..:" % 104
  g''8_( f'' g'' f'') g''_( f'' g'' f'') \bar ":|." % 105
  f''2 g'' | % 106
  f''1 \bar "||" \break \bar ".|:" % 107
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
  f''1 \bar "||" \pageBreak \bar ".|:" % 120
  g''4_1( a'')_2 a''2 \bar ":..:" % 121
  g''8_( a'' g'' a'') g''_( a'' g'' a'') \bar ":..:" % 122
  g''2 a'' \bar ":..:" \sheetBreak % 123
  g''8 a'' g'' a'' g'' a'' g'' a'' \bar ":..:" % 124
  g''4( a'') g''( a'') \bar ":..:" \break % 125
  g''8_( a'' g'' a'') g''_( a'' g'' a'') \bar ":..:" % 126
  a''8_( g'' a'' g'') a''_( g'' a'' g'') \bar ":..:" \sheetBreak % 127
  g''8_( a'' g'' a'') g''_( a'' g'' a'') \bar ":..:" % 128
  a''8_( g'' a'' g'') a''_( g'' a'' g'') \bar ":|." % 129
  g''2 a'' | % 130
  g''1 \bar "||" \break \bar ".|:" % 131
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
  g''1 \bar "||" \break \sheetPage \bar ".|:" % 144
  a''4_1( b'')_2 b''2 \bar ":..:" % 145
  a''8_( b'' a'' b'') a''_( b'' a'' b'') \bar ":..:" % 146
  a''2 b'' \bar ":..:" \sheetBreak % 147
  a''8 b'' a'' b'' a'' b'' a'' b'' \bar ":..:" % 148
  a''4( b'') a''( b'') \bar ":..:" \break % 149
  a''8_( b'' a'' b'') a''_( b'' a'' b'') \bar ":..:" % 150
  b''8_( a'' b'' a'') b''_( a'' b'' a'') \bar ":..:" \sheetBreak % 151
  a''8_( b'' a'' b'') a''_( b'' a'' b'') \bar ":..:" % 152
  b''8_( a'' b'' a'') b''_( a'' b'' a'') \bar ":|." % 153
  a''2 b'' | % 154
  a''1 \bar "||" \break \bar ".|:" % 155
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
  a''1 \bar "|." % 168
}
