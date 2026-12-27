\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。PDF 第 40–42 页。

"viola-11" = \absolute {
  \clef alto \key f \major \numericTimeSignature \time 3/4
  \tempo "Andante"
  \voiceOne
  c''4 e''8^4( d''^4 c'' bes'^1) | % 1
  bes'4( a') g'^3 | % 2
  f'4 f'8^2( g'16^4 f'^2 e'8^2 f'^2) | % 3
  a'4( g') e' | % 4
  <c a f' f''>8( e''16 d'' c''4) \grace { a32( bes c' } e'4) | % 5
  \tuplet 5/4 { <c a f' f''>16( e''_4 ees''!_3 d''_3 des''!_2 } c''4_2) \grace { a32( bes c' } e'4) | % 6
  <des aes f' f''>8( ees''!16_3 des''!) des''8( c'') c''_2( b'!) | % 7
  c''2 \oneVoice r4 | % 8
  \voiceOne c''4 ees''8( des'' c'' bes') | % 9
  aes'4 c''8^4( bes'^4 aes'^3 g') | % 10
  <des aes f'>8([_\=1( <d! bes aes'>\=1)] <ees bes g'>_1)[_\=1( <e! c' bes'>_1\=1)]( <f_2 des' aes'^3>_\tenuto[ <fes_2 d'!_4 aes'^3>_\tenuto)] | % 11
  aes'4( g') \grace { d'32_0( ees'_2 f'_3 } \afterGrace ees'4^2\trill)( { d'16_0 ees'_2) } | % 12
  <c aes aes'>8^4( g'16^3 f' ees'4) \grace { d'32( ees' f' } \afterGrace ees'4\trill)( { d'16 ees') } | % 13
  \tuplet 5/4 { <c aes aes'>16( g'_3 ges'!_3 f'_2 fes'!_2 } ees'4_1) \grace { d'32_0( e'!_2 f'_3 } \afterGrace e'!4\trill)( { d'16_0 e'_2) } | % 14
  \oneVoice <c aes f'^2>8( g'16 aes'!) <des bes aes'>8( g'16 f') <des b!^3 f'^2>8( e'!16^1 f') | % 15
  <c c' e'>8( des''16 c'') <g bes e'>8( des''16^2 c'') <aes^4 c'^2 f'^1>8( c''16 f'') | % 16
  <bes^4 des'^2 ges'^1>8( des''16^4 bes'^3) <aes^4 c'^2 f'^1>8( c''16^4 aes'!^3) <g^4 bes^2 e'^1>8( bes'16^4 g'!^3) | % 17
  r16 c'16\tenuto\upbow([ d'\tenuto ees'\tenuto e'!\tenuto f'\tenuto fis'\tenuto g'\tenuto gis'\tenuto a'\tenuto bes'\tenuto b'!\tenuto)] | % 18
  \voiceOne c''4 e''8( d'' c'' bes') | % 19
  bes'4( a') g' | % 20
  f'4 f'8( g'16^4 f'^2 e'8^1 f'^2) | % 21
  a'4( g') c''^2 | % 22
  c''8^2( f''16^4 e''^4) d''8^2( e''16 f'') d''8( g''16^4 f''^3) | % 23
  e''8( f''16 g'') e''8( a''16^4 g''^3) f''8( g''16 a'') | % 24
  bes''8^4([ g''^3)] g''^4([ f'')] f''([ e'')] | % 25
  \oneVoice <f_3 a f'^2>8 <g_3 bes f'^1>16_\tenuto( <a c' f'>_\tenuto) <bes^4 d'^3 f'^1>8\accent[ <aes d' f'>\accent] <g^4 b!^2 f'^1>\accent[ <g^4 c'^3 ees'^1>\accent] | % 26
  <f^4 a^2 ees'^1>8_\accent <f^3 bes!^2 d'^0>_\accent <des bes g'>4_\accent <c a f'>8_\accent( <c g e'!>_\accent) | % 27
  <f a f'>2 r4\fermata \bar "||" % 28
  \time 2/4 \tempo "Presto" f''16.^4\staccato( c''32^2\staccato) a'16.^0\staccato( f'32\staccato) \tuplet 6/4 { c''16 b'! d'' c'' bes'! g' } | % 29
  f'16.\staccato( c'32\staccato) a16.\staccato( f32\staccato) \tuplet 6/4 { c16 e f a c'_1 e' } | % 30
  f'16.^3\staccato^\markup \italic "restez"( c'32\staccato) a''16.^4\staccato( f'32^3\staccato) g'16.\staccato( c'32\staccato) \clef treble bes''16.^4\staccato( g'32^1\staccato) | % 31
  \tuplet 6/4 { a'16 c''^2_"D" f'' a'' c''' a'' } g''16.\staccato( \clef alto g32_3\staccato) e16.\staccato( c32\staccato) | % 32
  e''16.^3\staccato( c''32\staccato) bes'16.\staccato( g'32\staccato) \tuplet 6/4 { c''16 e'' f'' c'' bes' a' } | % 33
  g'16.\staccato( e'32\staccato) c'16.\staccato( g32^3\staccato) \tuplet 6/4 { c16 e g_0 c'_1 e' f'_2 } | % 34
  g'16.^1\staccato( c'32^1\staccato) \clef treble bes''16.^4\staccato( g'32\staccato) a'16.\staccato( c'32\staccato) c'''16.^4\staccato( a'32^2\staccato) | % 35
  \tuplet 6/4 { bes'16^3 c'' e''^4 g''^1 c''' bes'' } a''16.^4\staccato( \clef alto c'32\staccato) a16.^3\staccato( f32\staccato) | % 36
  a''16.^4\staccato( f'32^2\staccato) e'16.^1\staccato( g''32^4\staccato) f''16.\staccato( d'32^2\staccato) cis'16.^1\staccato( e''32^4\staccato) | % 37
  d''16.\staccato( bes32\staccato) a16.\staccato( c''!32^4\staccato) bes'16.\staccato( g32\staccato) fis16.^2\staccato( a'32\staccato) | % 38
  \tuplet 6/4 { g16^0 bes d' g'^1 bes'^3_2 d''^4^0 } gis16.^1\staccato( f''32^4_3\staccato) d''16.^3\staccato( gis'32^4\staccato) | % 39
  \tuplet 6/4 { a16 cis' e' a'^1 cis'' e'' } \tuplet 6/4 { a''^4 f''^3 d'' a'^2 f'^4 d'^2 } | % 40
  \clef treble \tuplet 6/4 { a'16^2 cis''^1 e'' a'' cis'''^1 e''' } \tuplet 6/4 { a'''^4 f'''^3 d'''^1 a''^1 f''^3 d''^1 } | % 41
  \tuplet 6/4 { a''16^1( cis'''^1) e'''^3 a'''^4 e'''^3 cis'''^1 } \tuplet 6/4 { a''^4 e''^2 \clef alto cis''^1 a'^0 e'^1\staccato( cis'\staccato) } | % 42
  \voiceOne a4^1 \oneVoice r\fermata | % 43
  \clef treble \tuplet 6/4 { f''16^1 a''^1 c'''^3 f'''^4 c'''^3 a'' } f''16._3\staccato( \clef alto c'32_1\staccato) a16._3\staccato( f32_1\staccato) | % 44
  \tuplet 6/4 { bes16^3 d'^1 f'^3 bes' d''^1_"D" f'' } \clef treble bes''16.\staccato( d'''32^1\staccato) f'''16.^3( b'''!32^4\staccato) | % 45
  \tuplet 6/4 { d''16^3_"D" fis''^1 a'' d'''^4 a'' fis'' } d''16.\staccato( \clef alto a32_1\staccato) fis16._3\staccato( d32_1\staccato) | % 46
  \tuplet 6/4 { g16^3 bes d' g' bes'^1_"D" d'' } \clef treble g''16.\staccato( bes''32^1\staccato) d'''16.^3\staccato( g'''32^4\staccato) | % 47
  \clef alto ees16.\staccato( g32\staccato) bes16.\staccato( ees'32\staccato) \tuplet 6/4 { g16 g' ees' bes'^4 g'^3 ees' } | % 48
  d'16.\staccato( aes'32\staccato) f'16.\staccato( d'32\staccato) \tuplet 6/4 { b!16 d' b aes f d } | % 49
  c16.\staccato( ees32\staccato) g16.\staccato( c'32\staccato) \tuplet 6/4 { g16 ees' c' g' ees' c' } | % 50
  bes16.\staccato( des''32\staccato) bes'16.\staccato( g'32\staccato) \tuplet 6/4 { ees'16 bes' g' ees' des' bes } | % 51
  \tuplet 6/4 { aes16 c'' a' ees' c' aes } \tuplet 6/4 { g bes' g' e'! bes g } | % 52
  \tuplet 6/4 { f16 aes' f' c' aes f } \tuplet 6/4 { ees ges' ees' c' ges ees } | % 53
  des16.\staccato( aes'32\staccato) f'16.\staccato( des''32\staccato) \tuplet 6/4 { c''16 c' aes ges c ees } | % 54
  des16.\staccato( aes'32\staccato) f'16.\staccato( des''32\staccato) \tuplet 6/4 { c''16 c' a! f c ees } | % 55
  des16.\staccato( bes'32^4\staccato) f'16.^2\staccato( des''32\staccato) \tuplet 6/4 { ces''16 ces' aes f des f } | % 56
  ges16.\staccato( des''32^4\staccato) bes'16.\staccato( ges''32\staccato) f16.^1\staccato( d''!32^4\staccato) bes'16.^2\staccato( f''32\staccato) | % 57
  ees16.^1\staccato( b'!32\staccato) ges'16.\staccato( ees''32^4\staccato_"A") \tuplet 6/4 { d''16^3 ces'^2 aes^1 f d f } | % 58
  ees16.\staccato( ges'32\staccato) e'16.\staccato( ees''32\staccato) bes16.\staccato( ges'32\staccato) fes'16.\staccato( des'32\staccato) | % 59
  ces'16.\staccato( ees''32\staccato) ces''16.\staccato( aes'32\staccato) g16.^0\staccato( des''32\staccato) bes'16.\staccato( g'32^4\staccato) | % 60
  gis16.\staccato( b'!32^2\staccato) gis'16.^4\staccato( e'!32^1\staccato) dis16.^1_\staccato( a'!32^4\staccato) fis'16.\staccato( dis'32_4\staccato) | % 61
  \tuplet 6/4 { e16 gis^4 b! e' gis'^1 b'! } \clef treble e''16.\staccato( gis''32^1\staccato) b''!16.^2\staccato( e'''32^4\staccato) | % 62
  \clef alto \tuplet 6/4 { d!16_2 f_4 aes ces' d'_0 f'! } aes'16.\staccato( ces''32^1\staccato) d''16.^3\staccato( f''32^4\staccato) | % 63
  \tuplet 6/4 { ees16 ges bes ees' ges'^1 bes' } \clef treble e''16.\staccato( ges''32^1\staccato) bes''16.^3\staccato( ees'''32^4\staccato) | % 64
  \clef alto \tuplet 6/4 { c16 ees ges a! c' ees' } ges'16.\staccato( a'!32^0\staccato) c''16.\staccato( ees''32\staccato) | % 65
  \tuplet 6/4 { des16\p f aes des' des c' } \tuplet 6/4 { bes ges_3 bes ees' ees des' } | % 66
  \tuplet 6/4 { c'!16 aes_3 ces' f' f ees' } \tuplet 6/4 { des' bes^3 des' ges' ges f' } | % 67
  ees'16.\staccato( ges32_4\staccato) ees16.\staccato( c32\staccato) \tuplet 6/4 { ees''16 aes c' aes' aes ges' } | % 68
  f'!16.\staccato( aes'32\staccato) fes'16.\staccato( des'32\staccato) \clef treble \tuplet 6/4 { aes''16 des''^1_"D" f''^\markup \italic "restez - - - -" des''' des'' ces''' } | % 69
  \tuplet 6/4 { bes''!16 ges'^1 bes' ges'' ges' f'' } \tuplet 6/4 { ees'' ces''^1_"D" ees'' ces''' ces'' bes'' } | % 70
  \tuplet 6/4 { aes''16 \clef alto f'^1 aes'^3 f''^4 f' ees'' } \tuplet 6/4 { d''! bes'^1 d''^3 bes''^4 bes'^1 aes''^3 } | % 71
  ges''16.\staccato( ges'32\staccato) ees'16.\staccato( des'32^2\staccato) \tuplet 6/4 { ces'16 \clef treble ees''^3 ges''^1 ces'''^3 ees'''^4 \clef alto ces'^2 } | % 72
  a!16.^1\staccato( ges'32^3\staccato) ees'16.^1\staccato( a32^2\staccato) \tuplet 6/4 { aes!16^1 ges''^4_"A" ees'' c'' ges' ees' } | % 73
  des'16.\staccato( fes''32\staccato) des''16.\staccato( aes''32^3\staccato) b!16.^2\staccato_"C"( e''!32^4\staccato) b'!16.^1\staccato( gis''32^2\staccato) | % 74
  a16.^1\staccato_"C"( e''32^4\staccato) cis''16.^2\staccato( a''32^3\staccato) \tuplet 6/4 { gis16^1_"C" \clef treble b''!^4 gis''^3 d''^1 b'!^3 gis'^1 } | % 75
  \clef alto fis16.^1\staccato( cis''32\staccato) a'16.\staccato( fis''32\staccato) \tuplet 6/4 { e16^1 g''^4 e''^3 cis''^1 g' e' } | % 76
  d16.\staccato( a'32\staccato) fis'16.\staccato( d''32\staccato) d16.\staccato( a'32\staccato) f'!16.\staccato( d''32\staccato) | % 77
  \tuplet 6/4 { c16 ees'' c'' a' f' ees' } d'16.^0\staccato( f''32^4\staccato) bes16.\staccato( d''32^0^4\staccato) | % 78
  \tuplet 6/4 { fis16^1 c''^4 a'^2 fis'^1 d'^0 c' } bes16.\staccato( d''32^0^4\staccato) g16.\staccato( bes'32\staccato) | % 79
  f16.\staccato( aes'32_4\staccato) d16.\staccato( f'32\staccato) ees16.^1\staccato( g'32\staccato) e!16.^1\staccato( bes'32\staccato) | % 80
  f16.^1\staccato( a'32\staccato) fis16.^1\staccato( c''32\staccato) g16.^2\staccato( bes'32\staccato) a16.^2\staccato( ees''32^4\staccato) | % 81
  bes16.^2\staccato( d''32\staccato) a16.\staccato( d''32\staccato) gis16.^1\staccato( d''32\staccato) a16.^2\staccato( c''32^3\staccato) | % 82
  fis16.^1\staccato( c''32\staccato) g!16.\staccato( bes'32\staccato) e16.^1\staccato( bes'32^4\staccato) f!16.\staccato( aes'32^4\staccato) | % 83
  e16.\staccato( g'32_4\staccato) ees16._2\staccato( ges'32\staccato) d16.^1\staccato( f'32\staccato) des16.^1\staccato( b'!32\staccato) | % 84
  \tuplet 6/4 { c16\staccato c''^4 g' e' c' g^2 } e16.^1\staccato( c''32^4\staccato) c16.\staccato( e''32^4\staccato_"D") | % 85
  \tuplet 6/4 { f16^1 aes c' f' aes' c'' } f''16.\staccato( aes''32\staccato) b!16.^1\staccato_"A"( b'!32^3\staccato_"D") | % 86
  \tuplet 6/4 { c'16^1 \clef treble c'''^4 g'' e'' c'' g' } e'16.^1\staccato_"G"( c'''32^4\staccato) c'16.^2\staccato_"C"( e'''32^4\staccato) | % 87
  \clef alto \tuplet 6/4 { f'16^1_"G" aes' c'' \clef treble f''^1_"D" a''! c''' } f'''16._3\staccato( aes'''32_4\staccato) b'!16.^2\staccato_"G"( b''!32^4\staccato) | % 88
  \tuplet 6/4 { c''16^1 g'''^4 e'''^3 c'''^1 g''^2 e''^4 } \tuplet 6/4 { g'^3_"C" e'''^4 c'''^2 g'' e'' c'' } | % 89
  \tuplet 6/4 { e'16^2_"C" c'''^4 g''^1 e'' c'' \clef alto g'^2 } \tuplet 6/4 { c'^1 g''^4 e''^2 c'' g' e' } | % 90
  \tuplet 6/4 { g16_0 e des' c' d! b! } \tuplet 6/4 { g e des'! c' d! b } | % 91
  \tuplet 6/4 { c16\tenuto b!\tenuto( c'\tenuto d'\tenuto e'\tenuto f'\tenuto } \tuplet 6/4 { fis'\tenuto\=1( g'\tenuto aes'\tenuto a'!\tenuto bes'!\tenuto b'!\tenuto\=1)) } \bar "||" % 92
  \time 3/4 \tempo "Tempo I" \voiceOne c''4 e''8( d'' c'' bes') | % 93
  bes'4( a') g'^3 | % 94
  f'4 f'8^2( g'16^4 f'^2 e'8^2 f'^2) | % 95
  a'4( g') c''^3 | % 96
  c''8^2( f''16^4 e''^4) d''8( e''16 f'') d''8( g''16^4 f''^3) | % 97
  e''8( f''16 g'') e''8( a''16^4 g''^3) f''8( g''16 a'') | % 98
  bes''8^4([ g''^3)] g''^4([ f'')] f''([ e'')] | % 99
  \oneVoice <f a f'^2>8\downbow <g bes^1 f'^1>16_\tenuto( <a c' f'>_\tenuto) <bes^4 d'^3 f'^1>8\accent[ <aes_4 d' f'>\accent] <g^4 b!^2 f'^1>\accent[ <g^4 c'^3 ees'^1>\accent] | % 100
  <f^4 a^2 ees'^1>8_\accent <f^3 bes!^2 d'^0>_\accent <des bes g'>4_\accent <c a f'>8_( <c g e'!>) | % 101
  <f a f' a'>8 r <des bes g'>4_\accent\downbow <c a f'>8_( <c g e'>) | % 102
  <f_1 c' a' f''>8 r <des bes g'>4_\accent\downbow <c a f'>8_( <c g e'>) | % 103
  <f_1 c' a' a''>8 f''16^3( c''^4) <f c' a' f''>8 c''16^4( a'^2) <f_1 c' c''^4>8 a'16^2( f'^4) | % 104
  f2 r4\fermata \bar "|." % 105
}

"viola-11-lower" = \absolute {
  \key f \major \numericTimeSignature \time 3/4
  \voiceTwo
  <a f'>4 <g e'_2>2 | % 1
  <f_1 c'>2 <e_2 cis'_4>4 | % 2
  <d a>4 <des_1 b!_3>2 | % 3
  <c c'>2 \slashedGrace { a16( } \afterGrace <c bes>4_\trill)( { a16 bes) } | % 4
  s2 \afterGrace <c bes>4_\trill( { a16 bes) } | % 5
  s2 \afterGrace <c bes>4_\trill( { a16 bes) } | % 6
  s2. | % 7
  <c g e'>2 s4 | % 8
  <aes ees'>4 <g ees'>2 | % 9
  <f_2 c'>4 <ees c'>2 | % 10
  s2. | % 11
  <ees!_1 ees'!>2 <des g>4 | % 12
  s2 <des g>4 | % 13
  s2 <des g>4 | % 14
  s2. | % 15
  s2. | % 16
  s2. | % 17
  s2. | % 18
  <a! f'>4 <g e'>2 | % 19
  <f_1 c'>2 <e_1 cis'>4 | % 20
  <d a>4 <des b!>2 | % 21
  <c c'>2 <bes_2 e'_1>4 | % 22
  <a f'>4 <bes_1 f'> <b! g'> | % 23
  <c'_1 g'>4 <cis' a'> <d'_1 a'> | % 24
  <des' bes'>4 <c'!_1 a'> <c' g'> | % 25
  s2. | % 26
  s2. | % 27
  s2. | % 28
  \time 2/4 s2 | % 29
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
  a4_4 s | % 43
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
  \time 3/4 <a f'>4\f <g e'>2 | % 93
  <f_1 c'>2 <e_2 cis'_4>4 | % 94
  <d_1 a>4 <des_1 b!_3>2 | % 95
  <c c'>2 <bes_2 e'_1>4 | % 96
  <a_1 f'_2>4 <bes_1 f'> <b! g'> | % 97
  <c'_1 g'>4 <cis' a'> <d'_1 a'> | % 98
  <des'_1 bes'_2>4 <c'!_1 a'_2> <c' g'> | % 99
  s2. | % 100
  s2. | % 101
  s2. | % 102
  s2. | % 103
  s2. | % 104
  s2. \bar "|." % 105
}
