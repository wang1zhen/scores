\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 65–66 页。

"viola-35" = \absolute {
  \clef alto \key aes \major \numericTimeSignature \time 4/4
  \tempo "Allegro maestoso (Marcile)"
  \voiceOne
  \oneVoice <c''_3 ees''_1>2\f <c'' aes''>\f | % 1
  <c'' ees''>2.\f <bes'^4 des''^2>8.\accent( <aes' c''>16) | % 2
  <aes' c''>8.\accent( <ees'_1 bes'^1>16) <ees' bes'>8.\accent( <c' aes'>16) <c' aes'>8.\accent( <bes ees'>16) <bes ees'>8.\accent( <aes^4 c'^2>16) | % 3
  <aes c'>2. <c aes>8.\staccato( <c aes>16)\staccato | % 4
  <c aes>4(\=1(_\espressivo \holdAbove "4" <ees' ees''>8.\=1)\startTextSpan <ees' ees''>16)\staccato <des g>4(\=1(_\espressivo <ees' ees''>8.\=1) <ees' ees''>16)\staccato\stopTextSpan | % 5
  <c aes>4(\=1(_\espressivo <ees' ees''>8.\=1) <ees' ees''>16)\staccato <des g>4(\=1(_\espressivo <ees' ees''>8.\=1) <ees' ees''>16)\staccato | % 6
  <c aes>4(\=1(_\espressivo <c'' ees''^2>8.\=1) <c'' ees''>16)\staccato <bes' des''>8.\staccato( <bes' des''^2>16)\staccato <aes' c''>8.\staccato( <aes' c''^2>16)\staccato | % 7
  <ees' bes'>1 | % 8
  <c''^3 ees''^1>2\f <c'' aes''>\f | % 9
  <c'' ees''>2.\f <bes'^4 des''^2>8.\accent( <aes' c''>16) | % 10
  <aes' c''>8.\accent( <ees' bes'^1>16) <ees' bes'>8.\accent( <c' aes'>16) <c' aes'>8.\accent( <bes ees'>16) <bes ees'>8.\accent( <aes c'^2>16) | % 11
  <aes c'>2. c''8.\staccato^2( c''16)\staccato | % 12
  <c g e' des''>4\accent(\=1( c''8.\=1) c''16)\staccato <c g e' des''>4\accent(\=1( c''8.\=1) c''16)\staccato^1 | % 13
  c''16(\< f''^3 e'' g''^2 f'' aes'' g'' bes'')\> aes''2 | % 14
  <d'^0 ces''^2>4\accent(\=1(\! bes'8.\=1) bes'16) <d' ces''>4\accent(\=1( bes'8.\=1) bes'16) | % 15
  bes'16(\< ees''^2 d'' f'' ees'' g''^2 f'' aes'')\> g''2 | % 16
  <g^0 ees'^1>8[(\=1(\!\mf\< bes' c''8.\=1) \holdAbove "3" des''!16])\staccato\!\startTextSpan <aes ees'>8[(\=1(\< des''\stopTextSpan c''8.\=1) ges'16])\staccato\! | % 17
  <a f'>8[(\=1(\< c'' d''8.\=1) ees''16])\staccato^3\! <bes^1 f'^1>8[(\=1(\< ees'' d''8.\=1) aes'!16])\staccato\! | % 18
  <b g'>8[(\=1(\< d'' ees''8.\=1) f''16])\staccato^3\! <c'^1 g'^1>8[(\=1(\< ees'' f''8.\=1) g''16])\staccato^3\! | % 19
  <d'^1 bes'^2>8[(\=1(\<_\markup \italic "cresc." f'' g''8.\=1) aes''16])\staccato\! aes''2 | % 20
  <ees' bes'>4(\=1(\< g''8.\=1) g''16)\staccato\! \holdAbove "2" <d'^1 bes'>4(\=1(\<\startTextSpan bes''8.\=1) bes''16)\staccato\!\stopTextSpan | % 21
  <c'^2 g'^2>4(\=1(\< ees''8.\!\=1) ees''16)\staccato \holdAbove "2" <bes^1 g'>4(\=1(\<\startTextSpan g''8._4\!\=1) g''16)\staccato\stopTextSpan | % 22
  <aes^1 ees'^1>4(\=1( c''8.\=1) c''16)\staccato <g ees'>4(\=1(\< c''8.\!\=1) c''16)\staccato | % 23
  <f c'>4(\=1(\< aes'8.\=1) aes'16)\staccato <ees ces'>4(\=1( aes'8.\=1) aes'16)\staccato\! | % 24
  <d ces' aes'>4\f(~ aes'16 f' d' bes) \voiceOne d'2 | % 25
  \oneVoice <d ces' aes'>4\f(~ aes'16 f' d' bes) \voiceOne d'2 | % 26
  \oneVoice <aes d' ces''>4(~ ces''16 aes' f' d'!) \voiceOne d'2 | % 27
  \voiceOne <d' ces''>2.\> r4\!\p | % 28
  \oneVoice <g_0 bes'^4>4(~ bes'16 g'^3 ees' bes) g8.^0 <ees g>16( <f aes>8. <g bes>16) | % 29
  <f aes>4( aes'16 f') d' bes \voiceOne d'2 | % 30
  \oneVoice <g_0 bes'^4>4(~ bes'16[ g'^3 ees' bes] g8.[) <ees g>16( <f aes>8. <g bes>16]) | % 31
  <f aes>4( aes'16 f') d' bes \voiceOne d'2 | % 32
  \oneVoice <g_0 bes'^4>4( g'16^3 ees') bes g ees4(\=1(\< <g ees' des''!>8.\!\=1) des''16)\staccato | % 33
  <aes ees' c''>4( ees''16 c'') aes' ees' c'( aes c' ees' aes'_\markup \italic "cresc." c'' ees'' c'') | % 34
  bes'16( g''^4 d'' ees'' a'^0 bes'^1) g' ees' bes4(\=1(\f <f' d''!>8.\=1) <f' d''>16)\staccato | % 35
  <ees' ees''>8 ees''16 bes' g' ees' bes g ees2 | % 36
  <g' bes'>2\f <g' ees''>\f | % 37
  <g' bes'>2.\f <f'^4 aes'^2>8.\accent( <ees' g'>16) | % 38
  <ees' g'>8.\accent( <bes^2 f'^2>16) <bes f'>8.\accent( <g ees'>16) <g ees'>8.\accent( <f bes>16) <f bes>8.\accent( <ees g>16) | % 39
  <ees g>2. <ees g>8.\staccato( <ees g>16)\staccato | % 40
  <ees g>4(\=1(_\espressivo bes'8.^4\=1) bes'16)\staccato <ees g>4(\=1(_\espressivo bes'8.\=1) bes'16)\staccato | % 41
  <des! g>4(\=1( bes'8.\=1) bes'16)\staccato <des g>4(\=1( bes'8.\=1) bes'16)\staccato | % 42
  <c g>2~ <c g>16 g''^2( aes'' bes'') bes''\staccato e''^2( f'' g'') | % 43
  g''16\staccato bes'^1( c'' des'') des''\staccato g'^1( aes' bes') bes'\staccato c'^2( d' e' f' g' aes' bes') | % 44
  <aes' c''>2\f <aes' f''>\f | % 45
  <aes' c''>2.\f <g' bes'^1>8.\accent( <f' aes'^2>16) | % 46
  <f' aes'>8.\accent( <c' g'>16) <c' g'>8.\accent( <aes f'^2>16) <aes f'>8.\accent( <g c'>16) <g c'>8.\accent( <f aes>16) | % 47
  <f aes>2. c''8.\staccato( c''16)\staccato | % 48
  <bes f'>4(\=1(_\espressivo des''8.\=1) des''16)\staccato <aes fes'>4(\=1(_\espressivo d''8.\=1) d''16)\staccato | % 49
  <g ees'>4(\=1(_\espressivo <ees' ees''>8.\=1) <ees' ees''>16)\staccato <g ees'>4(\=1(_\espressivo <ees' des''!>8.\=1) <ees' des''>16)\staccato | % 50
  <aes ees'>4(\=1(_\espressivo <ees' c''>8.\=1) <ees' c''>16)\staccato <g ees'>4(\=1(_\espressivo <ees' c''>8.\=1) <ees' c''>16)\staccato | % 51
  \holdAbove "2" <f_1 des'>4(\=1(\<\startTextSpan <des' des''^4>8.\!\=1) <des' des''>16)\staccato <f des'>4(\=1(\< <des' c''>8.\!\=1) <des' c''>16)\staccato\stopTextSpan | % 52
  g4^0(\=1(\< <des' bes'^3>8.\!\=1) <des' bes'>16)\staccato <des' bes'>4( a'16 bes' c'' bes') | % 53
  f4(\=1(\< <des' bes'>8.\!\=1) <des' bes'>16)\staccato <des' bes'>4( a'16 bes' c'' \holdAbove "3" bes')\startTextSpan | % 54
  e4_1( <des' bes' g''>8.)\stopTextSpan g''16\staccato\upbow g''\staccato bes'^1( c'' des'') des''\staccato g'^1_\fing "(2)"( aes' bes') | % 55
  bes'16\staccato e'^1( f' g') g'\staccato bes^1( c' des') des'\staccato g_2( aes bes) bes\staccato e_2( f g_0) | % 56
  <aes f' c''>4( b'16[ c'') aes' f'] c'8.[(\< <c c'>16 <des des'>8.\> <c c'>16])\! | % 57
  <c c'^1>4( b'16 c'') g' e' c'8( \holdAbove "2" <c bes>\startTextSpan <d bes> <ees_3 bes>)\stopTextSpan | % 58
  <f aes>4( b'16[^3 c'') aes'^2 f']_\fing "(4)" c'8.[(\< <c c'^3>16 <des des'>8.\> <c c'>16])\! | % 59
  <c c'^1>4( b'16 c'') g' e' c'8( \holdAbove "2" <c bes!>\startTextSpan <d bes> <e_3 bes>)\stopTextSpan | % 60
  <f aes>4( aes'16 f') c' aes f4(\=1(\< <a f' ees''>8.\!\=1) ees''16)\staccato | % 61
  <bes f' des''>4( a'16[ bes') f' des'] bes8[( des' c'8.^\trill b16]) | % 62
  c'8(\< des'16 c' b c') aes\tenuto f\tenuto\! c4\f(\=1( <c'_2 g'_3 e''>8.\=1) e''16)\staccato | % 63
  <f' f''>8 f''16 c'' aes' f' c' aes f2 | % 64
  <c''^3 ees''^1>2\f <c'' aes''>\f | % 65
  <c'' ees''>2.\f <bes'^4 des''^2>8.\accent( <aes' c''>16) | % 66
  <aes' c''>8.\accent( <ees' bes'^1>16) <ees' bes'>8.\accent( <c' aes'>16) <c' aes'>8.\accent( <bes ees'>16) <bes ees'>8.\accent( <aes c'^2>16) | % 67
  <aes c'>2. <c aes>8.\staccato( <c aes>16)\staccato | % 68
  <c aes>4(\=1( <ees' ees''>8.\=1) <ees' ees''>16)\staccato <des g>4(\=1( <ees' ees''>8.\=1) <ees' ees''>16)\staccato | % 69
  <c aes>4(\=1( <ees' ees''>8.\=1) <ees' ees''>16)\staccato <des g>4(\=1( <ees' ees''>8.\=1) <ees' ees''>16)\staccato | % 70
  <c aes>4(\=1( <c''_4 ees''_2>8.\=1) <c'' ees''>16)\staccato <bes' des''>8.\staccato( <bes' des''^2>16)\staccato <aes' c''>8.\staccato( <aes' c''^2>16)\staccato | % 71
  <ees' bes'>1 | % 72
  <c''^3 ees''^1>2\f <c'' aes''>\f | % 73
  <c'' ees''>2.\f <bes'^4 des''^2>8.\accent( <aes' c''>16) | % 74
  <aes' c''>8.\accent( <g' bes'^1>16) <ees' bes'>8.\accent( <c' aes'>16) <c' aes'>8.\accent( <bes ees'>16) <bes ees'>8.\accent( <aes_4 c'^2>16) | % 75
  <aes c'>2. <c aes>8.\staccato( <c aes>16)\staccato | % 76
  <c beses>4\accent(\=1( <c aes>8.\=1) <c aes>16)\staccato <c aes aes'>4\accent(\=1( ges'8.\=1) ges'16)\staccato | % 77
  <des aes ges'>4\accent(\=1( f'8.\=1) f'16)\staccato <des aes ges'>4\accent(\=1( f'8.\=1) f'16)\staccato | % 78
  <d ces'>4\accent(\=1( <d bes>8.\=1) <d bes>16)\staccato <d bes bes'!>4\accent( aes'8.^4 aes'16)\staccato | % 79
  <ees bes aes'>4\accent(\=1( g'8.\=1) g'16) <ees bes aes'>4\accent(\=1( g'8.\=1) g'16) | % 80
  <g ees' des''>4(~ des''16[ bes' g' ees']) \voiceOne fes'8.[\accent( ees'16 fes'8.\accent ees'16]) | % 81
  \oneVoice <g ees' des''>4(~ des''16[ bes' g' ees']) \voiceOne fes'8.[\accent( ees'16 fes'8.\accent ees'16]) | % 82
  \oneVoice <g ees' des''>4(~ des''16[ bes' g' ees']) fes'8.[( ees'16 <g ees' ees''>8. des''16]) | % 83
  <g ees' des''>2. <g ees' des''>8.\staccato( des''16)\staccato | % 84
  <aes ees' c''>4( d''16 ees'') c'' aes' ees'8( <c' ees'> <des'! ees'> <c' ees'>) | % 85
  \voiceOne ees'4 des''16[( bes' g') ees']\staccato fes'8.[\accent( ees'16 fes'8.\accent ees'16]) | % 86
  \oneVoice <aes ees' c''>4( d''16 ees'') c'' aes' ees'8( <c' ees'> <des'! ees'> <c' ees'>) | % 87
  \voiceOne ees'4 des''16[( bes' g') ees']\staccato fes'8.[\accent( ees'16 fes'8.\accent ees'16]) | % 88
  \oneVoice <aes ees' c''>4( ees''16[ c'') aes' ees'] c'8[( <c aes> <c beses>8. <c aes>16]) | % 89
  <des aes>4(\=1( f'8.\=1) f'16)\staccato <d ces'>4(\=1( aes'8.\=1) aes'16)\staccato | % 90
  <ees c'! aes'>16 ees'( ees'') c'' aes' ees' c' aes ees4(\=1(\< <ees bes g'>8.\!\=1) g'16)\staccato | % 91
  <aes aes'>2.\< <ees' ees''>8.\staccato\!( <ees' ees''>16)\staccato | % 92
  <des g>4(\=1(_\espressivo <ees' ees''>8.\=1) <ees' ees''>16)\staccato <c aes>4(\=1(_\espressivo <ees' ees''>8.\=1) <ees' ees''>16)\staccato | % 93
  <des g>4(\=1(_\espressivo <ees' ees''>8.\=1) <ees' ees''>16)\staccato <c aes>4(\=1(\< <c''_3 aes''_4>8.\!\=1) <c'' aes''>16)\staccato | % 94
  <des'' f''>8.\staccato( <des'' f''>16)\staccato <bes'_3 des''^1>8.\staccato( <bes'_4 des''^2>16)\staccato <aes' c''>8.\staccato( <aes'_4 c''^2>16)\staccato <ees' bes'>8.\staccato( <ees' bes'>16)\staccato | % 95
  <c' aes'>2.\< <ees' ees''>8.\staccato\!( <ees' ees''>16)\staccato | % 96
  <des g>4(\=1(_\espressivo <ees' ees''>8.\=1) <ees' ees''>16)\staccato <c aes>4(\=1(_\espressivo <ees' ees''>8.\=1) <ees' ees''>16)\staccato | % 97
  <des g>4(\=1(_\espressivo <ees' ees''>8.\=1) <ees' ees''>16)\staccato <c aes>4(\=1(\< <c''_3 aes''_4>8.\=1) <c'' aes''>16)\staccato\! | % 98
  <des'' f''>8.\staccato\f( <des'' f''>16)\staccato <bes'_3 des''^1>8.\staccato( <bes'_4 des''^2>16)\staccato <aes' c''>8.\staccato( <aes'_4 c''^2>16)\staccato <ees' bes'>8.\staccato( <ees' bes'>16)\staccato | % 99
  <c' aes'>8 aes16 c' ees' aes'^1 c'' ees'' aes''2 \bar "|." % 100
}

"viola-35-lower" = \absolute {
  \key aes \major \numericTimeSignature \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  s1 | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
  s1 | % 11
  s1 | % 12
  s1 | % 13
  s1 | % 14
  s1 | % 15
  s1 | % 16
  s1 | % 17
  s1 | % 18
  s1 | % 19
  s1 | % 20
  s1 | % 21
  s1 | % 22
  s1 | % 23
  s1 | % 24
  s2 ces'8.\accent( bes16 ces'8.\accent bes16) | % 25
  s2 ces'8.\accent( bes16 ces'8.\accent bes16) | % 26
  s2 ces'8.\accent( bes16 ces'8.\accent bes16) | % 27
  aes4 s2. | % 28
  s1 | % 29
  s2 ces'8.\accent( bes16 aes8.\accent bes16) | % 30
  s1 | % 31
  s2 ces'8.[\accent( bes16 aes8.\accent bes16]) | % 32
  s1 | % 33
  s1 | % 34
  s1 | % 35
  s1 | % 36
  s1 | % 37
  s1 | % 38
  s1 | % 39
  s1 | % 40
  s1 | % 41
  s1 | % 42
  s1 | % 43
  s1 | % 44
  s1 | % 45
  s1 | % 46
  s1 | % 47
  s1 | % 48
  s1 | % 49
  s1 | % 50
  s1 | % 51
  s1 | % 52
  s1 | % 53
  s1 | % 54
  s1 | % 55
  s1 | % 56
  s1 | % 57
  s1 | % 58
  s1 | % 59
  s1 | % 60
  s1 | % 61
  s1 | % 62
  s1 | % 63
  s1 | % 64
  s1 | % 65
  s1 | % 66
  s1 | % 67
  s1 | % 68
  s1 | % 69
  s1 | % 70
  s1 | % 71
  s1 | % 72
  s1 | % 73
  s1 | % 74
  s1 | % 75
  s1 | % 76
  s1 | % 77
  s1 | % 78
  s1 | % 79
  s1 | % 80
  s2 g2 | % 81
  s2 g2 | % 82
  s1 | % 83
  s1 | % 84
  s1 | % 85
  c'8( bes) s4 g2 | % 86
  s1 | % 87
  c'8( bes) s4 g2 | % 88
  s1 | % 89
  s1 | % 90
  s1 | % 91
  s1 | % 92
  s1 | % 93
  s1 | % 94
  s1 | % 95
  s1 | % 96
  s1 | % 97
  s1 | % 98
  s1 | % 99
  s1 \bar "|." % 100
}
