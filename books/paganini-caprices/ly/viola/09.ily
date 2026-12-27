\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 28–29 页

"viola-09" = \absolute {
  \clef treble \key a \major \numericTimeSignature \time 2/4 \partial 8
  \tempo "Allegretto"
  <cis''_4 e''^2>16\staccato( <b' d''>\staccato) | % 0
  <a'_4 cis''^0>8 <a' cis''>16_\staccato( <e'_3 b'^3>_\staccato) <cis'_2 a'^1>8 <cis''_4 e''^2>16_\staccato( <b' d''>_\staccato) | % 1
  <a'_4 cis''^0>8 <a' cis''>16_\staccato( <e'_3 b'^3>_\staccato) <cis'_1 a'^2>8 <cis' a'>16_\staccato( <e'_3 b'^3>_\staccato) | % 2
  <a'_4 cis''^0>8 <e' b'>16_\staccato( <a' cis''>_\staccato) <b'_3 d''^1>8 <e' b'>16_\staccato( <b' d''>_\staccato) | % 3
  <cis'' e''>8 <b' d''>16\staccato( <a'_0 cis''^4>\staccato) <e' b'>8 <cis''_4 e''^2>16_\staccato( <b' d''>_\staccato) | % 4
  <a'_4 cis''^0>8 <a' cis''>16_\staccato( <e' b'>_\staccato) <cis'_1 a'^2>8 <cis'' e''^2>16_\staccato( <b' d''>_\staccato) | % 5
  <a'_4 cis''^0>8 <a' cis''>16_\staccato( <e'_3 b'^3>_\staccato) <cis'_1 a'^2>8 <cis' a'>16_\staccato( <e'_3 b'^3>_\staccato) | % 6
  <a' cis''>8 <b' d''>16\staccato( <a' cis''>\staccato) <e' b'>8 <a' cis''>16_\staccato( <e' b'>_\staccato) | % 7
  <cis' a'>4 r8 \clef alto \onString "G C" <cis a>16\downbow\startTextSpan <a_4 cis'_2>\upbow | % 8
  <e b>8 <a_3 cis'^1>16_\tenuto( <b d'>_\tenuto) <cis'_3 e'^1>8 <d' fis'>16\tenuto( <cis' e'>\tenuto) | % 9
  <b_4 d'^2>8 <a cis'>16_\tenuto( <b d'>_\tenuto) <e_2 b^2>8 <cis a>16_\tenuto( <a_4 cis'^2>_\tenuto) | % 10
  <e_1 b^1>8 <a_3 cis'^1>16_\tenuto( <b d'>_\tenuto) <cis'_3 e'^1>8 <d' fis'>16\tenuto( <cis' e'>\tenuto) | % 11
  <b_2 d'^0>8 <a cis'>16_\tenuto( <b_4 d'^2>_\tenuto) <e_2 b^2>8\stopTextSpan <cis''_4 e''^2>16\staccato\p( <b' d''>\staccato) | % 12
  <a'_0 cis''^4>8 <a' cis''>16\staccato( <e'_3 b'^3>\staccato) <cis'_1 a'^2>8 <cis'_4 e'^2>16\tenuto( <b_4 d'^2>\tenuto) | % 13
  <a_3 cis'^1>8 <a cis'>16_\tenuto( <e_2 b^2>_\tenuto) <cis a>8 <cis'_1 a'^2>16_\staccato( <e'_3 b'^3>_\staccato) | % 14
  <a'_0 cis''^4>8 <b'_3 d''^1>16\staccato( <a'_0 cis''^4>\staccato) <e'_3 b'^3>8 <a'_0 cis''^4>16\staccato( <e'_3 b'^3>\staccato) | % 15
  <cis' a'>4 r8 e''^4\upbow\f \bar "||" % 16
  \key a \minor <a^1 e'^1 e''^4>8\tenuto d''16^4\staccato( c''^3\staccato) <gis!^1 e'^2 d''^4>8\tenuto c''16^3\staccato( b'\staccato) | % 17
  <a e' c''>8 b'16\staccato( a'^0\staccato) <f^1 c'^1 c''^4>8 b'16\staccato( a'\staccato) | % 18
  <e^1 c'^2 c''^4>8 b'16^4\staccato( a'^3\staccato) <dis!^1 c'^2 a'^3>8 gis'!16^2\staccato( a'^3\staccato) | % 19
  <e^1 c'^2 c''^4>4 <e^1 b^1 b'^4>8\noBeam g'!\noBeam^2 | % 20
  <c g e' c''^2>8\tenuto b'16\staccato( c''\staccato) <g g' d''>8 c''16\staccato( d''^1\staccato) | % 21
  <c^0 c'^1 g'^1 e''^2>8\tenuto d''16\staccato( e''\staccato) <f^1 c'^1 a'^2 f''^3>8\tenuto g''16^4\staccato( a''^0\staccato) | % 22
  <g^0 e'^1 c''^2>8 d''16\staccato( e''\staccato) <g f' d''>8 g''16^4\staccato( b'^1\staccato) | % 23
  <c g e' c''>4 r8 e''^4\upbow | % 24
  <gis!^1 e'^2 d''^4>8\tenuto c''16^2\staccato( b'^1\staccato) <a^1 e'^1 c''^2>8\tenuto b'16^1\staccato( a'^0\staccato) | % 25
  <e^2 b^2 gis'!^3>8_\tenuto e'16_\staccato( f'_\staccato) e'8 e'' | % 26
  <gis!^1 e'^2 d''^4>8\tenuto c''16^2\staccato( b'^1\staccato) <a^1 e'^1 c''^2>8\tenuto b'16^1\staccato( a'^0\staccato) | % 27
  <gis!^1 e'^2 e''^4>8\tenuto dis''!16_1\staccato( f''\staccato) e''8 e'' | % 28
  <cis'!^1 a'^2 a''^4>8\tenuto g''16_4\staccato( e''^2\staccato) <d'^2 a'^3 f''^3>8\tenuto e''16^3\staccato( d''\staccato) | % 29
  <b^1 g'^2 g''^4>8\tenuto f''16_4\staccato( d''^2\staccato) <c'^2 g'^2 e''^3>8\tenuto d''16^3\staccato( c''\staccato) | % 30
  <a^1 f'^2 f''^4>8\tenuto e''16^4\staccato( c''\staccato) <b^3 f'^2 d''^4>8\tenuto c''16^2\staccato( b'^2\staccato) | % 31
  <gis!^1 e'^2 e''^4>8\tenuto d''16^4\staccato( b'^2\staccato) <a^2 e'^2 c''^3>8\tenuto b'16^2\staccato( a'^0\staccato) | % 32
  <f^1 c'^1 c''^4>8\tenuto b'16^3\staccato( a'^3\staccato) <dis!^1 c'^2 c''^4>8\tenuto b'16^4\staccato( a'^3\staccato) | % 33
  <e^1 b^1 gis'!^2>8\tenuto a'16^2\staccato( b'\staccato) <f^1 c'^1 a'^2>8\tenuto b'16\staccato( c''\staccato) | % 34
  <d bes! f'>8\tenuto d''16\staccato( bes'!\staccato) <e^1 e'^4 a'^3>8\tenuto b'!16^4\staccato( gis'!^2\staccato) | % 35
  <a^1 a'^4>4 r8 <cis''!_4 e''^2>16\staccato\p_\markup \italic "dolce"( <b' d''>\staccato) \bar "||" % 36
  \key a \major <a' cis''>8 <a' cis''>16\staccato <e' b'>\staccato <cis' a'>8 <cis'' e''>16\staccato( <b' d''>\staccato) | % 37
  <a' cis''>8 <a' cis''>16\staccato( <e' b'>\staccato) <cis' a'>8 <cis' a'>16\staccato( <e' b'>\staccato) | % 38
  <a' cis''>8 <e' b'>16\staccato( <a' cis''>\staccato) <b' d''>8 <e' b'>16\staccato( <b' d''>\staccato) | % 39
  <cis'' e''>8 <b' d''>16\staccato( <a' cis''>\staccato) <e' b'>8 <cis'' e''>16\staccato( <b' d''>\staccato) | % 40
  <a' cis''>8 <a' cis''>16\staccato( <e' b'>\staccato) <cis' a'>8 <cis'' e''>16\staccato( <b' d''>\staccato) | % 41
  <a' cis''>8 <a' cis''>16\staccato( <e' b'>\staccato) <cis' a'>8 <cis' a'>16\staccato( <e' b'>\staccato) | % 42
  <a' cis''>8 <b' d''>16\staccato( <a' cis''>\staccato) <e' b'>8 <a' cis''>16\staccato( <e' b'>\staccato) | % 43
  <cis' a'>4 r8 \onString "G C" <cis a>16\f\startTextSpan <a_4 cis'_2> | % 44
  <e_1 b^1>8 <a_3 cis'_1>16 <b d'> <cis'^3 e'^1>8 <d' fis'>16 <cis' e'> | % 45
  <b^4 d'^2>8 <a cis'>16 <b d'> <e_2 b^2>8 <cis a>16 <a_4 cis'_2> | % 46
  <e_1 b^1>8 <a_3 cis'^1>16 <b d'> <cis'_3 e'^1>8 <d' fis'>16 <cis' e'> | % 47
  <b_4 d'^2>8 <a cis'>16 <b d'> <e_2 b^2>8\stopTextSpan <cis''_4 e''^2>16\p <b'_3 d''^1> | % 48
  <a'_0 cis''^4>8 <a' cis''>16 <e'_3 b'^3> <cis' a'>8 <cis'_3 e'^1>16 <b_2 d'^0> | % 49
  <a_3 cis'^1>8[ <a cis'>16 <e_2 b^2>] <cis a>8 <cis'_1 a'^2>16[\p <e'_3 b'^3>] | % 50
  <a'_0 cis''^4>8 <b'_3 d''^1>16 <a'_0 cis''^4> <e' b'>8 <a' cis''>16 <e' b'> | % 51
  <cis'_1 a'^2>4 r8 <a a'>\upbow\f \bar "||" % 52
  \key d \minor <d' d''>4.\accent <a a'>8\accent | % 53
  <f f'>8\downbow_\accent <d d'>\downbow_\accent r32 d'\downbow( e' f' g' a' b'! cis''! | % 54
  d''16)[ \clef treble e''32^1( f'' g'' a''^1 b''! cis'''!^1] d'''8) f'''16^4\staccato e'''\staccato | % 55
  d'''4\trill( cis'''!8\noBeam) \clef alto <g_0 g'^2>\noBeam | % 56
  <bes bes'>4.\accent <g_0 g'^2>8\accent | % 57
  <e_1 e'^4>8\downbow_\accent <cis! cis'!>\downbow_\accent r32 e'^2( f' g'^4 a'^1 b'! cis''! d''^4 | % 58
  e''16^1)[ \clef treble f''32( g'' a'' b''! cis'''! d'''] e'''8) g'''16^4\staccato( f'''\staccato) | % 59
  e'''4\trill( d'''8\noBeam) a''\noBeam^0^2\staccato_"D" | % 60
  d'''8^1\staccato_"A" \clef alto a32_4\downbow\staccato([ g\staccato fis!\staccato e_4\staccato)] d8\upbow\staccato \clef treble d'''32^4\downbow\staccato([ c'''\staccato bes''\staccato a''^1\staccato)] | % 61
  bes''8^2\upbow\staccato \clef alto d'32\downbow\staccato([ c'\staccato bes\staccato a\staccato)] g8\noBeam\upbow\staccato \clef treble bes''\noBeam\downbow\staccato | % 62
  g''8\upbow\staccato \clef alto g32_4\downbow\staccato([ f\staccato e\staccato d\staccato)] c8^0\staccato \clef treble c'''32^4\downbow\staccato([ bes''\staccato a''\staccato g''^1\staccato)] | % 63
  a''8^2\upbow\staccato \clef alto c'32_3\downbow\staccato([ bes\staccato a\staccato g\staccato)] f8\noBeam\upbow\staccato \clef treble a''\noBeam^3\downbow\staccato | % 64
  g''8^2\upbow\staccato \clef alto g'32^3\downbow\staccato([ f'\staccato e'\staccato d'\staccato)] cis'!8\noBeam\upbow\staccato \clef treble g''\noBeam^4\downbow\staccato | % 65
  f''8^3\upbow\staccato \clef alto a'32^4\downbow\staccato([ g'\staccato f'\staccato e'\staccato)] d'8\upbow\staccato f'32\downbow\staccato([ e'\staccato d'\staccato c'\staccato)] | % 66
  bes8\upbow\staccato d'32\staccato([ c'\staccato bes\staccato a\staccato)] gis!8\upbow\staccato f''32^4\staccato([ d''^3\staccato bes'\staccato gis'!\staccato)] | % 67
  a'8^4\upbow\staccato a'32\downbow\staccato([ e'\staccato cis'!^3\staccato e'^4\staccato)] a8\noBeam\upbow\staccato <c'! c''!>\noBeam\upbow\staccato | % 68
  <f' f''>4.\downbow\accent <c' c''>8\accent | % 69
  <a a'>8\downbow\accent <f f'>\downbow\accent r32 f'^2\upbow( g' a'^4 bes'^1 c'' d'' e''^4 | % 70
  f''16^1)[ \clef treble g''32( a''^1 bes'' c'''^1 d''' e'''^1] f'''8) a'''16^4\staccato g'''^3\staccato | % 71
  f'''4\trill( e'''8\noBeam) \clef alto <g_0 g'^2>\noBeam\upbow | % 72
  <bes_1 bes'^4>4.\accent <g_0 g'^2>8\accent | % 73
  <e_1 e'^4>8\downbow\accent <c_0 c'^2>\downbow\accent r32 e'^2\upbow( f' g'^4 a'^1 bes' c'' d''^4 | % 74
  e''16^1)[ \clef treble f''32^1( g'' a'' bes''^1 c''' d'''^1] e'''8) bes'''16^4\staccato a'''^4\staccato | % 75
  g'''4\trill( f'''8\noBeam) c''\noBeam^2\staccato( | % 76
  f''8\upbow\staccato) \clef alto c'32_3\downbow\staccato([ bes\staccato a\staccato g\staccato)] f8\upbow\staccato \clef treble f''32^1\downbow\staccato([ a''^3\staccato c'''^4\staccato a''^3\staccato)] | % 77
  bes''8_4\upbow\staccato \clef alto f'32^2\downbow\staccato([ ees'!\staccato d'\staccato c'\staccato)] bes8\noBeam\upbow\staccato \clef treble bes''\noBeam^4\downbow\staccato | % 78
  g''8^2\upbow\staccato \clef alto d'32_4\downbow\staccato([ c'\staccato b!\staccato a\staccato)] g8\upbow\staccato \clef treble g''32^1\downbow\staccato([ b''!^3\staccato d'''^4\staccato b''^3\staccato)] | % 79
  c'''8^4\upbow\staccato \clef alto g'32^3\downbow\staccato([ f'\staccato e'\staccato d'\staccato)] c'8\noBeam\upbow\staccato \clef treble c'''\noBeam^4\downbow\staccato | % 80
  a''8^2\upbow\staccato \clef alto e'32\downbow\staccato([ d'\staccato cis'!\staccato b!\staccato)] a8\upbow\staccato \clef treble a''32^1\downbow\staccato([ cis'''!^3\staccato e'''^4\staccato cis'''^3\staccato)] | % 81
  d'''8^4\upbow\staccato \clef alto a'32^4\downbow\staccato([ g'\staccato f'\staccato e'\staccato)] d'8\upbow\staccato a'32\downbow\staccato([ f'\staccato d'\staccato c'\staccato)] | % 82
  bes8\upbow\staccato \clef treble bes''32^1\downbow\staccato([ d'''^3\staccato f'''^4\staccato d'''^3\staccato)] bes''8^1\upbow\staccato \clef alto bes'32^4\downbow\staccato([ f'^2\staccato d'^0\staccato bes\staccato)] | % 83
  a8\upbow\staccato \clef treble a''32^1\downbow\staccato([ d'''^3\staccato f'''^4\staccato d'''^3\staccato)] a''8\upbow\staccato \clef alto a'32^4\downbow\staccato([ f'^2\staccato d'^0\staccato a\staccato)] | % 84
  gis!8\upbow\staccato \clef treble gis''!32^1\downbow\staccato([ d'''^3\staccato f'''^4\staccato d'''^3\staccato)] gis''8^1\upbow\staccato \clef alto gis'!32^4\downbow\staccato([ fis'!^2\staccato d'^0\staccato b!\staccato)] | % 85
  a8\upbow\staccato \clef treble a''32^1\downbow\staccato([ c'''^3\staccato e'''^4\staccato c'''^3\staccato)] a''8^1\upbow\staccato \clef alto e'32_1\downbow\staccato([ c'\staccato a\staccato g\staccato)] | % 86
  f8\upbow\staccato a'32^0\downbow\staccato([ c''^1\staccato f''^4\staccato c''\staccato)] a'8\upbow\staccato f'32_2\downbow\staccato([ c'\staccato a\staccato f\staccato)] | % 87
  e8\upbow\staccato a'32\downbow\staccato([ c''^0\staccato e''^4\staccato c''\staccato)] a'8\upbow\staccato e'32\downbow\staccato([ c'\staccato a\staccato e\staccato)] | % 88
  dis!8\upbow\staccato a'32^0\downbow\staccato([ c''^2\staccato dis''!^4\staccato c''\staccato)] a'8\upbow\staccato dis'!32_4\downbow\staccato([ c'_3\staccato a_1\staccato fis!\staccato)] | % 89
  e8\upbow\staccato \clef treble gis''!32^1\downbow\staccato([ e'''^4\staccato b''!^3\staccato gis''\staccato)] e''8^3\upbow\staccato \clef alto d''32^3\downbow\staccato([ e''\staccato d''\staccato b'!\staccato)] | % 90
  a'8\upbow\staccato a'32^0\downbow\staccato([ c''\staccato a'\staccato g'\staccato)] f'8\upbow\staccato f'32\staccato([ a'\staccato f'\staccato dis'!\staccato)] | % 91
  e'8\upbow\staccato gis'!32\downbow\staccato([ e''\staccato b'!\staccato gis'\staccato)] e'8\upbow\staccato d'32^0\downbow\staccato([ e'\staccato d'\staccato b!\staccato)] | % 92
  a8\upbow\staccato a32\downbow\staccato([ c'\staccato a\staccato g\staccato)] f8\upbow\staccato f32_3\downbow\staccato([ a_4\staccato f_3\staccato dis!\staccato)] | % 93
  e8\upbow\staccato \tuplet 6/4 { e32[\downbow\staccato gis!\upbow\staccato( b!\staccato e'\staccato gis'!\staccato b'!]\staccato) } e''8\staccato_\markup \italic "poco rit" <cis''! e''>16[\p_\markup \italic "dolce" <b'! d''>] \bar "||" % 94
  \key a \major <a'_0 cis''^4>8 <a' cis''>16\staccato( <e'_3 b'^3>\staccato) <cis'_1 a'^2>8 <cis'' e''>16\staccato( <b'_3 d''^3>\staccato) | % 95
  <a'_0 cis''^4>8 <a' cis''>16\staccato( <e'_3 b'^3>\staccato) <cis'_1 a'^2>8 <cis' a'>16\staccato( <e'_3 b'^3>\staccato) | % 96
  <a'_0 cis''^4>8 <e' b'>16\staccato( <a' cis''>\staccato) <b'_3 d''^1>8 <e'_3 b'^3>16\staccato( <b'_3 d''^1>\staccato) | % 97
  <cis'' e''>8 <b' d''>16\staccato( <a'_0 cis''^4>\staccato) <e' b'>8 <cis''_4 e''^2>16\staccato( <b' d''>\staccato) | % 98
  <a'_0 cis''^4>8 <a' cis''>16\staccato( <e' b'>\staccato) <cis' a'>8 <cis'' e''>16\staccato( <b' d''>\staccato) | % 99
  <a' cis''>8 <a' cis''>16\staccato( <e' b'>) <cis' a'>8 <cis' a'>16\staccato( <e' b'>\staccato) | % 100
  <a' cis''>8 <b' d''>16\staccato( <a' cis''>\staccato) <e' b'>8 <a' cis''>16\staccato( <e' b'>\staccato) | % 101
  <cis' a'>4 r8 \onString "G C" <cis a>16\downbow\f\startTextSpan <a_4 cis'^2>\upbow | % 102
  <e_1 b^1>8 <a_3 cis'^1>16_\staccato( <b d'>_\staccato) <cis' e'>8 <d' fis'>16\staccato( <cis' e'>\staccato) | % 103
  <b_4 d'^2>8 <a cis'>16_\tenuto( <b d'>_\tenuto) <e_2 b^2>8 <cis a>16_\tenuto( <a_4 cis'^2>_\tenuto) | % 104
  <e_1 b^1>8 <a_3 cis'^1>16_\tenuto( <b d'>_\tenuto) <cis'_3 e'^1>8 <d' fis'>16\tenuto( <cis' e'>\tenuto) | % 105
  <b_4 d'^2>8[ <a cis'>16_\tenuto( <b d'>]_\tenuto) <e_2 b^2>8\stopTextSpan <cis''_4 e''^2>16[\p\staccato( <b' d''>]\staccato) | % 106
  <a'_0 cis''^4>8 <a' cis''>16\staccato( <e'_3 b'^3>\staccato) <cis'_1 a'^2>8 <cis'_4 e'^2>16\tenuto( <b_4 d'^2>\tenuto) | % 107
  <a cis'>8[ <a cis'>16_\tenuto( <e_2 b^2>]_\tenuto) <cis a>8 <cis'_1 a'^2>16[\staccato( <e'_3 b'^3>]\staccato) | % 108
  <a'_0 cis''^4>8 <b'_3 d''^1>16\staccato( <a' cis''>\staccato) <e'_3 b'^3>8 <a'_0 cis''^4>16\staccato( <e'_3 b'^3>\staccato) | % 109
  <cis'_1 a'^2>4 <e'_3 b'^3>8 <a'_0 cis''^4>16\tenuto\staccato( <e' b'>\tenuto\staccato) | % 110
  <cis'_1 a'^2>8. <cis' a'>16 <cis' a'>4\fermata \bar "|." % 111
}
