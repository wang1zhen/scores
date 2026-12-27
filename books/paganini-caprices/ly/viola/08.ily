\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 26–27 页

"viola-08" = \absolute {
  \clef alto \key aes \major \numericTimeSignature \time 4/4
  \tempo "Maestoso"
  \voiceOne
  \oneVoice <aes_1 aes'^3>2\accent\ff^"GC" \voiceOne e'!^3^\trill | % 1
  \oneVoice <f_1 f'^3>2._\accent r8 r16 <ees!_1 ees'!^3>_\accent | % 2
  <d!_1 d'!^3>2_\accent \voiceOne des'!^3^\trill | % 3
  \oneVoice <c c'>2._\accent r4 | % 4
  des16\accent\p ees'^2^"G" f' g' aes' bes' c'' des'' \clef treble ees'' f'' g''^1 aes'' bes''^1 c''' des''' ees''' | % 5
  \clef alto c16\accent\p aes'!_1^"G" bes' c'' \clef treble des'' ees'' f'' g''^1 aes'' bes''^1 c''' des'''^1 ees''' f''' g'''^4 aes'''^4 | % 6
  \clef alto <des aes f' des''>4\f r <ees bes g' ees''> r\fermata | % 7
  \voiceOne aes'1 | % 8
  g'1^2 | % 9
  ges'!1^1 | % 10
  f'1^1 | % 11
  bes'16^1( c'' des'' c'' bes' c'' des'' bes') c''_4( bes'_4 aes'_3 g'_3 aes'_4 g'_3 f'_2 ees'_1) | % 12
  bes'16( c'' des'' c'' bes' c'' des'' bes') c'' bes'( aes' g' aes' g' f' ees') | % 13
  d'!1^0 | % 14
  \oneVoice <g_3 ees'^4>16 ees_\staccato f_\staccato^1 g_\staccato aes^1_"C" bes c' d'! ees'^1_"G" f' g' aes' bes'^1 c'' d''!^1_"D" ees'' | % 15
  \voiceOne d''!1^1 | % 16
  \oneVoice <g'_1 ees''^2>16(\=1( <bes' g''>) <f'_1 d''!^2>( <aes' f''>) <ees' c''>( <g' ees''>) <d'! bes'>( <f' d''>\=1)) <c' aes'>(\=1( <ees' c''>) <bes g'>( <d' bes'>) <aes f'>( <c' aes'>) <g_0 ees'^1>( <bes g'>\=1)) | % 17
  <aes^1 ees'^1>16( aes' f' des') <a!_2 ees'_1>( ges'!^4 f'^3 ees'^1) <bes_2 ees'_1>( g'! f' ees') <bes d'!>( aes' f' d') | % 18
  <ees g>16\f <ees'_3 g'^1>\staccato <f' aes'>\staccato <g'_3 bes'^1>\staccato^"A" \clef treble <aes' c''>\staccato <bes'^3 d''!^1>\staccato <c'' ees''>\staccato <d''^3 f''^1>\staccato <ees'' g''>\staccato <d'' f''>\staccato <c''^4 ees''^2>\staccato <b'! d''>\staccato <c'' ees''>\staccato <b' d''>\staccato <c'' ees''>\staccato <b' d''>\staccato | % 19
  <d''!^4 f''^2>16\staccato <c'' ees''>\staccato <b'!^3 d''^1>\staccato <c'' ees''>\staccato <bes'!^4 d''!^2>\staccato \clef alto <aes' c''>\staccato <g'^4 bes'^2>\staccato_"D/G" <f'^4 aes'^2>\staccato <ees'^3 g'^1>\staccato <f' aes'>\staccato <fis'!^3 a'!^1>\staccato <g'^4 bes'^2>\staccato <g' bes'>\staccato <f'! aes'!>\staccato <ees'^4 g'^2>\staccato <d'! f'>\staccato( | % 20
  <ees' g'>16\staccato)\pp <ees g>( <f aes> <g^3 bes^1> <aes c'> <bes^3 d'!^1> <c' ees'> <d'!^3 f'^1> <ees' g'> <d' f'>) <c'^3 ees'^1>( <b! d'> <c' ees'> <b d'> <c' ees'> <b d'> | % 21
  <d'!^4 f'^2>16 <c' ees'> <b!^2 d'^0> <c' ees'>) <bes!^2 d'^0>( <aes c'> <g^4 bes^2> <f aes> <ees g> <f aes> <fis! a!> <g bes>) <g bes>( <f! aes!> <ees g> <d!^2 aes^1>) | % 22
  <f aes>2\fermata( <ees g>4) r\fermata \bar ":|.|:" % 23
  <ees'_1 ees''^3>2\f^"DG" <b!_1 b'!^3>^\trill | % 24
  <c'_2 c''^4>2. r8 <bes!_1 bes'!^3> | % 25
  <a!_1 a'!^3>2 \voiceOne aes'!^3^\trill | % 26
  \oneVoice <des! des'!>2. r4 | % 27
  \clef treble des'16^2\accent\p^"GD" des''^1 ees'' f'' ges''! aes''^1 bes'' c'''^1 des''' ees'''^1 f''' ges'''!^1 aes''' \ottava 1 bes''' c''''^4 des''''^4 \ottava 0 | % 28
  aes16^1\tenuto\accent\p^"GD" aes'^2 bes' c'' des''^1 ees'' f'' g''!^1 aes'' bes''^1 c''' des'''^1 ees''' f''' g'''^4 aes'''^4 | % 29
  bes16^2\accent^"CD" bes'^1 c'' des'' ees''^1 f'' g'' a''!^1 bes'' c'''^1 des''' ees'''^1 \ottava 1 f''' g''' a'''!^4 bes'''^4 \ottava 0 | % 30
  \clef alto f16^2\accent f'^1 g' a'! bes' c'' d''! e''!_1 \clef treble f'' g''^1 aes'' bes''^1 c''' des''' ees'''^4 f'''^4 | % 31
  \clef alto \voiceOne \onString "GC" ges'!2(\startTextSpan <ges ges'>16) \oneVoice \stemUp <bes^3 des'!^1>\p([ <a!^3 c'^1> <bes^3 des'^1>] <ces'! ees'> <bes des'> <aes!^4 ces'!^2> <ges bes>)\stopTextSpan | % 32
  \stemNeutral \voiceOne \spanBelow "G D" des''2^4(\startTextSpan <des' des''>16) \oneVoice <f'^3 aes'^1>\p([ <e'!^3 g'!^1> <f'^3 aes'^1>] <ges'! bes'> <f' aes'> <ees'!^4 ges'!^2> <des' f'>)\stopTextSpan | % 33
  \voiceOne \spanBelow "C G" aes'2(\startTextSpan <aes aes'>16) \oneVoice <ces'!^3 ees'^1>\p([ <bes^3 d'!^1> <ces'^3 ees'^1>] <des'! fes'!> <ces' ees'> <bes^4 des'^2> <aes ces'>)\stopTextSpan | % 34
  \voiceOne \spanBelow "G D" ees''2(\startTextSpan <ees' ees''>16) \oneVoice <g'^3 bes'^1>\p([ <fis'!^3 a'!^1> <g'^3 bes'^1>] <aes'! ces''!> <g' bes'> <f'!^4 aes'!^2> <ees' g'>)\stopTextSpan | % 35
  <aes'^4 ces''!^2>16\accent\staccato( <g' bes'> <aes' ces''> <g' bes'> <aes' ces''> <g' bes'> <aes' ces''> <ges'! bes'>) <e'!^4 gis'!^2>\accent( <dis'!^3 fis'!^1> <e' gis'> <dis' fis'> <e' gis'> <dis' fis'> <e'^4 gis'> <d'!^3 gis'>) \bar "||" % 36
  \key a \major \voiceOne a'16^3( gis'_2 a'_3 b'_4 a' gis' a' gis') fis'2 | % 37
  gis'16^3( fisis'_2 gis'_3 a'_4 gis' fisis' gis' fis'!) e'2^1 | % 38
  a'2^4( <a a'>16) \oneVoice <cis'^3 e'^1>\p([ <bis!^3 dis'!^1> <cis'^3 e'^1>] <d'!^4 fis'^2> <cis' e'> <b!^4 d'^2> <a cis'>) | % 39
  \voiceOne \spanBelow "DG" e''2(\startTextSpan <e' e''>16) \oneVoice <gis'^3 b'^1>\p([ <fisis'^3 ais'!^1> <gis'^3 b'^1>] <a'! cis''> <gis' b'> <fis'!^4 a'!^2> <e' gis'>) | % 40
  \voiceOne b'2( <b b'>16) \oneVoice <d'^3 fis'^1>\p([ <cis'^3 eis'^1> <d'^3 fis'^1>] <e'! g'!> <d' fis'> <cis'^3 e'^1> <b^2 d'^0>)\stopTextSpan | % 41
  \voiceOne \spanBelow "AD" fis''2(\startTextSpan <fis' fis''>16) \oneVoice <ais'^3 cis''^1>\p([ <gis'^3 bis'!^1> <ais'^3 cis''^1>] <b'!^4 d''^2> <ais' cis''> <gis'^4 b'!^2> <fis'^3 ais'!^1>) | % 42
  <b'^4 d''^2>16\accent( <ais'! cis''> <b' d''> <ais' cis''> <b' d''> <ais' cis''> <b' d''> <a'! cis''>) <g'!^4 b'^2>\accent( <fis' ais'!> <g' b'> <fis' ais'> <g' b'> <fis' ais'> <g' b'> <f'! b'>) | % 43
  \voiceOne c''!16^2_( b' c'' d'' c'' b' c'' b') a'!2^0\stopTextSpan | % 44
  b'16^3\accent( cis''! b' a' g'!^1 dis'! e' d'!) a'^3\accent( bes'! a' g' f'!^1 cis'! d' c'!) | % 45
  g'!16^3\accent( aes'! g' f'! ees'! b c' bes!) f'!\accent( ges'! f' ees'! des'!^2 a bes aes!) \bar "||" % 46
  \key aes \major \oneVoice <g ees'>16( f' ees' des' <aes c'> g aes g) <f^3 des'^2>( aes <ees_1 c'> g <des_1 bes> f <d! aes> f_4) | % 47
  <ees g>16_\accent( <f aes> <g bes> <f aes> <ees g>) <fis'!^3 a'!^1>\upbow\staccato_"D/G" <g'^4 bes'^2> <f'!^3 aes'!^1> <ees'!^4 g'^2> <d'! f'> <c'^3 ees'^1> <bes^2 d'!^0> <aes^4 c'^2> <g bes> <f^3 aes^1> <ees g> | % 48
  \voiceOne aes16^1 bes^3 ces'!^4 bes^3 aes4^1 aes16 bes ces' bes aes4 | % 49
  \oneVoice <ees g>16( <f aes> <g bes> <f aes> <ees g>) \clef treble <fis''!^3 a''!^1>\staccato <g''^4 bes''^2>\staccato <f''!^3 aes''!^1>\staccato <ees''!^4 g''^2>\staccato <d''! f''>\staccato <c''^4 ees''^2>\staccato <bes' d''!>\staccato <aes'^4 c''^2>\staccato \clef alto <g' bes'>\staccato <f'^4 aes'^2>\staccato <ees' g'>\staccato | % 50
  \voiceOne aes'16^1 bes'^3 ces''!^4 bes'^3 aes'4^1 aes'16 bes' ces'' bes' aes'4 | % 51
  \oneVoice <ees' g'>16_\accent <ees g>_\staccato <g bes>_\staccato <fis! a!>_\staccato <f! aes!>_\staccato <ees g>_\staccato <g bes>_\staccato <fis! a!>_\staccato <f! aes!>_\staccato <ees g>_\staccato <bes^4 des'!^2> <a!^4 c'^2> <aes!^3 ces'!^1> <g^3 bes^1> <bes^4 des'!^2> <a!^4 c'!^2> | % 52
  <aes^3 ces'!^1>16 <g^3 bes^1> <g'^4 bes'^2> <f'^4 aes'^2> <ees'^3 g'^1> <g'^3 bes'^1> <bes'^4 des''^2> <aes'^3 c''!^1> <g'^4 bes'^2> <f' aes'> <ees'^4 g'^2> <des' f'> <c'! ees'> <bes^4 des'^2> <aes c'> <g^0 bes^4> | % 53
  <aes aes'^3>2\accent\f \voiceOne e'!^3^\trill | % 54
  \oneVoice f16\accent f'^1\staccato g'\staccato aes'\staccato bes' c'' \clef treble d''! e''!^1 f'' g''^1 aes'' bes''^1 c''' d'''! e'''!^4 f'''^4 | % 55
  \clef alto <des! aes f' des''!>4 r <ees bes g' ees''> r\fermata | % 56
  \voiceOne e'!1^4\downbow( | % 57
  \oneVoice <d! d'!>8) r \clef treble <ces''! ces'''!>4\upbow( <aes' aes''>8) r \clef alto \voiceOne b!4( | % 58
  \voiceOne ees'16^4[ c'8^2~ c'16)] ees''16^4[ c''8^2~ c''16] des'16^4[ bes8^2~ bes16] des''16[ bes'8~ bes'16] | % 59
  \oneVoice <c aes>16\f \clef treble <aes'^3 c''^1>[\staccato <bes' des''>\staccato <c''^3 ees''^1>]\staccato <des'' f''>[\staccato <ees''^3 g''^1>\staccato <f'' aes''>\staccato <g''^3 bes''^1>]\staccato <aes'' c'''>[ <g'' bes''> <f''^4 aes''^2> <e''! g''>] <f'' aes''>[ <e'' g''> <f'' aes''> <e'' g''>] | % 60
  <g''^4 bes''^2>16 <f'' aes''> <e''!^3 g''^1> <f'' aes''> <ees''!^4 g''^2> <des'' f''> <c''^4 ees''^2> <bes' des''> <aes'^3 c''^1> <bes' des''> <b'!^3 d''!^1> <c'' ees''> <c'' ees''> <bes'! des''!> <aes'^4 c''^2> <g' bes'>( | % 61
  <aes' c''>16\staccato) \clef alto <aes^3 c'^1>[\p_"AD"( <bes des'> <c'^3 ees'^1>] <des' f'>[ <ees'^3 g'^1> <f' aes'> <g'^3 bes'^1>] <aes' c''>[) <g' bes'>( <f'^4 aes'^2> <e'! g'>] <f' aes'>[ <e' g'> <f' aes'> <e' g'>] | % 62
  <g'^4 bes'^2>16 <f' aes'> <e'!^3 g'^1> <f' aes'>) <ees'!^4 g'^2>( <des' f'> <c'^4 ees'^2> <bes des'> <aes^3 c'^1> <bes des'> <b! d'!> <c' ees'>) <c' ees'>( <bes! des'!> <aes^4 c'^2> <g bes>) | % 63
  <aes c'>2\pp <ees bes>^\trill | % 64
  <c aes>2 r | % 65
  <aes c' ees'>2\f <ees bes g'>^\trill | % 66
  <c aes aes'>2 r \bar "|." % 67
}

"viola-08-lower" = \absolute {
  \key aes \major \numericTimeSignature \time 4/4
  \voiceTwo
  s2 e!_1\accent_\trill | % 1
  s1 | % 2
  s2 des!_1\accent_\trill | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  aes16^(_\markup \italic "dolce" bes c' bes aes bes c' bes aes bes c' bes aes bes c' aes) | % 8
  bes16_1^( c'_3 des'_4 c'_3 bes c' des' c' bes c' des' c' bes c' des' bes) | % 9
  c'16_2^( des'_3 ees'_4 des' c' des' ees' des' c' des' ees' des' c' des' ees' c') | % 10
  des'16_2^( ees'_3 f'_4 ees' des' ees' f' ees' des' ees' f' ees' des' ees' f' des') | % 11
  g2_0\accent aes_1\accent | % 12
  g2_0\accent aes\accent | % 13
  aes16_1^( bes ces'! bes aes bes ces' bes) ces'^( bes aes f'^4 d'!^3 ces'!^2 bes^2 aes) | % 14
  s1 | % 15
  aes'16_2^( bes' ces''! bes' aes' bes' ces'' bes') ces''^(_\markup \italic "cresc." bes' aes' f''^4 d''!^4 ces''^3 bes'^2 aes') | % 16
  s1 | % 17
  s1 | % 18
  s1 | % 19
  s1 | % 20
  s1 | % 21
  s1 | % 22
  s1 | % 23
  s1 | % 24
  s1 | % 25
  s2 aes!_1_\trill | % 26
  s1 | % 27
  s1 | % 28
  s1 | % 29
  s1 | % 30
  s1 | % 31
  ges!16\f aes! bes aes ges aes bes aes s2 | % 32
  des'16_1\f ees' f' ees' des' ees' f' ees' s2 | % 33
  aes16\f bes ces'! bes aes bes ces' bes s2 | % 34
  ees'16\f f'! g' f' ees' f' g' f' s2 | % 35
  s1 | % 36
  \key a \major cis'2_2_\markup \italic "decresc." dis'16_3^( cis'_2 cis'_3 e'_4 dis' cis' dis' cis') | % 37
  bis2_2 cis'16_3^( bis!_2 cis'_3 d'!_4 cis' bis cis' b!) | % 38
  a16_1\f b cis' b a b cis' b s2 | % 39
  e'16\f fis' gis' fis' e' fis' gis' fis' s2 | % 40
  b16\f cis' d'! cis' b cis' d' cis' s2 | % 41
  fis'16_1\f gis'! ais'! gis' fis' gis' ais' gis' s2 | % 42
  s1 | % 43
  e'2_1 fis'!16^( e' fis' g'! fis' e' fis' e') | % 44
  dis'!16_2 s8. e'16_3 s8. cis'!16_2 s8. d'!16_3 s8. | % 45
  b!16_2 s8. c'!16 s8. a!16 s8. bes!16^4 s8. | % 46
  \key aes \major s1 | % 47
  s1 | % 48
  d!4_2~_( d16 f_4 fes!_4 ees_3) d4~_( d16 f!_4 ees_3 d_2) | % 49
  s1 | % 50
  d'!4_2~_( d'16 ees'_3 fes'!_4 ees'_3) d'4~_( d'16 f'!_4 ees'_3 d'_2) | % 51
  s1 | % 52
  s1 | % 53
  s2 e!_1_\trill | % 54
  s1 | % 55
  s1 | % 56
  e!16_1\pp fis! gis! fis e fis gis fis e fis gis fis e fis gis e | % 57
  s2. d!4( | % 58
  ees8_1 aes16_4 ees) ees'8_1( aes'16_4 ees') ees8_2( g16_4 ees) ees'8( g'16 ees') | % 59
  s1 | % 60
  s1 | % 61
  s1 | % 62
  s1 | % 63
  s1 | % 64
  s1 | % 65
  s1 | % 66
  s1 \bar "|." % 67
}
