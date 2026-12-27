\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 59–63 页

"viola-24" = \absolute {
  \clef alto \key d \minor \numericTimeSignature \time 2/4
  \tempo "Tema. Quasi Presto"
  \voiceOne
  \oneVoice d'8[^4\downbow\p( r16 d'16]\staccato^0) d'\upbow( f' e' d') | % 1
  a'8[^4( r16 a]\staccato^1) a_( cis' b! a) | % 2
  d'8[^4( r16 d']\staccato^0) d'( f' e' d') | % 3
  a'4( a8) r \bar ":|." % 4
  d''8[( r16 d'']\staccato^1) d''( ees'' d'' c'') | % 5
  bes'8[( r16 g']\staccato^1) g'( bes' a' g') | % 6
  c''8[( r16 c'']\staccato^1) c''( d'' c'' bes') | % 7
  a'8[( r16 f']\staccato) f'( a' g' f') | % 8
  bes'8[( r16 e']\staccato^1) e'( g' f' e') | % 9
  a'8[( r16 d']\staccato) d'( f' e' d') | % 10
  bes8[( r16 gis']\staccato^4) a( a' g'!) e'\staccato | % 11
  d'4\accent^4( d8) r \bar "||" % 12
  \tempo "Var.1" \plainTriplets \clef treble \grace { d''16_(^1 f''^3 } \tuplet 3/2 4 { a''8)\accent^4\p f''\staccato\upbow_\=1( d''\staccato\upbow \clef alto a'\staccato^( f'\staccato d'\staccato)\=1) } | % 13
  \grace { a'16_(^0 cis'' } \tuplet 3/2 4 { e''8) cis''\staccato\upbow_\=1( a'\staccato e'\staccato^( cis'\staccato a\staccato)\=1) } | % 14
  \clef treble \grace { d''16_( f'' } \tuplet 3/2 4 { a''8)\accent f''\staccato\upbow_\=1( d''\staccato \clef alto a'\staccato^( f'\staccato d'\staccato)\=1) } | % 15
  a'4\accent a8 r \bar ":|." % 16
  \clef treble \grace { fis''16_(^1 a''^3 } \tuplet 3/2 4 { d'''8)\accent\f a''\staccato fis''\staccato \clef alto d''\staccato^(_"A" a'\staccato fis'\staccato) } | % 17
  \grace { g16_(^0 bes^1 } \tuplet 3/2 4 { d'8)\accent^3 g'\staccato^1 bes'\staccato_"D" \clef treble d''\staccato^( g''\staccato bes''\staccato) } | % 18
  \grace { e''16_(^1 g''^3 } \tuplet 3/2 4 { c'''8)\accent^4 g''\staccato e''\staccato \clef alto c''\staccato^3^( g'\staccato^4 e'\staccato^2) } | % 19
  \grace { f16_(^1 a^3 } \tuplet 3/2 4 { c'8)\accent f'\staccato a'\staccato \clef treble c''\staccato^( f''\staccato a''\staccato) } | % 20
  \grace { bes''16_(^4 g''^3 } \tuplet 3/2 4 { e''8\staccato^1\p) cis''\staccato^2^( bes'!\staccato \clef alto g'\staccato e'\staccato cis'\staccato) } | % 21
  \grace { a''16_(^4 f''^3 } \tuplet 3/2 4 { d''8)\accent^1 a'\staccato^0^( f'\staccato d'\staccato a\staccato f\staccato) } | % 22
  \grace { g16_(^0 bes^1 } \tuplet 3/2 4 { e'8)\accent^4 g'\staccato^( bes'\staccato a\staccato^1 a'\staccato cis'\staccato) } | % 23
  d'4\accent( d8) r \bar "||" % 24
  \tempo "Var.2" d'16^0^( cis'^4 d'^0 cis'^4 \grace { ees'8^1_\=1( } d'16\=1)\accent e' f' g') | % 25
  a'16^0^( gis'^4 a'^0 gis'^4 \slashedGrace { bes'8^1_\=1( } a'16\=1)\accent g' f' e') | % 26
  d'16^0^( cis'^4 d'^0 cis'^4 \grace { ees'8^1_\=1( } d'16\=1)\accent e' f' g') | % 27
  a'16^0^( gis'^4 a'^0 gis'^4 \slashedGrace { bes'8_\=1( } a'8\noBeam\=1)\accent^0 a8\noBeam) | % 28
  d'16^0^( cis'^4 d'^0 cis'^4 \grace { ees'8^1_\=1( } d'16\=1)\accent e' f' g') | % 29
  a'16^0^( gis'^4 a'^0 gis'^4 \slashedGrace { bes'8^1_\=1( } a'16\=1)\accent g' f' e') | % 30
  d'16^0^( cis'^4 d'^0 cis'^4 \grace { ees'8^1_\=1( } d'16\=1)\accent e' f' g') | % 31
  a'16^0^( gis'^4 a'^0 gis'^4 \slashedGrace { bes'8_\=1( } a'8\noBeam\=1)\accent^0 a8\noBeam) | % 32
  d''16^1^( cis''^4 d'' cis'' \slashedGrace { ees''8_\=1( } d''16\=1)\accent c'' bes' a') | % 33
  g'16^1^( fis'^4 g' fis' \slashedGrace { aes'8_\=1( } g'16\=1)\accent a' bes' g') | % 34
  c''16^1^( b'^4 c'' b' \slashedGrace { des''8_\=1( } c''16\=1)\accent bes' a' g') | % 35
  f'16^1^( e'^4 f' e' \slashedGrace { ges'8_\=1( } f'16\=1)\accent g' a' f') | % 36
  bes'16^1^( a'^4 bes' a' \slashedGrace { c''8_\=1( } bes'16\=1)\accent g' f' e') | % 37
  a'16^0^( gis'^4 a' gis' \slashedGrace { bes'8_\=1( } a'16\=1)\accent^0 f' e' d') | % 38
  e'16^( dis'^4 e' dis' \slashedGrace { f'8_\=1( } e'16\=1)\accent bes'^3 a' cis') | % 39
  d'16^( cis' d' cis' \slashedGrace { e'8_\=1( } d'8\=1)\accent) r \bar "||" % 40
  \tempo "Var.3" \stemUp <f_1 f'^4>4._(_"G C" <d_1 d'^4>8) | % 41
  <cis cis'>8_\accent^( <e e'>8_\accent \stemNeutral <a a'>4\accent) | % 42
  \stemUp <f f'>4._( <d d'>8) \stemNeutral | % 43
  <e e'>8[\accent^( <gis gis'>\accent <bes! bes'!>\accent <a a'>]\accent) | % 44
  \stemUp <f_1 f'^4>4._( <d_1 d'^4>8) \stemNeutral | % 45
  \stemUp <cis cis'>8^( <e e'>8 \stemNeutral <a a'>4\accent) | % 46
  \stemUp <f f'>4._( <d d'>8) \stemNeutral | % 47
  <e e'>8[\accent^( <gis gis'>\accent <bes! bes'!>\accent <a a'>]\accent) | % 48
  <d' d''>4.^( \stemUp <fis fis'>8) \stemNeutral | % 49
  <g g'>8[\accent^( <a a'>\accent <bes! bes'!>\accent <b b'>]\accent) | % 50
  <c' c''>4.^( \stemUp <e e'>8) \stemNeutral | % 51
  <f f'>8[\accent^( <g g'>\accent <gis gis'>\accent <a a'>]\accent) | % 52
  <bes! bes'!>4. \stemUp <e e'>8^( \stemNeutral | % 53
  <a a'>4.) \stemUp <d d'>8_( | % 54
  <e e'>8[) <bes bes'>_( <a a'> <dis cis'>]) | % 55
  <e e'>4_( <d d'>8) r \stemNeutral \bar "||" % 56
  \tempo "Var.4" \clef treble \stemDown d''16^1\p^(_\=1( d'''^4 cis'''^3 c'''^2 b''^1 bes''^3 a''^2 gis''^1\=1) | % 57
  bes''16_\=1(_\markup \italic "restez" a'' gis'' bes'' a'' e'' cis'' a'^0)\=1) | % 58
  d''16^1^(_\=1( d'''^4 cis''' c''' b'' bes'' a'' gis''\=1) | % 59
  bes''16_\=1( a'' gis'' bes'' a''8 a'\staccato^0)\=1) | % 60
  d''16^1\p^(_\=1( d'''^4 cis'''^3 c'''^2 b''^1 bes''^3 a''^2 gis''^1\=1) | % 61
  bes''16_\=1(_\markup \italic "restez" a'' gis'' bes'' a'' e'' cis'' a'^0)\=1) | % 62
  d''16^1^(_\=1( d'''^4 cis''' c''' b'' bes'' a'' gis''\=1) | % 63
  bes''16_\=1( a'' gis'' bes'' a''8 a'\staccato^0)\=1) | % 64
  d''16^1_"D A"^(_\=1( d'''^4 cis'''^3 c'''^2 b''^1 bes''^3 a''^2 g''!^1\=1) | % 65
  fis''16^3_"A"_\=1( a''^4 d''^1 fis'' g'' d''^1 bes'^3 g'^1)\=1) | % 66
  c''16^1_"D"^( c'''^4_"A" b''^3 bes''^2 a''^1 aes''^3 g''^2 f''!^1 | % 67
  e''16^3_"A" g''^4 c''^1 e''^3 f'' c'' a' f') | % 68
  bes'16^1^( bes''^4 a''^3 aes''^2 g''^1 fis''^3 f''^2 e''^1) | % 69
  a'16^1^( a''^4 gis''^3 g''^2 fis''^1 f''^3 e''^2 d''^1) | % 70
  \stemUp bes'16^3_( a'^2 aes'^2 g'^1 fis'^4 f'^4 e' cis' \stemDown | % 71
  d'16^0) d'''^4^( a''^1 f''^3 d''^1 a'^0 \clef alto f'^2 d'^0) \stemNeutral \bar "||" % 72
  \tempo "Var.5" \stemUp d8_\accent \stemDown bes'16^4^([ bes^1 a'^4 a^1)] \stemUp d8_\accent_( | % 73
  cis8) \clef treble \stemDown gis''16^4^([ gis'^1 a''^4 a'^1)] \stemUp \clef alto cis8_\accent_( | % 74
  d8) \stemDown bes'16^([ bes a' a)] \stemUp d8_\accent_( | % 75
  cis8) \clef treble \stemDown gis''16^([ gis' a'' a')] \stemUp r8 \bar ":|." % 76
  \clef alto fis8_\accent \clef treble \stemDown ees'''16^4^([ ees''^1 d'''^4 d''^1)] \stemUp \clef alto fis!8_\accent^1_( | % 77
  g8)^2 \stemDown a'16^4^([ a^1 bes'^4 bes^1)] \stemUp f!8_\accent^2_( | % 78
  e8) \clef treble \stemDown des'''16^([ des'' c''' c'')] \stemUp \clef alto e8_\accent^2_( | % 79
  f8) \stemDown gis'16^4^([ gis^1 a' a)] \stemUp f8_\accent^1_( | % 80
  g!8) \clef treble \stemUp e''16_4_"D"[ e'_1_"G" ees''_4 e'_1] \stemUp \clef alto g8_\accent_2_( | % 81
  a8) \stemDown cis''16^4^([ cis'^1 d'' d')] \stemUp bes8^\accent_3_( | % 82
  g8_1) \clef treble \stemDown bes''16^4[ bes'^1 a''^4 a'^1] \stemUp \clef alto a8^\accent_3_( | % 83
  d8^1) \stemDown f''16^4^([ f'^1 d''^2 d'^0)] \stemUp r8 \stemNeutral \bar "||" % 84
  \tempo "Var.6" \clef treble <f''^4 a''^2>4. <e''^4 g''^2>16^( <d'' f''> | % 85
  \clef alto <cis''^4 e''^2>16 <bes'!^3 d''^1> <a'^4 cis''!^2> <g'^3 bes'^1> <f'^2 a'^0> <e'^4 g'^2> <d' f'> <cis'^3 e'^1>) | % 86
  <d' f'>4. <e'^3 g'^1>16^( <f' a'> | % 87
  <e'^4 g'^2>16 <d' f'> <cis'^3 e'^1> <bes! d'^0> \stemUp <a^3 cis'!^1>4) \stemNeutral | % 88
  \clef treble <f''^2 a''^4>4. <e''^4 g''^2>16^( <d'' f''> | % 89
  \clef alto <cis''^4 e''^2>16 <bes'!^3 d''^1> <a'^4 cis''!^2> <g'^3 bes'^1> <f'^2 a'^0> <e'^4 g'^2> <d' f'> <cis'^3 e'^1>) | % 90
  <d' f'>4. <e'^3 g'^1>16^( <f' a'> | % 91
  <e'^4 g'^2>16 <d' f'> <cis'^3 e'^1> <bes! d'^0> \stemUp <a^3 cis'!^1>4) | % 92
  \clef treble <d' fis''^3>4. \stemNeutral <e'^1 g''^4>16^( <fis' a''> | % 93
  <g' bes''>16 <a' c'''> <bes' d'''> <c'' e'''!> <d'' fis'''> <e'' g'''> <fis'' a'''> <g'' bes'''>) | % 94
  \clef alto \stemUp \onString "G C" <c e'^3>4.\startTextSpan <d_1 f'^4>16_\=1(^( <e g'> | % 95
  \stemNeutral <f a'>16 <g bes'> <a c''> <bes d''>\stopTextSpan\=1) \onString "D G" <c' e''>\startTextSpan_\=1( <d' f''> <e' g''> <f' a''>)\=1) | % 96
  <g' bes''>4.^( <f' a''>16 <e' g''>) | % 97
  <f' a''>4.^( <e' g''>16 <d' f''>\stopTextSpan) | % 98
  <g_0 bes'^4>8^( <a_1 a'^4>16 <bes g'> <a f'> <d' f'> <a e'> <cis' e'>) | % 99
  \voiceOne d'4\upbow^( d8) r \oneVoice \bar "||" % 100
  \tempo "Var.7" \clef treble \tuplet 3/2 8 { a''16\downbow^3\p^( bes'' a'') } f''4\accent \clef alto \tuplet 3/2 8 { d''16^3^"D"^( e'' d'') } | % 101
  \tuplet 3/2 8 { e''16[^1^"A"^( f'' e'') cis''^( d'' cis'']) a'[^( bes' a']) } a8^2 | % 102
  \clef treble \tuplet 3/2 8 { a''16^3^( bes'' a'') } f''4\accent \clef alto \tuplet 3/2 8 { d16^1_( e d) } | % 103
  \stemUp \tuplet 3/2 8 { e16[_( f e) a^1^"G"_( bes a]) \stemNeutral cis'[^( d' cis']) } a8 \bar ":|." % 104
  \clef treble \tuplet 3/2 8 { a''16^3^( bes'' a'') } fis''4\accent \tuplet 3/2 8 { d''16^3^"D"^( e'' d'') } | % 105
  \tuplet 3/2 8 { g''16^"A"^( a'' g'') \clef alto d'^0^( ees' d') \stemUp bes_( c' bes) g_( a g) \stemNeutral } | % 106
  \clef treble \tuplet 3/2 8 { g''16^3^( a'' g'') } e''4\accent \tuplet 3/2 8 { c''16^3^"D"^( d'' c'') } | % 107
  \tuplet 3/2 8 { f''16^"A"^( g'' f'') \clef alto c'^1^( d' c') \stemUp a_( bes a) f_( g f) \stemNeutral } | % 108
  \clef treble \tuplet 3/2 8 { g''16^2^( a'' g'') } bes''4\accent \clef alto \stemUp \tuplet 3/2 8 { g16_1^"C"_( a g) } \stemNeutral | % 109
  \clef treble \tuplet 3/2 8 { f''16^2^( g'' f'') } a''4\accent^\=1( \clef alto \stemUp \tuplet 3/2 8 { f16_1_( g f)\=1) } \stemNeutral | % 110
  \clef treble \stemDown \tuplet 3/2 8 { g''16^3^( a'' g'') \clef alto e^1^( f e) \clef treble \stemUp e''_3_( f'' e'') \clef alto cis_1_( d cis) } | % 111
  \tuplet 3/2 8 { d16_1_( e d) \clef treble d''_( e'' d'') } \clef alto d4\downbow \stemNeutral \bar "||" % 112
  \tempo "Var.8" \voiceOne a'8[^0\downbow a'^0\downbow a'^0\downbow a']^0\downbow | % 113
  a'8[^0^\markup \italic "simile" e''^4 e''^4 a']^0 | % 114
  a'8[^0 a'^0 a'^0 a']^0 | % 115
  a'8[^0 d''^3 cis''^2 a']^0 | % 116
  a'8[^0 a'^0 a'^0 a']^0 | % 117
  a'8[^0 e''^4 e''^4 a']^0 | % 118
  a'8[^0 a'^0 a'^0 a']^0 | % 119
  a'8[^0 d''^3 cis''^2 a']^0 | % 120
  a'8[^0 a'^0 a'^0 a']^0 \oneVoice | % 121
  \clef treble \stemUp <g_0 bes'^1 g''^2>8[ <g_0 c''^2 a''^3> <g_0 d''^3 bes''^4> <g_0 bes'^1 g''^2>] | % 122
  \clef alto <c_0 g e'>8[ <c_0 a f'!> <c_0 bes! g'> <c_0 g e'>] \stemNeutral | % 123
  \voiceOne \clearScript <f_1 a'^2>8[ \clearScript <g_2 bes'!^3> \clearScript <a_3 c''^4> \clearScript <f_1 a'^2^1>] | % 124
  bes'8[^3 g'^1 a'^3 bes']^3 \oneVoice | % 125
  \stemUp <f_1 f'^4 a'^2>8[ <e_1 e'^4 g'^2> <d_1 d'^4 f'^2> <d c' fis'>] | % 126
  \stemDown <g_4 bes!_2 g'^3>8[ <gis_1 f'^2 d''^3> <a_1 f' d''> <a e' cis''>] | % 127
  <d'^4 f'^2 d''^3>4 \stemNeutral d8_1 r \bar ".|:" % 128
  \tempo "Var.9" \stemDown f''16\upbow^3_4 d''^1_3^"+" a'^0^"+" f'\downbow d'^0^"+" a'\upbow f'^"+" d'^"+" | % 129
  e''16\downbow cis''^"+" a'^"+" g''\upbow e''^"+" a'^"+" cis''^1 a'^"+" | % 130
  f''16\upbow^3_4 d''^1_3^"+" a'^"+" f'\downbow d'^"+" a'\upbow f'^"+" d'^"+" | % 131
  e''16\downbow cis''^"+" a'^"+" a'\upbow^4 e'^"+" cis'\downbow a8^"+" \bar ":|." % 132
  a''16^4\upbow fis''^3^"+" d''^1^"+" a'^0 fis'\downbow^2 d'^"+" c'!\upbow a^"+" | % 133
  bes16\downbow g^"+" g''\upbow d''^"+" bes'\downbow g'^"+" bes\upbow g^"+" | % 134
  g''16\downbow^4 e''^"+" c''\upbow^2 bes'^1^"+" g'\downbow^3 e'^"+" bes\upbow g^"+" | % 135
  a16\downbow^4 f^2^"+" f''\upbow c''^"+" a'\downbow f'^"+" a\upbow f^"+" | % 136
  e''16\downbow^4 d''^"+" cis''^"+" bes'!^"+" a'^"+" g'\upbow f'^"+" e'^"+" | % 137
  \stemUp d'16^"+" c'!\downbow bes^"+" a^"+" g^"+" f\upbow e^"+" d^"+" | % 138
  \stemDown bes16\downbow g^"+" d''\upbow bes'^"+" cis'\downbow a^"+" e''\upbow cis''^"+" | % 139
  d''16\upbow a'^"+" f'\upbow d'^"+" \stemNeutral d8_"pizz." r \bar "||" % 140
  \tempo "Var.10" \clef treble \stemDown d'''4.^3\p^"arco" a''16^1^( f'''^4 | % 141
  e'''16^4 d'''^3 cis'''^3 b''^2 a''^1 b'' cis''' a'') | % 142
  d'''4^2^(~ d'''16 e''' f'''^2 g''') | % 143
  gis'''8.^3^( a'''16\flageolet^3 a''4\flageolet^2) | % 144
  d'''4.^3 a''16^1^( f'''^4 | % 145
  e'''16^4 d'''^3 cis'''^3 b''^2 a''^1 b'' cis''' a'') | % 146
  d'''4^2^(~ d'''16 e''' f'''^2 g''') | % 147
  gis'''8.^3^( a'''16\flageolet^3 a''4\flageolet^2) | % 148
  d'''4~ d'''16 a'''^( fis'''^3 d'''^1 | % 149
  c'''16^3 a'' fis''^3 d'' \clef alto c''^4 bes'! a' g') | % 150
  \clef treble c'''4^1~ c'''16 g'''^( e'''^3 c'''^1 | % 151
  bes''16^3 g'' e'' c'' \clef alto bes'^4 a'^3 g'^2 f'^1) | % 152
  \clef treble bes''4^4~ bes''16 g''^4^( e'' d'' | % 153
  \stemUp cis''16 a' g' e' f'^3 a' d'' c'') \stemDown | % 154
  bes'16_"A"^( g''^4 e'' d'' cis'' e'''^4 cis'''^3 a''^1) | % 155
  \slashedGrace { cis'''8_( } d'''4)^( d''8^0) r \stemNeutral \bar "||" % 156
  \tempo "Var.11" \numberedTriplets \clef alto \stemDown <f a>16^( <d' a'>) <f a>^( <d' a'>) <e cis'>^( <e' a'>) <d a>^( <f' a'>) | % 157
  cis32^1^([ e^3 a^2 cis'^1 e' a' cis''^1 e''] \clef treble a''16) cis'''\staccato^1^( e'''\staccato^3 a'''\staccato\flageolet^4) | % 158
  \clef alto <f a>16^( <d' a'>) <f a>^( <d' a'>) <e cis'>^( <a' e''>) <d a>^( <f' d''>) | % 159
  <cis a>16 \clef treble a''^4 e''^1 cis'' \clef alto a'^1 e'\tenuto^2^( cis'\tenuto^4 a\tenuto^2) \bar ":|." % 160
  <fis_1 d'>16^( <a' fis''>) <fis d'>^( <a' fis''>) <g_1 d'>^( <bes'! g''>) <a_1 fis'>^( <d'' a''>) | % 161
  \tuplet 7/4 4 { bes16^4^( g bes d' g'^1 bes'^1 d''^3 } \clef treble g''16^2) bes''\staccato^1^( d'''\staccato^3 g'''\staccato^4) | % 162
  \clef alto <e_1 c'>16^( <g' e''>) <e c'>^( <g' e''>) <f_1 c'>^( <a' f''>) <g_1 e'>^( <c'' g''>) | % 163
  \tuplet 7/4 4 { a16^4^( f a c' f' a'^1 c'' } \clef treble f''16) a''\staccato^1^( c'''\staccato^3 f'''\staccato^4) | % 164
  \clef alto <g_1 e'^3>16^( <bes'^2 g''^4>) <g e'>^( <bes' g''>) <f_1 d'>^( <a' f''>) <e_1 cis'>^( <a' e''>) | % 165
  <d_1 a>16^( <f' d''>) <e_1 cis'>^( <a' e''>) <f_1 d'>^( <a' f''>) <gis_1 f'^2>^( \clef treble <d''_3 b''^4>) | % 166
  \clef alto \tuplet 6/4 4 { a16^1^( d' f' a' d''^3 f''^4) a^1^( cis' e' a' cis'' e'') } \bar "||" % 167
  \tempo "Finale" \tuplet 6/4 4 { \stemUp d16_(_\=1( f a c' f' a') \stemDown d''^( a' f' d' a f)\=1) } \bar "||" % 168
  \tuplet 6/4 4 { \stemUp d16_(_\=1( fis a c' fis' a') \stemDown d''^( a' fis' d' a fis)\=1) } | % 169
  \tuplet 6/4 4 { g16^0^( bes^2 d'^0 g'^1 bes'^1 d'' } \clef treble g''16) bes''\staccato^1^( d'''\staccato^3 g'''\staccato^4) | % 170
  \clef alto <cis bes!>16^(\f <g' e''>) <e_1 cis'>^( <bes' g''>) <g e'>^( \clef treble <cis'' bes''!>) \clef alto <cis bes>^( <g' e''>) | % 171
  \tuplet 6/4 4 { \stemUp d16_(_\=1(\p f a d' f' a') \stemDown d''^( a' f' d' a f)\=1) } | % 172
  \tuplet 6/4 4 { \stemUp d16_(_\=1( fis a c' fis' a') \stemDown d''^( a' fis' d' a fis)\=1) } | % 173
  \tuplet 6/4 4 { g16^0^( bes^2 d'^0 g'^1 bes'^1 d'' } \clef treble g''16) bes''\staccato^1^( d'''\staccato^3 g'''\staccato^4) | % 174
  \clef alto <cis bes!>16^(\f <g' e''>) <e_1 cis'>^( <bes' g''>) <g e'>^( \clef treble <cis'' bes''!>) \clef alto <cis bes>^( <g' e''>) \bar "||" % 175
  \key d \major \tuplet 6/4 4 { \stemUp d16_(_\=1(\p fis a \clearScript d'^0 fis' \clearScript a'^0) \stemDown d''^( a' fis' d' a fis)\=1) } | % 176
  \stemUp \tuplet 7/4 4 { d16_(_\=1( fis a d' fis' \clearScript a'^0 d''_1) fis''_( d'' a'_0 fis' d' a fis)\=1) } | % 177
  \stemDown d32^(_\=1([ fis a d'] fis'[ a'^0 d''^1 fis'']^3\=1) a''^4_\=1([ fis''^3 d'' a']^0 fis'^2[ d' a fis])\=1) | % 178
  \tuplet 9/8 4 { d32^(_\=1( fis a d'^0 fis' a'^1 \clef treble d''^4 fis'' a''^1\=1) d'''^4_\=1( a''^1 fis''^3 d'' \clef alto a'^0 fis'^2 d' a fis)\=1) } \stemNeutral | % 179
  \stemUp d2\trill\upbow_(~ | % 180
  \afterGrace d2\trill\downbow { cis16\upbow d)\downbow } \stemNeutral | % 181
  <d a fis' d''>8\upbow\ff r r4\fermata \bar "|." % 182
}

"viola-24-lower" = \absolute {
  \key d \minor \numericTimeSignature \time 2/4
  \voiceTwo
  s2 | % 1
  s2 | % 2
  s2 | % 3
  s2 | % 4
  s2 | % 5
  s2 | % 6
  s2 | % 7
  s2 | % 8
  s2 | % 9
  s2 | % 10
  s2 | % 11
  s2 | % 12
  s2 | % 13
  s2 | % 14
  s2 | % 15
  s2 | % 16
  s2 | % 17
  s2 | % 18
  s2 | % 19
  s2 | % 20
  s2 | % 21
  s2 | % 22
  s2 | % 23
  s2 | % 24
  s2 | % 25
  s2 | % 26
  s2 | % 27
  s2 | % 28
  s2 | % 29
  s2 | % 30
  s2 | % 31
  s2 | % 32
  s2 | % 33
  s2 | % 34
  s2 | % 35
  s2 | % 36
  s2 | % 37
  s2 | % 38
  s2 | % 39
  s2 | % 40
  s2 | % 41
  s2 | % 42
  s2 | % 43
  s2 | % 44
  s2 | % 45
  s2 | % 46
  s2 | % 47
  s2 | % 48
  s2 | % 49
  s2 | % 50
  s2 | % 51
  s2 | % 52
  s2 | % 53
  s2 | % 54
  s2 | % 55
  s2 | % 56
  s2 | % 57
  s2 | % 58
  s2 | % 59
  s2 | % 60
  s2 | % 61
  s2 | % 62
  s2 | % 63
  s2 | % 64
  s2 | % 65
  s2 | % 66
  s2 | % 67
  s2 | % 68
  s2 | % 69
  s2 | % 70
  s2 | % 71
  s2 | % 72
  s2 | % 73
  s2 | % 74
  s2 | % 75
  s2 | % 76
  s2 | % 77
  s2 | % 78
  s2 | % 79
  s2 | % 80
  s2 | % 81
  s2 | % 82
  s2 | % 83
  s2 | % 84
  s2 | % 85
  s2 | % 86
  s2 | % 87
  s2 | % 88
  s2 | % 89
  s2 | % 90
  s2 | % 91
  s2 | % 92
  s2 | % 93
  s2 | % 94
  s2 | % 95
  s2 | % 96
  s2 | % 97
  s2 | % 98
  s2 | % 99
  d'4 s4 | % 100
  s2 | % 101
  s2 | % 102
  s2 | % 103
  s2 | % 104
  s2 | % 105
  s2 | % 106
  s2 | % 107
  s2 | % 108
  s2 | % 109
  s2 | % 110
  s2 | % 111
  s2 | % 112
  <d'_4 f'_2>8[\f <f'_4 a'_2> <e'_3 g'_1> <d'_4 f'_2>] | % 113
  <cis' e'>8[_\markup \italic "segue" <a e'> <b! d'> <cis' e'>] | % 114
  <d'_4 f'_2>8[ <f'_4 a'_2> <e'_3 g'_1> <d'_4 f'_2>] | % 115
  <cis'_1 e'>8[ <bes!_2 gis'_4> <a_1 a'_4> <a e'>] | % 116
  <d'_4 f'!>8[ <f'_4 a'_2> <e'_3 g'_1> <d'_4 f'_2>] | % 117
  <cis' e'>8[ <a e'> <b d'> <cis' e'>] | % 118
  <d'_4 f'_2>8[ <f'_4 a'_2> <e'_3 g'_1> <d'_4 f'_2>] | % 119
  <cis'_1 e'>8[ <bes!_4 gis'_2> <a_1 a'_4> <a e'>] | % 120
  <d'_4 fis'_2>8[ <e'_3 g'_1> <fis'_4 a'_2> <d'_3 fis'>] | % 121
  s2 | % 122
  s2 | % 123
  \clearScript c'8[_1 \clearScript c'_1 \clearScript c'_1 \clearScript c']_1 | % 124
  <g_2 e'_4>8[ <g_2 e'_4> <g_2 e'_4> <g_2 e'_4>] | % 125
  s2 | % 126
  s2 | % 127
  s2 | % 128
  s2 | % 129
  s2 | % 130
  s2 | % 131
  s2 | % 132
  s2 | % 133
  s2 | % 134
  s2 | % 135
  s2 | % 136
  s2 | % 137
  s2 | % 138
  s2 | % 139
  s2 | % 140
  s2 | % 141
  s2 | % 142
  s2 | % 143
  s2 | % 144
  s2 | % 145
  s2 | % 146
  s2 | % 147
  s2 | % 148
  s2 | % 149
  s2 | % 150
  s2 | % 151
  s2 | % 152
  s2 | % 153
  s2 | % 154
  s2 | % 155
  s2 | % 156
  s2 | % 157
  s2 | % 158
  s2 | % 159
  s2 | % 160
  s2 | % 161
  s2 | % 162
  s2 | % 163
  s2 | % 164
  s2 | % 165
  s2 | % 166
  s2 | % 167
  s2 | % 168
  s2 | % 169
  s2 | % 170
  s2 | % 171
  s2 | % 172
  s2 | % 173
  s2 | % 174
  s2 | % 175
  s2 | % 176
  s2 | % 177
  s2 | % 178
  s2 | % 179
  s2 | % 180
  s2 | % 181
  s2 \bar "|." % 182
}
