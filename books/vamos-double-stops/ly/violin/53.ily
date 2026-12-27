\version "2.24.4"

% Pattern V, A and E Strings
% Written by generate.py; edit the rules there.

"violin-53" = \absolute {
  \clef treble \key c \major \numericTimeSignature \time 4/4
  \voiceOne
  \bar ".|:"
  \mark \markup \small \bold "1st Position · A" g''2^2\downbow a''4\upbow( g'') \bar ":..:" % 1
  \mark \markup \small \bold "B" g''2 a'' \bar ":..:" % 2
  \mark \markup \small \bold "C" g''8^( a'' g'' a'') g''^( a'' g'' a'') \bar ":..:" \sheetBreak % 3
  \mark \markup \small \bold "D" g''4( a'') g''( a'') \bar ":..:" % 4
  \mark \markup \small \bold "E" g''8 a'' g'' a'' g'' a'' g'' a'' \bar ":..:" \break % 5
  \mark \markup \small \bold "F" g''8^( a'' g'' a'') g''^( a'' g'' a'') \bar ":..:" % 6
  \mark \markup \small \bold "G" g''8^( a'' g'' a'') g''^( a'' g'' a'') \bar ":..:" \sheetBreak % 7
  \mark \markup \small \bold "H" \onString "Lift Fingers" g''8\startTextSpan^( a'' g'' a'') g''^( a'' g'' a'') \bar ":..:" % 8
  \mark \markup \small \bold "I" g''8^( a'' g'' a'') g''^( a'' g'' a'')\stopTextSpan \bar ":|." % 9
  g''2\downbow^\markup \italic "vib." a''\upbow^\markup \italic "vib." | % 10
  g''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 11
  \oneVoice \stemDown b'8\downbow e'' g'' a'' a'' g'' e'' b' | % 12
  \oneVoice \stemDown b'8 e'' g'' a'' a'' g'' e''^"*"^( b') \bar ":..:" % 13
  \oneVoice \stemDown b'8\upbow e'' g'' a'' a'' g'' e'' b' | % 14
  \oneVoice \stemDown b'8 e'' g'' a'' a'' g'' e''^"*"^( b') \bar ":..:" \break % 15
  \oneVoice \stemDown \tuplet 3/2 4 { b'8\downbow e'' g'' a'' g'' e'' b' e'' g'' a'' g'' e'' } \bar ":..:" % 16
  \oneVoice \stemDown \tuplet 3/2 4 { a''8\downbow g'' e'' b' e'' g'' a'' g'' e'' b' e'' g'' } \bar ":..:" \break % 17
  \oneVoice \stemDown b'8\downbow g'' e''^"†" a'' b' g'' e'' a'' \bar ":..:" % 18
  \oneVoice \stemDown g''8\downbow b' a''^"†" e'' g'' b' a'' e'' \bar ":..:" % 19
  \oneVoice \stemDown e''8\downbow g'' b'^"‡" a'' e'' g'' b' a'' \bar ":..:" % 20
  \oneVoice \stemDown g''8\downbow e'' a''^"‡" b' g'' e'' a'' b' \bar ":..:" \break % 21
  \oneVoice \stemDown b'8\downbow e'' g'' a'' b' e'' g'' a'' \bar ":..:" % 22
  \oneVoice \stemDown a''8\downbow g'' e'' b' a'' g'' e'' b' \bar ":|." % 23
  \voiceOne g''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 24
  \voiceOne \mark \markup \small \bold "2nd Position · A" a''2^2\downbow b''4\upbow( a'') \bar ":..:" % 25
  \mark \markup \small \bold "B" a''2 b'' \bar ":..:" % 26
  \mark \markup \small \bold "C" a''8^( b'' a'' b'') a''^( b'' a'' b'') \bar ":..:" \sheetBreak % 27
  \mark \markup \small \bold "D" a''4( b'') a''( b'') \bar ":..:" % 28
  \mark \markup \small \bold "E" a''8 b'' a'' b'' a'' b'' a'' b'' \bar ":..:" \break % 29
  \mark \markup \small \bold "F" a''8^( b'' a'' b'') a''^( b'' a'' b'') \bar ":..:" % 30
  \mark \markup \small \bold "G" a''8^( b'' a'' b'') a''^( b'' a'' b'') \bar ":..:" \sheetBreak % 31
  \mark \markup \small \bold "H" \onString "Lift Fingers" a''8\startTextSpan^( b'' a'' b'') a''^( b'' a'' b'') \bar ":..:" % 32
  \mark \markup \small \bold "I" a''8^( b'' a'' b'') a''^( b'' a'' b'')\stopTextSpan \bar ":|." % 33
  a''2\downbow^\markup \italic "vib." b''\upbow^\markup \italic "vib." | % 34
  a''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 35
  \oneVoice \stemDown c''8\downbow f'' a'' b'' b'' a'' f'' c'' | % 36
  \oneVoice \stemDown c''8 f'' a'' b'' b'' a'' f''^"*"^( c'') \bar ":..:" % 37
  \oneVoice \stemDown c''8\upbow f'' a'' b'' b'' a'' f'' c'' | % 38
  \oneVoice \stemDown c''8 f'' a'' b'' b'' a'' f''^"*"^( c'') \bar ":..:" \break % 39
  \oneVoice \stemDown \tuplet 3/2 4 { c''8\downbow f'' a'' b'' a'' f'' c'' f'' a'' b'' a'' f'' } \bar ":..:" % 40
  \oneVoice \stemDown \tuplet 3/2 4 { b''8\downbow a'' f'' c'' f'' a'' b'' a'' f'' c'' f'' a'' } \bar ":..:" \break % 41
  \oneVoice \stemDown c''8\downbow a'' f''^"†" b'' c'' a'' f'' b'' \bar ":..:" % 42
  \oneVoice \stemDown a''8\downbow c'' b''^"†" f'' a'' c'' b'' f'' \bar ":..:" % 43
  \oneVoice \stemDown f''8\downbow a'' c''^"‡" b'' f'' a'' c'' b'' \bar ":..:" % 44
  \oneVoice \stemDown a''8\downbow f'' b''^"‡" c'' a'' f'' b'' c'' \bar ":..:" \break % 45
  \oneVoice \stemDown c''8\downbow f'' a'' b'' c'' f'' a'' b'' \bar ":..:" % 46
  \oneVoice \stemDown b''8\downbow a'' f'' c'' b'' a'' f'' c'' \bar ":|." % 47
  \voiceOne a''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 48
  \voiceOne \mark \markup \small \bold "3rd Position · A" b''2^2\downbow c'''4\upbow( b'') \bar ":..:" % 49
  \mark \markup \small \bold "B" b''2 c''' \bar ":..:" % 50
  \mark \markup \small \bold "C" b''8^( c''' b'' c''') b''^( c''' b'' c''') \bar ":..:" \sheetBreak % 51
  \mark \markup \small \bold "D" b''4( c''') b''( c''') \bar ":..:" % 52
  \mark \markup \small \bold "E" b''8 c''' b'' c''' b'' c''' b'' c''' \bar ":..:" \break % 53
  \mark \markup \small \bold "F" b''8^( c''' b'' c''') b''^( c''' b'' c''') \bar ":..:" % 54
  \mark \markup \small \bold "G" b''8^( c''' b'' c''') b''^( c''' b'' c''') \bar ":..:" \sheetBreak % 55
  \mark \markup \small \bold "H" \onString "Lift Fingers" b''8\startTextSpan^( c''' b'' c''') b''^( c''' b'' c''') \bar ":..:" % 56
  \mark \markup \small \bold "I" b''8^( c''' b'' c''') b''^( c''' b'' c''')\stopTextSpan \bar ":|." % 57
  b''2\downbow^\markup \italic "vib." c'''\upbow^\markup \italic "vib." | % 58
  b''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 59
  \oneVoice \stemDown d''8\downbow g'' b'' c''' c''' b'' g'' d'' | % 60
  \oneVoice \stemDown d''8 g'' b'' c''' c''' b'' g''^"*"^( d'') \bar ":..:" % 61
  \oneVoice \stemDown d''8\upbow g'' b'' c''' c''' b'' g'' d'' | % 62
  \oneVoice \stemDown d''8 g'' b'' c''' c''' b'' g''^"*"^( d'') \bar ":..:" \break % 63
  \oneVoice \stemDown \tuplet 3/2 4 { d''8\downbow g'' b'' c''' b'' g'' d'' g'' b'' c''' b'' g'' } \bar ":..:" % 64
  \oneVoice \stemDown \tuplet 3/2 4 { c'''8\downbow b'' g'' d'' g'' b'' c''' b'' g'' d'' g'' b'' } \bar ":..:" \break % 65
  \oneVoice \stemDown d''8\downbow b'' g''^"†" c''' d'' b'' g'' c''' \bar ":..:" % 66
  \oneVoice \stemDown b''8\downbow d'' c'''^"†" g'' b'' d'' c''' g'' \bar ":..:" % 67
  \oneVoice \stemDown g''8\downbow b'' d''^"‡" c''' g'' b'' d'' c''' \bar ":..:" % 68
  \oneVoice \stemDown b''8\downbow g'' c'''^"‡" d'' b'' g'' c''' d'' \bar ":..:" \break % 69
  \oneVoice \stemDown d''8\downbow g'' b'' c''' d'' g'' b'' c''' \bar ":..:" % 70
  \oneVoice \stemDown c'''8\downbow b'' g'' d'' c''' b'' g'' d'' \bar ":|." % 71
  \voiceOne b''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 72
  \voiceOne \mark \markup \small \bold "4th Position · A" c'''2^2\downbow d'''4\upbow( c''') \bar ":..:" % 73
  \mark \markup \small \bold "B" c'''2 d''' \bar ":..:" % 74
  \mark \markup \small \bold "C" c'''8^( d''' c''' d''') c'''^( d''' c''' d''') \bar ":..:" \sheetBreak % 75
  \mark \markup \small \bold "D" c'''4( d''') c'''( d''') \bar ":..:" % 76
  \mark \markup \small \bold "E" c'''8 d''' c''' d''' c''' d''' c''' d''' \bar ":..:" \break % 77
  \mark \markup \small \bold "F" c'''8^( d''' c''' d''') c'''^( d''' c''' d''') \bar ":..:" % 78
  \mark \markup \small \bold "G" c'''8^( d''' c''' d''') c'''^( d''' c''' d''') \bar ":..:" \sheetBreak % 79
  \mark \markup \small \bold "H" \onString "Lift Fingers" c'''8\startTextSpan^( d''' c''' d''') c'''^( d''' c''' d''') \bar ":..:" % 80
  \mark \markup \small \bold "I" c'''8^( d''' c''' d''') c'''^( d''' c''' d''')\stopTextSpan \bar ":|." % 81
  c'''2\downbow^\markup \italic "vib." d'''\upbow^\markup \italic "vib." | % 82
  c'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 83
  \oneVoice \stemDown e''8\downbow a'' c''' d''' d''' c''' a'' e'' | % 84
  \oneVoice \stemDown e''8 a'' c''' d''' d''' c''' a''^"*"^( e'') \bar ":..:" % 85
  \oneVoice \stemDown e''8\upbow a'' c''' d''' d''' c''' a'' e'' | % 86
  \oneVoice \stemDown e''8 a'' c''' d''' d''' c''' a''^"*"^( e'') \bar ":..:" \break % 87
  \oneVoice \stemDown \tuplet 3/2 4 { e''8\downbow a'' c''' d''' c''' a'' e'' a'' c''' d''' c''' a'' } \bar ":..:" % 88
  \oneVoice \stemDown \tuplet 3/2 4 { d'''8\downbow c''' a'' e'' a'' c''' d''' c''' a'' e'' a'' c''' } \bar ":..:" \break % 89
  \oneVoice \stemDown e''8\downbow c''' a''^"†" d''' e'' c''' a'' d''' \bar ":..:" % 90
  \oneVoice \stemDown c'''8\downbow e'' d'''^"†" a'' c''' e'' d''' a'' \bar ":..:" % 91
  \oneVoice \stemDown a''8\downbow c''' e''^"‡" d''' a'' c''' e'' d''' \bar ":..:" % 92
  \oneVoice \stemDown c'''8\downbow a'' d'''^"‡" e'' c''' a'' d''' e'' \bar ":..:" \break % 93
  \oneVoice \stemDown e''8\downbow a'' c''' d''' e'' a'' c''' d''' \bar ":..:" % 94
  \oneVoice \stemDown d'''8\downbow c''' a'' e'' d''' c''' a'' e'' \bar ":|." % 95
  \voiceOne c'''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 96
  \voiceOne \mark \markup \small \bold "5th Position · A" d'''2^2\downbow e'''4\upbow( d''') \bar ":..:" % 97
  \mark \markup \small \bold "B" d'''2 e''' \bar ":..:" % 98
  \mark \markup \small \bold "C" d'''8^( e''' d''' e''') d'''^( e''' d''' e''') \bar ":..:" \sheetBreak % 99
  \mark \markup \small \bold "D" d'''4( e''') d'''( e''') \bar ":..:" % 100
  \mark \markup \small \bold "E" d'''8 e''' d''' e''' d''' e''' d''' e''' \bar ":..:" \break % 101
  \mark \markup \small \bold "F" d'''8^( e''' d''' e''') d'''^( e''' d''' e''') \bar ":..:" % 102
  \mark \markup \small \bold "G" d'''8^( e''' d''' e''') d'''^( e''' d''' e''') \bar ":..:" \sheetBreak % 103
  \mark \markup \small \bold "H" \onString "Lift Fingers" d'''8\startTextSpan^( e''' d''' e''') d'''^( e''' d''' e''') \bar ":..:" % 104
  \mark \markup \small \bold "I" d'''8^( e''' d''' e''') d'''^( e''' d''' e''')\stopTextSpan \bar ":|." % 105
  d'''2\downbow^\markup \italic "vib." e'''\upbow^\markup \italic "vib." | % 106
  d'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 107
  \oneVoice \stemDown f''8\downbow b'' d''' e''' e''' d''' b'' f'' | % 108
  \oneVoice \stemDown f''8 b'' d''' e''' e''' d''' b''^"*"^( f'') \bar ":..:" % 109
  \oneVoice \stemDown f''8\upbow b'' d''' e''' e''' d''' b'' f'' | % 110
  \oneVoice \stemDown f''8 b'' d''' e''' e''' d''' b''^"*"^( f'') \bar ":..:" \break % 111
  \oneVoice \stemDown \tuplet 3/2 4 { f''8\downbow b'' d''' e''' d''' b'' f'' b'' d''' e''' d''' b'' } \bar ":..:" % 112
  \oneVoice \stemDown \tuplet 3/2 4 { e'''8\downbow d''' b'' f'' b'' d''' e''' d''' b'' f'' b'' d''' } \bar ":..:" \break % 113
  \oneVoice \stemDown f''8\downbow d''' b''^"†" e''' f'' d''' b'' e''' \bar ":..:" % 114
  \oneVoice \stemDown d'''8\downbow f'' e'''^"†" b'' d''' f'' e''' b'' \bar ":..:" % 115
  \oneVoice \stemDown b''8\downbow d''' f''^"‡" e''' b'' d''' f'' e''' \bar ":..:" % 116
  \oneVoice \stemDown d'''8\downbow b'' e'''^"‡" f'' d''' b'' e''' f'' \bar ":..:" \break % 117
  \oneVoice \stemDown f''8\downbow b'' d''' e''' f'' b'' d''' e''' \bar ":..:" % 118
  \oneVoice \stemDown e'''8\downbow d''' b'' f'' e''' d''' b'' f'' \bar ":|." % 119
  \voiceOne d'''1^\markup \italic "vib." \bar "||" \pageBreak \bar ".|:" % 120
  \voiceOne \mark \markup \small \bold "6th Position · A" e'''2^2\downbow f'''4\upbow( e''') \bar ":..:" % 121
  \mark \markup \small \bold "B" e'''2 f''' \bar ":..:" % 122
  \mark \markup \small \bold "C" e'''8^( f''' e''' f''') e'''^( f''' e''' f''') \bar ":..:" \sheetBreak % 123
  \mark \markup \small \bold "D" e'''4( f''') e'''( f''') \bar ":..:" % 124
  \mark \markup \small \bold "E" e'''8 f''' e''' f''' e''' f''' e''' f''' \bar ":..:" \break % 125
  \mark \markup \small \bold "F" e'''8^( f''' e''' f''') e'''^( f''' e''' f''') \bar ":..:" % 126
  \mark \markup \small \bold "G" e'''8^( f''' e''' f''') e'''^( f''' e''' f''') \bar ":..:" \sheetBreak % 127
  \mark \markup \small \bold "H" \onString "Lift Fingers" e'''8\startTextSpan^( f''' e''' f''') e'''^( f''' e''' f''') \bar ":..:" % 128
  \mark \markup \small \bold "I" e'''8^( f''' e''' f''') e'''^( f''' e''' f''')\stopTextSpan \bar ":|." % 129
  e'''2\downbow^\markup \italic "vib." f'''\upbow^\markup \italic "vib." | % 130
  e'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 131
  \oneVoice \stemDown g''8\downbow c''' e''' f''' f''' e''' c''' g'' | % 132
  \oneVoice \stemDown g''8 c''' e''' f''' f''' e''' c'''^"*"^( g'') \bar ":..:" % 133
  \oneVoice \stemDown g''8\upbow c''' e''' f''' f''' e''' c''' g'' | % 134
  \oneVoice \stemDown g''8 c''' e''' f''' f''' e''' c'''^"*"^( g'') \bar ":..:" \break % 135
  \oneVoice \stemDown \tuplet 3/2 4 { g''8\downbow c''' e''' f''' e''' c''' g'' c''' e''' f''' e''' c''' } \bar ":..:" % 136
  \oneVoice \stemDown \tuplet 3/2 4 { f'''8\downbow e''' c''' g'' c''' e''' f''' e''' c''' g'' c''' e''' } \bar ":..:" \break % 137
  \oneVoice \stemDown g''8\downbow e''' c'''^"†" f''' g'' e''' c''' f''' \bar ":..:" % 138
  \oneVoice \stemDown e'''8\downbow g'' f'''^"†" c''' e''' g'' f''' c''' \bar ":..:" % 139
  \oneVoice \stemDown c'''8\downbow e''' g''^"‡" f''' c''' e''' g'' f''' \bar ":..:" % 140
  \oneVoice \stemDown e'''8\downbow c''' f'''^"‡" g'' e''' c''' f''' g'' \bar ":..:" \break % 141
  \oneVoice \stemDown g''8\downbow c''' e''' f''' g'' c''' e''' f''' \bar ":..:" % 142
  \oneVoice \stemDown f'''8\downbow e''' c''' g'' f''' e''' c''' g'' \bar ":|." % 143
  \voiceOne e'''1^\markup \italic "vib." \bar "||" \break \sheetPage \bar ".|:" % 144
  \voiceOne \mark \markup \small \bold "7th Position · A" f'''2^2\downbow g'''4\upbow( f''') \bar ":..:" % 145
  \mark \markup \small \bold "B" f'''2 g''' \bar ":..:" % 146
  \mark \markup \small \bold "C" f'''8^( g''' f''' g''') f'''^( g''' f''' g''') \bar ":..:" \sheetBreak % 147
  \mark \markup \small \bold "D" f'''4( g''') f'''( g''') \bar ":..:" % 148
  \mark \markup \small \bold "E" f'''8 g''' f''' g''' f''' g''' f''' g''' \bar ":..:" \break % 149
  \mark \markup \small \bold "F" f'''8^( g''' f''' g''') f'''^( g''' f''' g''') \bar ":..:" % 150
  \mark \markup \small \bold "G" f'''8^( g''' f''' g''') f'''^( g''' f''' g''') \bar ":..:" \sheetBreak % 151
  \mark \markup \small \bold "H" \onString "Lift Fingers" f'''8\startTextSpan^( g''' f''' g''') f'''^( g''' f''' g''') \bar ":..:" % 152
  \mark \markup \small \bold "I" f'''8^( g''' f''' g''') f'''^( g''' f''' g''')\stopTextSpan \bar ":|." % 153
  f'''2\downbow^\markup \italic "vib." g'''\upbow^\markup \italic "vib." | % 154
  f'''1^\markup \italic "vib." \bar "||" \break \bar ".|:" % 155
  \oneVoice \stemDown a''8\downbow d''' f''' g''' g''' f''' d''' a'' | % 156
  \oneVoice \stemDown a''8 d''' f''' g''' g''' f''' d'''^"*"^( a'') \bar ":..:" % 157
  \oneVoice \stemDown a''8\upbow d''' f''' g''' g''' f''' d''' a'' | % 158
  \oneVoice \stemDown a''8 d''' f''' g''' g''' f''' d'''^"*"^( a'') \bar ":..:" \break % 159
  \oneVoice \stemDown \tuplet 3/2 4 { a''8\downbow d''' f''' g''' f''' d''' a'' d''' f''' g''' f''' d''' } \bar ":..:" % 160
  \oneVoice \stemDown \tuplet 3/2 4 { g'''8\downbow f''' d''' a'' d''' f''' g''' f''' d''' a'' d''' f''' } \bar ":..:" \break % 161
  \oneVoice \stemDown a''8\downbow f''' d'''^"†" g''' a'' f''' d''' g''' \bar ":..:" % 162
  \oneVoice \stemDown f'''8\downbow a'' g'''^"†" d''' f''' a'' g''' d''' \bar ":..:" % 163
  \oneVoice \stemDown d'''8\downbow f''' a''^"‡" g''' d''' f''' a'' g''' \bar ":..:" % 164
  \oneVoice \stemDown f'''8\downbow d''' g'''^"‡" a'' f''' d''' g''' a'' \bar ":..:" \break % 165
  \oneVoice \stemDown a''8\downbow d''' f''' g''' a'' d''' f''' g''' \bar ":..:" % 166
  \oneVoice \stemDown g'''8\downbow f''' d''' a'' g''' f''' d''' a'' \bar ":|." % 167
  \voiceOne f'''1^\markup \italic "vib." \bar "|." % 168
}

"violin-53-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  \bar ".|:"
  b'4_1( e'') e''2 \bar ":..:" % 1
  b'8_( e'' b' e'') b'_( e'' b' e'') \bar ":..:" % 2
  b'2 e'' \bar ":..:" \sheetBreak % 3
  b'8 e'' b' e'' b' e'' b' e'' \bar ":..:" % 4
  b'4( e'') b'( e'') \bar ":..:" \break % 5
  b'8_( e'' b' e'') b'_( e'' b' e'') \bar ":..:" % 6
  e''8_( b' e'' b') e''_( b' e'' b') \bar ":..:" \sheetBreak % 7
  b'8_( e'' b' e'') b'_( e'' b' e'') \bar ":..:" % 8
  e''8_( b' e'' b') e''_( b' e'' b') \bar ":|." % 9
  b'2 e'' | % 10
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
  c''4_1( f'') f''2 \bar ":..:" % 25
  c''8_( f'' c'' f'') c''_( f'' c'' f'') \bar ":..:" % 26
  c''2 f'' \bar ":..:" \sheetBreak % 27
  c''8 f'' c'' f'' c'' f'' c'' f'' \bar ":..:" % 28
  c''4( f'') c''( f'') \bar ":..:" \break % 29
  c''8_( f'' c'' f'') c''_( f'' c'' f'') \bar ":..:" % 30
  f''8_( c'' f'' c'') f''_( c'' f'' c'') \bar ":..:" \sheetBreak % 31
  c''8_( f'' c'' f'') c''_( f'' c'' f'') \bar ":..:" % 32
  f''8_( c'' f'' c'') f''_( c'' f'' c'') \bar ":|." % 33
  c''2 f'' | % 34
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
  d''4_1( g'') g''2 \bar ":..:" % 49
  d''8_( g'' d'' g'') d''_( g'' d'' g'') \bar ":..:" % 50
  d''2 g'' \bar ":..:" \sheetBreak % 51
  d''8 g'' d'' g'' d'' g'' d'' g'' \bar ":..:" % 52
  d''4( g'') d''( g'') \bar ":..:" \break % 53
  d''8_( g'' d'' g'') d''_( g'' d'' g'') \bar ":..:" % 54
  g''8_( d'' g'' d'') g''_( d'' g'' d'') \bar ":..:" \sheetBreak % 55
  d''8_( g'' d'' g'') d''_( g'' d'' g'') \bar ":..:" % 56
  g''8_( d'' g'' d'') g''_( d'' g'' d'') \bar ":|." % 57
  d''2 g'' | % 58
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
  e''4_1( a'') a''2 \bar ":..:" % 73
  e''8_( a'' e'' a'') e''_( a'' e'' a'') \bar ":..:" % 74
  e''2 a'' \bar ":..:" \sheetBreak % 75
  e''8 a'' e'' a'' e'' a'' e'' a'' \bar ":..:" % 76
  e''4( a'') e''( a'') \bar ":..:" \break % 77
  e''8_( a'' e'' a'') e''_( a'' e'' a'') \bar ":..:" % 78
  a''8_( e'' a'' e'') a''_( e'' a'' e'') \bar ":..:" \sheetBreak % 79
  e''8_( a'' e'' a'') e''_( a'' e'' a'') \bar ":..:" % 80
  a''8_( e'' a'' e'') a''_( e'' a'' e'') \bar ":|." % 81
  e''2 a'' | % 82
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
  f''4_1( b'') b''2 \bar ":..:" % 97
  f''8_( b'' f'' b'') f''_( b'' f'' b'') \bar ":..:" % 98
  f''2 b'' \bar ":..:" \sheetBreak % 99
  f''8 b'' f'' b'' f'' b'' f'' b'' \bar ":..:" % 100
  f''4( b'') f''( b'') \bar ":..:" \break % 101
  f''8_( b'' f'' b'') f''_( b'' f'' b'') \bar ":..:" % 102
  b''8_( f'' b'' f'') b''_( f'' b'' f'') \bar ":..:" \sheetBreak % 103
  f''8_( b'' f'' b'') f''_( b'' f'' b'') \bar ":..:" % 104
  b''8_( f'' b'' f'') b''_( f'' b'' f'') \bar ":|." % 105
  f''2 b'' | % 106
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
  g''4_1( c''') c'''2 \bar ":..:" % 121
  g''8_( c''' g'' c''') g''_( c''' g'' c''') \bar ":..:" % 122
  g''2 c''' \bar ":..:" \sheetBreak % 123
  g''8 c''' g'' c''' g'' c''' g'' c''' \bar ":..:" % 124
  g''4( c''') g''( c''') \bar ":..:" \break % 125
  g''8_( c''' g'' c''') g''_( c''' g'' c''') \bar ":..:" % 126
  c'''8_( g'' c''' g'') c'''_( g'' c''' g'') \bar ":..:" \sheetBreak % 127
  g''8_( c''' g'' c''') g''_( c''' g'' c''') \bar ":..:" % 128
  c'''8_( g'' c''' g'') c'''_( g'' c''' g'') \bar ":|." % 129
  g''2 c''' | % 130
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
  a''4_1( d''') d'''2 \bar ":..:" % 145
  a''8_( d''' a'' d''') a''_( d''' a'' d''') \bar ":..:" % 146
  a''2 d''' \bar ":..:" \sheetBreak % 147
  a''8 d''' a'' d''' a'' d''' a'' d''' \bar ":..:" % 148
  a''4( d''') a''( d''') \bar ":..:" \break % 149
  a''8_( d''' a'' d''') a''_( d''' a'' d''') \bar ":..:" % 150
  d'''8_( a'' d''' a'') d'''_( a'' d''' a'') \bar ":..:" \sheetBreak % 151
  a''8_( d''' a'' d''') a''_( d''' a'' d''') \bar ":..:" % 152
  d'''8_( a'' d''' a'') d'''_( a'' d''' a'') \bar ":|." % 153
  a''2 d''' | % 154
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
