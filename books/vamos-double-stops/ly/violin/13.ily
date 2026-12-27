\version "2.24.4"

% Pattern I, A and E Strings
% Written by generate.py; edit the rules there.

"violin-13" = \absolute {
  \clef treble \key c \major \numericTimeSignature \time 4/4
  \voiceOne
  \bar ".|:"
  \mark \markup \small \bold "1st Position · A" g''2^2\downbow b''4\upbow( g'') \bar ":..:" % 1
  \mark \markup \small \bold "B" g''2 b'' \bar ":..:" % 2
  \mark \markup \small \bold "C" g''8^( b'' g'' b'') g''^( b'' g'' b'') \bar ":..:" \sheetBreak % 3
  \mark \markup \small \bold "D" g''4( b'') g''( b'') \bar ":..:" % 4
  \mark \markup \small \bold "E" g''8 b'' g'' b'' g'' b'' g'' b'' \bar ":..:" \break % 5
  \mark \markup \small \bold "F" g''8^( b'' g'' b'') g''^( b'' g'' b'') \bar ":..:" % 6
  \mark \markup \small \bold "G" g''8^( b'' g'' b'') g''^( b'' g'' b'') \bar ":..:" \sheetBreak % 7
  \mark \markup \small \bold "H" \onString "Lift Fingers" g''8\startTextSpan^( b'' g'' b'') g''^( b'' g'' b'') \bar ":..:" % 8
  \mark \markup \small \bold "I" g''8^( b'' g'' b'') g''^( b'' g'' b'')\stopTextSpan \bar ":|." % 9
  g''2\downbow^\markup \italic "vib." b''\upbow^\markup \italic "vib." | % 10
  g''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 11
  \oneVoice \stemDown b'8\downbow d''\upbow g'' b'' b'' g'' d'' b' | % 12
  \oneVoice \stemDown b'8 d'' g'' b'' b'' g'' d''^"*"^( b') \bar ":..:" % 13
  \oneVoice \stemDown b'8\upbow d''\downbow g'' b'' b'' g'' d'' b' | % 14
  \oneVoice \stemDown b'8 d'' g'' b'' b'' g'' d''^"*"^( b') \bar ":..:" \break % 15
  \oneVoice \stemDown \tuplet 3/2 4 { b'8\downbow d'' g'' b'' g'' d'' b' d'' g'' b'' g'' d'' } \bar ":..:" % 16
  \oneVoice \stemDown \tuplet 3/2 4 { b''8\downbow g'' d'' b' d'' g'' b'' g'' d'' b' d'' g'' } \bar ":..:" \break % 17
  \oneVoice \stemDown b'8\downbow g'' d''^"†" b'' b' g'' d'' b'' \bar ":..:" % 18
  \oneVoice \stemDown g''8\downbow b' b''^"†" d'' g'' b' b'' d'' \bar ":..:" % 19
  \oneVoice \stemDown d''8\downbow g'' b'^"‡" b'' d'' g'' b' b'' \bar ":..:" % 20
  \oneVoice \stemDown g''8\downbow d'' b''^"‡" b' g'' d'' b'' b' \bar ":..:" \break % 21
  \oneVoice \stemDown b'8\downbow d'' g'' b'' b' d'' g'' b'' \bar ":..:" % 22
  \oneVoice \stemDown b''8\downbow g'' d'' b' b'' g'' d'' b' \bar ":|." % 23
  \voiceOne g''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 24
  \voiceOne \mark \markup \small \bold "2nd Position · A" a''2^2\downbow c'''4\upbow( a'') \bar ":..:" % 25
  \mark \markup \small \bold "B" a''2 c''' \bar ":..:" % 26
  \mark \markup \small \bold "C" a''8^( c''' a'' c''') a''^( c''' a'' c''') \bar ":..:" \sheetBreak % 27
  \mark \markup \small \bold "D" a''4( c''') a''( c''') \bar ":..:" % 28
  \mark \markup \small \bold "E" a''8 c''' a'' c''' a'' c''' a'' c''' \bar ":..:" \break % 29
  \mark \markup \small \bold "F" a''8^( c''' a'' c''') a''^( c''' a'' c''') \bar ":..:" % 30
  \mark \markup \small \bold "G" a''8^( c''' a'' c''') a''^( c''' a'' c''') \bar ":..:" \sheetBreak % 31
  \mark \markup \small \bold "H" \onString "Lift Fingers" a''8\startTextSpan^( c''' a'' c''') a''^( c''' a'' c''') \bar ":..:" % 32
  \mark \markup \small \bold "I" a''8^( c''' a'' c''') a''^( c''' a'' c''')\stopTextSpan \bar ":|." % 33
  a''2\downbow^\markup \italic "vib." c'''\upbow^\markup \italic "vib." | % 34
  a''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 35
  \oneVoice \stemDown c''8\downbow e''\upbow a'' c''' c''' a'' e'' c'' | % 36
  \oneVoice \stemDown c''8 e'' a'' c''' c''' a'' e''^"*"^( c'') \bar ":..:" % 37
  \oneVoice \stemDown c''8\upbow e''\downbow a'' c''' c''' a'' e'' c'' | % 38
  \oneVoice \stemDown c''8 e'' a'' c''' c''' a'' e''^"*"^( c'') \bar ":..:" \break % 39
  \oneVoice \stemDown \tuplet 3/2 4 { c''8\downbow e'' a'' c''' a'' e'' c'' e'' a'' c''' a'' e'' } \bar ":..:" % 40
  \oneVoice \stemDown \tuplet 3/2 4 { c'''8\downbow a'' e'' c'' e'' a'' c''' a'' e'' c'' e'' a'' } \bar ":..:" \break % 41
  \oneVoice \stemDown c''8\downbow a'' e''^"†" c''' c'' a'' e'' c''' \bar ":..:" % 42
  \oneVoice \stemDown a''8\downbow c'' c'''^"†" e'' a'' c'' c''' e'' \bar ":..:" % 43
  \oneVoice \stemDown e''8\downbow a'' c''^"‡" c''' e'' a'' c'' c''' \bar ":..:" % 44
  \oneVoice \stemDown a''8\downbow e'' c'''^"‡" c'' a'' e'' c''' c'' \bar ":..:" \break % 45
  \oneVoice \stemDown c''8\downbow e'' a'' c''' c'' e'' a'' c''' \bar ":..:" % 46
  \oneVoice \stemDown c'''8\downbow a'' e'' c'' c''' a'' e'' c'' \bar ":|." % 47
  \voiceOne a''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 48
  \voiceOne \mark \markup \small \bold "3rd Position · A" b''2^2\downbow d'''4\upbow( b'') \bar ":..:" % 49
  \mark \markup \small \bold "B" b''2 d''' \bar ":..:" % 50
  \mark \markup \small \bold "C" b''8^( d''' b'' d''') b''^( d''' b'' d''') \bar ":..:" \sheetBreak % 51
  \mark \markup \small \bold "D" b''4( d''') b''( d''') \bar ":..:" % 52
  \mark \markup \small \bold "E" b''8 d''' b'' d''' b'' d''' b'' d''' \bar ":..:" \break % 53
  \mark \markup \small \bold "F" b''8^( d''' b'' d''') b''^( d''' b'' d''') \bar ":..:" % 54
  \mark \markup \small \bold "G" b''8^( d''' b'' d''') b''^( d''' b'' d''') \bar ":..:" \sheetBreak % 55
  \mark \markup \small \bold "H" \onString "Lift Fingers" b''8\startTextSpan^( d''' b'' d''') b''^( d''' b'' d''') \bar ":..:" % 56
  \mark \markup \small \bold "I" b''8^( d''' b'' d''') b''^( d''' b'' d''')\stopTextSpan \bar ":|." % 57
  b''2\downbow^\markup \italic "vib." d'''\upbow^\markup \italic "vib." | % 58
  b''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 59
  \oneVoice \stemDown d''8\downbow f''\upbow b'' d''' d''' b'' f'' d'' | % 60
  \oneVoice \stemDown d''8 f'' b'' d''' d''' b'' f''^"*"^( d'') \bar ":..:" % 61
  \oneVoice \stemDown d''8\upbow f''\downbow b'' d''' d''' b'' f'' d'' | % 62
  \oneVoice \stemDown d''8 f'' b'' d''' d''' b'' f''^"*"^( d'') \bar ":..:" \break % 63
  \oneVoice \stemDown \tuplet 3/2 4 { d''8\downbow f'' b'' d''' b'' f'' d'' f'' b'' d''' b'' f'' } \bar ":..:" % 64
  \oneVoice \stemDown \tuplet 3/2 4 { d'''8\downbow b'' f'' d'' f'' b'' d''' b'' f'' d'' f'' b'' } \bar ":..:" \break % 65
  \oneVoice \stemDown d''8\downbow b'' f''^"†" d''' d'' b'' f'' d''' \bar ":..:" % 66
  \oneVoice \stemDown b''8\downbow d'' d'''^"†" f'' b'' d'' d''' f'' \bar ":..:" % 67
  \oneVoice \stemDown f''8\downbow b'' d''^"‡" d''' f'' b'' d'' d''' \bar ":..:" % 68
  \oneVoice \stemDown b''8\downbow f'' d'''^"‡" d'' b'' f'' d''' d'' \bar ":..:" \break % 69
  \oneVoice \stemDown d''8\downbow f'' b'' d''' d'' f'' b'' d''' \bar ":..:" % 70
  \oneVoice \stemDown d'''8\downbow b'' f'' d'' d''' b'' f'' d'' \bar ":|." % 71
  \voiceOne b''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 72
  \voiceOne \mark \markup \small \bold "4th Position · A" c'''2^2\downbow e'''4\upbow( c''') \bar ":..:" % 73
  \mark \markup \small \bold "B" c'''2 e''' \bar ":..:" % 74
  \mark \markup \small \bold "C" c'''8^( e''' c''' e''') c'''^( e''' c''' e''') \bar ":..:" \sheetBreak % 75
  \mark \markup \small \bold "D" c'''4( e''') c'''( e''') \bar ":..:" % 76
  \mark \markup \small \bold "E" c'''8 e''' c''' e''' c''' e''' c''' e''' \bar ":..:" \break % 77
  \mark \markup \small \bold "F" c'''8^( e''' c''' e''') c'''^( e''' c''' e''') \bar ":..:" % 78
  \mark \markup \small \bold "G" c'''8^( e''' c''' e''') c'''^( e''' c''' e''') \bar ":..:" \sheetBreak % 79
  \mark \markup \small \bold "H" \onString "Lift Fingers" c'''8\startTextSpan^( e''' c''' e''') c'''^( e''' c''' e''') \bar ":..:" % 80
  \mark \markup \small \bold "I" c'''8^( e''' c''' e''') c'''^( e''' c''' e''')\stopTextSpan \bar ":|." % 81
  c'''2\downbow^\markup \italic "vib." e'''\upbow^\markup \italic "vib." | % 82
  c'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 83
  \oneVoice \stemDown e''8\downbow g''\upbow c''' e''' e''' c''' g'' e'' | % 84
  \oneVoice \stemDown e''8 g'' c''' e''' e''' c''' g''^"*"^( e'') \bar ":..:" % 85
  \oneVoice \stemDown e''8\upbow g''\downbow c''' e''' e''' c''' g'' e'' | % 86
  \oneVoice \stemDown e''8 g'' c''' e''' e''' c''' g''^"*"^( e'') \bar ":..:" \break % 87
  \oneVoice \stemDown \tuplet 3/2 4 { e''8\downbow g'' c''' e''' c''' g'' e'' g'' c''' e''' c''' g'' } \bar ":..:" % 88
  \oneVoice \stemDown \tuplet 3/2 4 { e'''8\downbow c''' g'' e'' g'' c''' e''' c''' g'' e'' g'' c''' } \bar ":..:" \break % 89
  \oneVoice \stemDown e''8\downbow c''' g''^"†" e''' e'' c''' g'' e''' \bar ":..:" % 90
  \oneVoice \stemDown c'''8\downbow e'' e'''^"†" g'' c''' e'' e''' g'' \bar ":..:" % 91
  \oneVoice \stemDown g''8\downbow c''' e''^"‡" e''' g'' c''' e'' e''' \bar ":..:" % 92
  \oneVoice \stemDown c'''8\downbow g'' e'''^"‡" e'' c''' g'' e''' e'' \bar ":..:" \break % 93
  \oneVoice \stemDown e''8\downbow g'' c''' e''' e'' g'' c''' e''' \bar ":..:" % 94
  \oneVoice \stemDown e'''8\downbow c''' g'' e'' e''' c''' g'' e'' \bar ":|." % 95
  \voiceOne c'''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 96
  \voiceOne \mark \markup \small \bold "5th Position · A" d'''2^2\downbow f'''4\upbow( d''') \bar ":..:" % 97
  \mark \markup \small \bold "B" d'''2 f''' \bar ":..:" % 98
  \mark \markup \small \bold "C" d'''8^( f''' d''' f''') d'''^( f''' d''' f''') \bar ":..:" \sheetBreak % 99
  \mark \markup \small \bold "D" d'''4( f''') d'''( f''') \bar ":..:" % 100
  \mark \markup \small \bold "E" d'''8 f''' d''' f''' d''' f''' d''' f''' \bar ":..:" \break % 101
  \mark \markup \small \bold "F" d'''8^( f''' d''' f''') d'''^( f''' d''' f''') \bar ":..:" % 102
  \mark \markup \small \bold "G" d'''8^( f''' d''' f''') d'''^( f''' d''' f''') \bar ":..:" \sheetBreak % 103
  \mark \markup \small \bold "H" \onString "Lift Fingers" d'''8\startTextSpan^( f''' d''' f''') d'''^( f''' d''' f''') \bar ":..:" % 104
  \mark \markup \small \bold "I" d'''8^( f''' d''' f''') d'''^( f''' d''' f''')\stopTextSpan \bar ":|." % 105
  d'''2\downbow^\markup \italic "vib." f'''\upbow^\markup \italic "vib." | % 106
  d'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 107
  \oneVoice \stemDown f''8\downbow a''\upbow d''' f''' f''' d''' a'' f'' | % 108
  \oneVoice \stemDown f''8 a'' d''' f''' f''' d''' a''^"*"^( f'') \bar ":..:" % 109
  \oneVoice \stemDown f''8\upbow a''\downbow d''' f''' f''' d''' a'' f'' | % 110
  \oneVoice \stemDown f''8 a'' d''' f''' f''' d''' a''^"*"^( f'') \bar ":..:" \break % 111
  \oneVoice \stemDown \tuplet 3/2 4 { f''8\downbow a'' d''' f''' d''' a'' f'' a'' d''' f''' d''' a'' } \bar ":..:" % 112
  \oneVoice \stemDown \tuplet 3/2 4 { f'''8\downbow d''' a'' f'' a'' d''' f''' d''' a'' f'' a'' d''' } \bar ":..:" \break % 113
  \oneVoice \stemDown f''8\downbow d''' a''^"†" f''' f'' d''' a'' f''' \bar ":..:" % 114
  \oneVoice \stemDown d'''8\downbow f'' f'''^"†" a'' d''' f'' f''' a'' \bar ":..:" % 115
  \oneVoice \stemDown a''8\downbow d''' f''^"‡" f''' a'' d''' f'' f''' \bar ":..:" % 116
  \oneVoice \stemDown d'''8\downbow a'' f'''^"‡" f'' d''' a'' f''' f'' \bar ":..:" \break % 117
  \oneVoice \stemDown f''8\downbow a'' d''' f''' f'' a'' d''' f''' \bar ":..:" % 118
  \oneVoice \stemDown f'''8\downbow d''' a'' f'' f''' d''' a'' f'' \bar ":|." % 119
  \voiceOne d'''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 120
  \voiceOne \mark \markup \small \bold "6th Position · A" e'''2^2\downbow g'''4\upbow( e''') \bar ":..:" % 121
  \mark \markup \small \bold "B" e'''2 g''' \bar ":..:" % 122
  \mark \markup \small \bold "C" e'''8^( g''' e''' g''') e'''^( g''' e''' g''') \bar ":..:" \sheetBreak % 123
  \mark \markup \small \bold "D" e'''4( g''') e'''( g''') \bar ":..:" % 124
  \mark \markup \small \bold "E" e'''8 g''' e''' g''' e''' g''' e''' g''' \bar ":..:" \break % 125
  \mark \markup \small \bold "F" e'''8^( g''' e''' g''') e'''^( g''' e''' g''') \bar ":..:" % 126
  \mark \markup \small \bold "G" e'''8^( g''' e''' g''') e'''^( g''' e''' g''') \bar ":..:" \sheetBreak % 127
  \mark \markup \small \bold "H" \onString "Lift Fingers" e'''8\startTextSpan^( g''' e''' g''') e'''^( g''' e''' g''') \bar ":..:" % 128
  \mark \markup \small \bold "I" e'''8^( g''' e''' g''') e'''^( g''' e''' g''')\stopTextSpan \bar ":|." % 129
  e'''2\downbow^\markup \italic "vib." g'''\upbow^\markup \italic "vib." | % 130
  e'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 131
  \oneVoice \stemDown g''8\downbow b''\upbow e''' g''' g''' e''' b'' g'' | % 132
  \oneVoice \stemDown g''8 b'' e''' g''' g''' e''' b''^"*"^( g'') \bar ":..:" % 133
  \oneVoice \stemDown g''8\upbow b''\downbow e''' g''' g''' e''' b'' g'' | % 134
  \oneVoice \stemDown g''8 b'' e''' g''' g''' e''' b''^"*"^( g'') \bar ":..:" \break % 135
  \oneVoice \stemDown \tuplet 3/2 4 { g''8\downbow b'' e''' g''' e''' b'' g'' b'' e''' g''' e''' b'' } \bar ":..:" % 136
  \oneVoice \stemDown \tuplet 3/2 4 { g'''8\downbow e''' b'' g'' b'' e''' g''' e''' b'' g'' b'' e''' } \bar ":..:" \break % 137
  \oneVoice \stemDown g''8\downbow e''' b''^"†" g''' g'' e''' b'' g''' \bar ":..:" % 138
  \oneVoice \stemDown e'''8\downbow g'' g'''^"†" b'' e''' g'' g''' b'' \bar ":..:" % 139
  \oneVoice \stemDown b''8\downbow e''' g''^"‡" g''' b'' e''' g'' g''' \bar ":..:" % 140
  \oneVoice \stemDown e'''8\downbow b'' g'''^"‡" g'' e''' b'' g''' g'' \bar ":..:" \break % 141
  \oneVoice \stemDown g''8\downbow b'' e''' g''' g'' b'' e''' g''' \bar ":..:" % 142
  \oneVoice \stemDown g'''8\downbow e''' b'' g'' g''' e''' b'' g'' \bar ":|." % 143
  \voiceOne e'''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 144
  \voiceOne \mark \markup \small \bold "7th Position · A" f'''2^2\downbow a'''4\upbow( f''') \bar ":..:" % 145
  \mark \markup \small \bold "B" f'''2 a''' \bar ":..:" % 146
  \mark \markup \small \bold "C" f'''8^( a''' f''' a''') f'''^( a''' f''' a''') \bar ":..:" \sheetBreak % 147
  \mark \markup \small \bold "D" f'''4( a''') f'''( a''') \bar ":..:" % 148
  \mark \markup \small \bold "E" f'''8 a''' f''' a''' f''' a''' f''' a''' \bar ":..:" \break % 149
  \mark \markup \small \bold "F" f'''8^( a''' f''' a''') f'''^( a''' f''' a''') \bar ":..:" % 150
  \mark \markup \small \bold "G" f'''8^( a''' f''' a''') f'''^( a''' f''' a''') \bar ":..:" \sheetBreak % 151
  \mark \markup \small \bold "H" \onString "Lift Fingers" f'''8\startTextSpan^( a''' f''' a''') f'''^( a''' f''' a''') \bar ":..:" % 152
  \mark \markup \small \bold "I" f'''8^( a''' f''' a''') f'''^( a''' f''' a''')\stopTextSpan \bar ":|." % 153
  f'''2\downbow^\markup \italic "vib." a'''\upbow^\markup \italic "vib." | % 154
  f'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 155
  \oneVoice \stemDown a''8\downbow c'''\upbow f''' a''' a''' f''' c''' a'' | % 156
  \oneVoice \stemDown a''8 c''' f''' a''' a''' f''' c'''^"*"^( a'') \bar ":..:" % 157
  \oneVoice \stemDown a''8\upbow c'''\downbow f''' a''' a''' f''' c''' a'' | % 158
  \oneVoice \stemDown a''8 c''' f''' a''' a''' f''' c'''^"*"^( a'') \bar ":..:" \break % 159
  \oneVoice \stemDown \tuplet 3/2 4 { a''8\downbow c''' f''' a''' f''' c''' a'' c''' f''' a''' f''' c''' } \bar ":..:" % 160
  \oneVoice \stemDown \tuplet 3/2 4 { a'''8\downbow f''' c''' a'' c''' f''' a''' f''' c''' a'' c''' f''' } \bar ":..:" \break % 161
  \oneVoice \stemDown a''8\downbow f''' c'''^"†" a''' a'' f''' c''' a''' \bar ":..:" % 162
  \oneVoice \stemDown f'''8\downbow a'' a'''^"†" c''' f''' a'' a''' c''' \bar ":..:" % 163
  \oneVoice \stemDown c'''8\downbow f''' a''^"‡" a''' c''' f''' a'' a''' \bar ":..:" % 164
  \oneVoice \stemDown f'''8\downbow c''' a'''^"‡" a'' f''' c''' a''' a'' \bar ":..:" \break % 165
  \oneVoice \stemDown a''8\downbow c''' f''' a''' a'' c''' f''' a''' \bar ":..:" % 166
  \oneVoice \stemDown a'''8\downbow f''' c''' a'' a''' f''' c''' a'' \bar ":|." % 167
  \voiceOne f'''1^\markup \italic "vib." \bar "|." % 168
}

"violin-13-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  \bar ".|:"
  b'4_1( d'') d''2 \bar ":..:" % 1
  b'8_( d'' b' d'') b'_( d'' b' d'') \bar ":..:" % 2
  b'2 d'' \bar ":..:" \sheetBreak % 3
  b'8 d'' b' d'' b' d'' b' d'' \bar ":..:" % 4
  b'4( d'') b'( d'') \bar ":..:" \break % 5
  b'8_( d'' b' d'') b'_( d'' b' d'') \bar ":..:" % 6
  d''8_( b' d'' b') d''_( b' d'' b') \bar ":..:" \sheetBreak % 7
  b'8_( d'' b' d'') b'_( d'' b' d'') \bar ":..:" % 8
  d''8_( b' d'' b') d''_( b' d'' b') \bar ":|." % 9
  b'2 d'' | % 10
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
  c''4_1( e'') e''2 \bar ":..:" % 25
  c''8_( e'' c'' e'') c''_( e'' c'' e'') \bar ":..:" % 26
  c''2 e'' \bar ":..:" \sheetBreak % 27
  c''8 e'' c'' e'' c'' e'' c'' e'' \bar ":..:" % 28
  c''4( e'') c''( e'') \bar ":..:" \break % 29
  c''8_( e'' c'' e'') c''_( e'' c'' e'') \bar ":..:" % 30
  e''8_( c'' e'' c'') e''_( c'' e'' c'') \bar ":..:" \sheetBreak % 31
  c''8_( e'' c'' e'') c''_( e'' c'' e'') \bar ":..:" % 32
  e''8_( c'' e'' c'') e''_( c'' e'' c'') \bar ":|." % 33
  c''2 e'' | % 34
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
  d''4_1( f'') f''2 \bar ":..:" % 49
  d''8_( f'' d'' f'') d''_( f'' d'' f'') \bar ":..:" % 50
  d''2 f'' \bar ":..:" \sheetBreak % 51
  d''8 f'' d'' f'' d'' f'' d'' f'' \bar ":..:" % 52
  d''4( f'') d''( f'') \bar ":..:" \break % 53
  d''8_( f'' d'' f'') d''_( f'' d'' f'') \bar ":..:" % 54
  f''8_( d'' f'' d'') f''_( d'' f'' d'') \bar ":..:" \sheetBreak % 55
  d''8_( f'' d'' f'') d''_( f'' d'' f'') \bar ":..:" % 56
  f''8_( d'' f'' d'') f''_( d'' f'' d'') \bar ":|." % 57
  d''2 f'' | % 58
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
  e''4_1( g'') g''2 \bar ":..:" % 73
  e''8_( g'' e'' g'') e''_( g'' e'' g'') \bar ":..:" % 74
  e''2 g'' \bar ":..:" \sheetBreak % 75
  e''8 g'' e'' g'' e'' g'' e'' g'' \bar ":..:" % 76
  e''4( g'') e''( g'') \bar ":..:" \break % 77
  e''8_( g'' e'' g'') e''_( g'' e'' g'') \bar ":..:" % 78
  g''8_( e'' g'' e'') g''_( e'' g'' e'') \bar ":..:" \sheetBreak % 79
  e''8_( g'' e'' g'') e''_( g'' e'' g'') \bar ":..:" % 80
  g''8_( e'' g'' e'') g''_( e'' g'' e'') \bar ":|." % 81
  e''2 g'' | % 82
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
  f''4_1( a'') a''2 \bar ":..:" % 97
  f''8_( a'' f'' a'') f''_( a'' f'' a'') \bar ":..:" % 98
  f''2 a'' \bar ":..:" \sheetBreak % 99
  f''8 a'' f'' a'' f'' a'' f'' a'' \bar ":..:" % 100
  f''4( a'') f''( a'') \bar ":..:" \break % 101
  f''8_( a'' f'' a'') f''_( a'' f'' a'') \bar ":..:" % 102
  a''8_( f'' a'' f'') a''_( f'' a'' f'') \bar ":..:" \sheetBreak % 103
  f''8_( a'' f'' a'') f''_( a'' f'' a'') \bar ":..:" % 104
  a''8_( f'' a'' f'') a''_( f'' a'' f'') \bar ":|." % 105
  f''2 a'' | % 106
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
  g''4_1( b'') b''2 \bar ":..:" % 121
  g''8_( b'' g'' b'') g''_( b'' g'' b'') \bar ":..:" % 122
  g''2 b'' \bar ":..:" \sheetBreak % 123
  g''8 b'' g'' b'' g'' b'' g'' b'' \bar ":..:" % 124
  g''4( b'') g''( b'') \bar ":..:" \break % 125
  g''8_( b'' g'' b'') g''_( b'' g'' b'') \bar ":..:" % 126
  b''8_( g'' b'' g'') b''_( g'' b'' g'') \bar ":..:" \sheetBreak % 127
  g''8_( b'' g'' b'') g''_( b'' g'' b'') \bar ":..:" % 128
  b''8_( g'' b'' g'') b''_( g'' b'' g'') \bar ":|." % 129
  g''2 b'' | % 130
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
  a''4_1( c''') c'''2 \bar ":..:" % 145
  a''8_( c''' a'' c''') a''_( c''' a'' c''') \bar ":..:" % 146
  a''2 c''' \bar ":..:" \sheetBreak % 147
  a''8 c''' a'' c''' a'' c''' a'' c''' \bar ":..:" % 148
  a''4( c''') a''( c''') \bar ":..:" \break % 149
  a''8_( c''' a'' c''') a''_( c''' a'' c''') \bar ":..:" % 150
  c'''8_( a'' c''' a'') c'''_( a'' c''' a'') \bar ":..:" \sheetBreak % 151
  a''8_( c''' a'' c''') a''_( c''' a'' c''') \bar ":..:" % 152
  c'''8_( a'' c''' a'') c'''_( a'' c''' a'') \bar ":|." % 153
  a''2 c''' | % 154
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
