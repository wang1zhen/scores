\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 23–25 页

"viola-07" = \absolute {
  \clef alto \key d \minor \numericTimeSignature \time 6/8 \partial 4
  \tempo "Presto"
  \voiceOne
  \oneVoice <a a'>8\tenuto\upbow\accent( <a a'>\tenuto\accent) | % 0
  <f' f''>8.\downbow\accent( <e' e''>16\accent <d' d''>8\accent) <cis' cis''>4\accent( <e' e''>8\accent) | % 1
  <d' d''>8\accent <a a'>16[\upbow\tenuto\staccato( <g_0 g'>\tenuto\staccato <f f'>\tenuto\staccato <e e'>]\tenuto\staccato <d d'>8\tenuto) <d' d''>[\tenuto <e' e''>]\tenuto | % 2
  \clef treble <f' f''>8. <g' g''>16 <a' a''>8 <bes' bes''>8. <c'' c'''>16 <d'' d'''>8 | % 3
  \clef alto <c c'^3>4.~ <c c'>8 <cis! cis'!>[\p( <g_1 g'>]) | % 4
  <f f'>8.\tenuto( <e e'>16\staccato) <d d'>8( <cis! cis'!>) <cis'! cis''!>^"D"( \onString "G" <g' g''>\startTextSpan) | % 5
  <f' f''>8.\tenuto( <e' e''>16\staccato) <d' d''>8( <des' des''>) <c' c''>\tenuto\pp( <bes bes'>\tenuto) | % 6
  <a a'>8. <e' e''>16 <c' c''>8 <a a'>8. <b b'>16 <gis gis'>8 | % 7
  <a a'>4.\stopTextSpan r8 \clef treble <a' a''>\tenuto\f( <a' a''>\tenuto) | % 8
  <f'' f'''>8. <e'' e'''>16\tenuto( <d'' d'''>8\tenuto) <cis'' cis'''>4( <e'' e'''>8) | % 9
  <d'' d'''>8 <a' a''>16[\tenuto\staccato( <g' g''>\tenuto\staccato <f' f''>\tenuto\staccato <e' e''>]\tenuto\staccato <d' d''>8) <d''_1 d'''^4>[\tenuto <e''_1 e'''^4>]\tenuto | % 10
  <f'' f'''>8. <g'' g'''>16 <a'' a'''>8 <a'' a'''>8. <bes'' bes'''>16 <c''' c''''>8 | % 11
  \clef alto <fis fis'>4.~ <fis fis'>8 \clef treble <ees'' ees'''>[( <d'' d'''>] | % 12
  <bes' bes''>) \clef alto <g bes'>[\tenuto\staccato( <f a'>]\tenuto\staccato <e g'>\tenuto\staccato) \clef treble <des'' des'''^4>[( <c'' c'''>] | % 13
  <a' a''>) \clef alto <f a'>[\tenuto\staccato( <e g'>]\tenuto\staccato <d f'>\tenuto\staccato) <d b>[( <b' g''>]) | % 14
  <c g e' c''> <d b!>[( <b' g''>]) <c g e' c''> <d b>[( <b' g''>]) | % 15
  <c g e' c''>4. r16 bes'!32\staccato(^1 a'\staccato^0 g'\staccato f'\staccato e'\staccato d'\staccato c'\staccato bes\staccato a\staccato g\staccato^0) | % 16
  f16_1\staccato\accent a32\staccato f\staccato c'\staccato a\staccato f'\staccato^4 c'\staccato a'\staccato_1^"D" f'\staccato c''\staccato a'\staccato \clef treble f''32[ c'' a''^3 f'' c''' a'' f''' c''' a'''^3 f'''^1 c''''^3 a'''^2] | % 17
  \ottava 1 f''''16^4 \ottava 0 <f' f''>16[\tenuto( <e' e''>\tenuto <ees' ees''>\tenuto <d' d''>\tenuto <des' des''>]\tenuto) <c' c''>\staccato \clef alto a'32[\staccato(^0 g'\staccato^3 f'\staccato ees'\staccato des'\staccato c'\staccato bes\staccato a\staccato g\staccato f]\staccato) | % 18
  e16^1\accent[ g32^3 e c'^2 g^0 e'^3 c' g' e' c''^4 g'] \clef treble e''32^3[ c''^1 g''^1 e'' c'''^4 g'' e'''^3 c'''^1 g'''^4 e'''^3 c''''^4 g'''^3] | % 19
  \ottava 1 e''''16^0^4 \ottava 0 <g'_1 g''>16[\tenuto( <e' e''>\tenuto <ees' ees''>\tenuto <d' d''>\tenuto <des' des''>]\tenuto <c' c''>\tenuto) \clef alto bes'32[\staccato(^3 a'\staccato g'\staccato f'\staccato^4 e'!\staccato d'!\staccato c'\staccato bes\staccato a\staccato g]\staccato) | % 20
  f16 ees''32[\staccato(^2 d''\staccato c''\staccato^4 bes'\staccato a'\staccato g'\staccato f'\staccato^4 ees'\staccato d'\staccato c']\staccato) bes16^4 bes'32[\staccato(^3 c''\staccato^4 d''\staccato^1 \clef treble ees''!\staccato f''\staccato^1 g''\staccato a''\staccato^1 bes''\staccato c'''\staccato d''']\staccato) | % 21
  \clef alto d16 c''32[\staccato(^2 bes'\staccato a'\staccato g'\staccato fis'\staccato ees'\staccato d'\staccato c'\staccato bes\staccato a]\staccato) g16 g'32[\staccato(^1 a'\staccato bes'\staccato c''\staccato d''\staccato e''!\staccato \clef treble fis''\staccato^1 g''\staccato a''\staccato bes'']\staccato) | % 22
  \clef alto c16 bes'32[\staccato(^4 a'\staccato g'\staccato f'\staccato e'\staccato^1 d'\staccato^4 c'\staccato bes\staccato a\staccato g]\staccato) f16_2 f'32[\staccato( g'\staccato aes'\staccato^1 bes'\staccato c''\staccato d''\staccato \clef treble e''!\staccato^1 f''\staccato g''\staccato aes'']\staccato^4) | % 23
  \clef alto \voiceOne f'8.[\f g'16\tenuto( aes'8]\tenuto) \oneVoice <c aes ges'>16 \clef treble aes'!32[\staccato(^1 bes'\staccato c''\staccato des''\staccato ees''\staccato^1 e''\staccato^2 f''\staccato^3 ges''\staccato^1 g''\staccato^2 aes'']\staccato^3) | % 24
  \clef alto \voiceOne f'8.[\f g'!16\tenuto( aes'8]\tenuto) \oneVoice <c aes ges'>16 \clef treble aes'!32[\staccato(^1 bes'\staccato c''\staccato des''\staccato ees''\staccato e''\staccato f''\staccato ges''\staccato g''\staccato aes'']\staccato) | % 25
  \clef alto \voiceOne f'8. g'!16\tenuto( aes'8\tenuto) f'8. g'16\tenuto^4( aes'8\tenuto^4) \oneVoice | % 26
  <c bes g'>16 e''!32[\staccato( d''!\staccato c''\staccato bes'!\staccato a'\staccato g'\staccato f'\staccato e'\staccato d'\staccato c']\staccato) <d a f'>16 f''32[\staccato(^4 e''\staccato^4 d''\staccato c''\staccato bes'\staccato a'\staccato g'\staccato f'\staccato e'\staccato d']\staccato) | % 27
  <f bes d'>8. <d bes bes'>16\tenuto( <des bes g'>8\tenuto) <c a f'>8. <c bes g'>16\tenuto( <c g e'>8\tenuto) | % 28
  f8 \clef treble <f'_1 f''^4>[\tenuto( <g' g''>]\tenuto) <a' a''>8.[\tenuto( <bes' bes''>16\staccato) <c'' c'''>8]\tenuto | % 29
  \clef alto <des^1 bes^3 e'^2>8. <g^4 bes^3 e'^2>16 c32[ e''!\staccato( d''!\staccato c''\staccato] bes'\staccato[ a'\staccato g'\staccato f'\staccato e'\staccato d'!\staccato c'\staccato bes\staccato a\staccato c'\staccato bes\staccato g\staccato)] | % 30
  <d f f'>8 r r r4. \bar ":|.|:" % 31
  \continueBar \partial 4 r8 r | % 32
  <ees^1 c'^3 fis'^2>8. <a^4 c' fis'>16 d32[ fis''!\staccato^3( ees''\staccato d''\staccato^1] c''\staccato^4[ bes'!\staccato a'\staccato g'\staccato^1 fis'!\staccato^1 ees'!\staccato^4 d'\staccato c'\staccato bes\staccato^1 d'\staccato c'\staccato bes\staccato^1)] | % 33
  <g^3 bes^1 g'^2>8. <a^3 c'^1 g'^1>16\tenuto <bes^4 d'^2 g'^1>8\tenuto <c'^4 ees'^2 g'^1>4 <bes^4 d'^2 gis'^1>8 | % 34
  <a^3 cis'^1 a'^2>8. <b^2 d'^0 a'^0>16\tenuto( <cis' e' a'>8\tenuto) <d'^4 f'^2 a'^0>4 <c'!^3 ees'^1 a'^0>8 | % 35
  <bes^2 d'^0 bes'^1>8. <c'^3 ees'^1 bes'^1>16\tenuto( <d'^4 f'^2 bes'^1>8\tenuto) <ees'^4 g'^3 bes'^1>4 <des'^4 fes'^2 bes'^1>8 | % 36
  <b^3 dis'^1 b'^2>8. <cis'^3 e'^1 b'^1>16\tenuto( <dis' f' b'>8\tenuto) <e'^4 g'^2 b'^1>4 <dis' f' b'!>8\tenuto | % 37
  <c' e' c''>8. <d'^3 f'^1 c''^1>16\tenuto( <e' g' c''>8\tenuto) <f'^4 aes'^2 c''^1>4 <ees'^4 ges'^2 c''^1>8 | % 38
  <des'^3 f' des''>8. <des' f' ees''^4>16\tenuto( <des' f' des''>8\tenuto) <ces'^2 f'^1 des''^3>4 <ces'^2 f'^1 d''^3>8 | % 39
  <bes^1 f' d''^3>8. <bes ges' ees''^3>16\tenuto( <bes aes' f''>8\tenuto) <bes ges' f''>4 <bes ges' ees''>8 | % 40
  <a!^1 ges'^2 ees''^3>4( <a f' ees''^3>8) <bes^1 f'^2 des''^3>4( <bes fes' des''>8) | % 41
  <aes ees' ces''>4( <f^1 des' ces''>8) <ges des' bes'>4( <fes des' bes'>8) | % 42
  <dis^1 b^2 b'^4>8. <dis b ais'>16\tenuto( <dis b gis'>8\tenuto) <e^2 ais gis'!^3>4 <e ais fis'^3>8 | % 43
  <dis b b'>8. <dis b ais'>16\tenuto( <dis b gis'>8\tenuto) <e^2 ais^1 g'^3>4 <dis^1 ais^1 g'^3>8 | % 44
  <dis b gis'>8. <dis b a'!>16\tenuto( <dis b fis'>8\tenuto) <e^3 gis^1 e'^2>4 <gis^1 e' b'!^2>8 | % 45
  <a^2 e'^2 cis''^3>4 <ais^2 fis'^3 cis''^3>8 <b^3 dis'^1 b'!^2>4 r8 | % 46
  e'32\staccato(^1\upbow gis'\staccato b'\staccato dis''\staccato e''\staccato b'\staccato cis''\staccato b'\staccato a'\staccato gis'\staccato fis'\staccato e'\staccato) <dis' fis' b'>8. <cis' e' b'>16\upbow <b^3 dis'^1 b'^2>8 | % 47
  cis'32\staccato(^1\upbow e'\staccato^3 gis'\staccato bis'\staccato cis''\staccato gis'\staccato a'\staccato gis'\staccato fis'\staccato^4 e'\staccato dis'\staccato^2 cis'\staccato) <bis^4 dis'^2 gis'^1>8. <a^3 cis'^1 gis'^1>16\upbow <gis^3 bis^1 gis'^2>8 | % 48
  a32\staccato(^1\upbow cis'\staccato e'\staccato gis'\staccato a'\staccato e'\staccato fis'\staccato e'\staccato dis'\staccato^4 cis'\staccato b\staccato a\staccato) <gis b e'>8. <fis a e'>16\upbow\tenuto( <e^3 gis^1 e'^2>8\tenuto) | % 49
  <g b e'>8. <fis a e'>16 <e g e'>8 d32\staccato(\upbow f!\staccato b!\staccato d'\staccato g'\staccato f'\staccato d'\staccato b\staccato c'\staccato g\staccato e\staccato c\staccato) | % 50
  <e' g' c''>8.\tenuto <d' f' c''>16\upbow\tenuto <c'^3 e' c''>8\downbow\tenuto gis32\staccato(\upbow b\staccato e'\staccato gis'\staccato e''\staccato^4 d''\staccato b'!\staccato gis'!\staccato a'\staccato e'\staccato c'\staccato a\staccato) | % 51
  f32\staccato( a\staccato c'\staccato f'\staccato a'\staccato^4 c''\staccato) f''32\staccato(^4 c''\staccato^2 a'\staccato^4 f'\staccato c'\staccato a\staccato) e32\staccato( a\staccato c'\staccato e'\staccato a'\staccato^4 c''\staccato) e''32\staccato(^4 c''\staccato a'\staccato^4 e'\staccato c'\staccato a\staccato) | % 52
  dis32\staccato(^2 fis\staccato^4 a\staccato c'\staccato dis'\staccato^1 fis'\staccato^2) a'32\staccato(^4 fis'\staccato dis'\staccato^1 c'\staccato a\staccato fis\staccato^4) d!32\staccato( f!\staccato gis\staccato^1 b!\staccato d'!\staccato f'!\staccato) gis'!32\staccato(^4 f'\staccato d'\staccato b\staccato gis\staccato^1 f\staccato) | % 53
  cis32\staccato( e\staccato g!\staccato_0 bes!\staccato cis'\staccato_4 e'\staccato) g'32\staccato( e'\staccato cis'\staccato_4 bes\staccato g\staccato e\staccato) cis32\staccato(^1 d\staccato^1 f\staccato a\staccato d'\staccato f'\staccato a'\staccato^0 d''\staccato^1 f''\staccato^3) d''32\staccato( a'\staccato^0 f'\staccato^2) | % 54
  d'32\downbow\staccato f''32\staccato(^4 d''\staccato^3 bes'\staccato f'\staccato d'\staccato^0 bes\staccato d'\staccato^4 a\staccato d'\staccato^4 gis\staccato d'\staccato^4) a32\staccato( cis'\staccato e'\staccato a'\staccato e''\staccato cis''\staccato bes'!\staccato a'\staccato) g''32\staccato^4( e''\staccato d''\staccato^1 cis''!\staccato^2 | % 55
  bes'!32\staccato a'\staccato g'\staccato f'\staccato e'\staccato d'\staccato cis'\staccato^4 bes!\staccato^2 a\staccato g\staccato f\staccato e\staccato) <f a a'>8. <e^2 a^1 g'^3>16\upbow\tenuto( <d^1 a^1 f'^2>8\tenuto) | % 56
  <gis^1 f'^2 d''^3>8. <f^3 gis!^1>16\upbow\tenuto( <d^2 gis>8\tenuto) <cis a>32\staccato( cis'\staccato e'\staccato a'\staccato e''\staccato^4 cis''\staccato bes'!\staccato a'\staccato^0) g''\staccato^4( e''\staccato d''\staccato^1 cis''!\staccato^2 | % 57
  bes'!32\staccato a'\staccato g'\staccato f'\staccato e'\staccato d'\staccato cis'\staccato^4 bes!\staccato^2 a\staccato g\staccato f\staccato e\staccato) <f^3 a^1 a'^4>8. <e^2 a^1 g'^3>16 <d^1 a^1 f'^2>8 | % 58
  <gis^1 f'^2 d''^3>8. <f gis>16\tenuto( <d gis>8\tenuto) <cis^1 a^2>8.\p <d^2 bes^3>16\tenuto( <d^2 gis!^1>8\tenuto) | % 59
  <cis a>8.\pp <d'^2 bes'^3>16 <d' gis'>8 <cis'^1 a'^2>8. \clef treble <d''^3 bes''^4>16 <d'' gis''^2>8 | % 60
  <cis''^2 a''^3>4. r8 r16 \clef alto cis'!32\staccato(\upbow b\staccato a\staccato g\staccato fis\staccato e\staccato) \bar "||" % 61
  \key d \major d16\f[ fis32 d a fis d'^4 a fis'^3 d'^1 a'^1 fis'] d''32[ a' \clef treble fis''^3 d''^1 a''^1 fis'' d''' a'' fis'''^3 d'''^1 a'''^4 fis'''^3] | % 62
  d'''16^4^"(8va)" \clef alto <d'_1 d''^4>16[\tenuto( <cis'! cis''!>\tenuto <c'! c''!>\tenuto <b b'>\tenuto <bes bes'>]\tenuto <a a'>\tenuto) fis'32[\staccato( e'\staccato d'\staccato cis'!\staccato b!\staccato a\staccato g\staccato fis\staccato e\staccato d]\staccato) | % 63
  cis16^1[ e32^3 cis a^2 e^3 cis'^4 a^2 e'^3 cis'^1 a'^2 e'] cis''32[ a' e''^3 cis''^1 \clef treble a''^2 e''^3 cis''' a'' e'''^3 cis'''^1 a'''^4 e'''^3] | % 64
  cis''''16^4 \clef alto <e' e''>16[\tenuto( <cis' cis''>\tenuto <c'! c''!>\tenuto <b b'>\tenuto <bes bes'>]\tenuto <a a'>\tenuto) g'32[\staccato( fis'\staccato e'\staccato d'\staccato cis'!\staccato b!\staccato a\staccato g\staccato fis\staccato e]\staccato) | % 65
  d16 c''32[\staccato(^4 b'\staccato a'\staccato g'\staccato^1 fis'\staccato^4 e'\staccato d'\staccato c'\staccato b\staccato^4 a]\staccato) g16^2 g'32[\staccato(^1 a'\staccato b'\staccato c''\staccato \clef treble d''\staccato e''\staccato fis''\staccato^1 g''\staccato a''\staccato b'']\staccato) | % 66
  \clef alto b16^2 a'32[\staccato(^4 g'\staccato fis'\staccato e'\staccato dis'\staccato^4 c'\staccato b\staccato a\staccato g\staccato fis]\staccato) e16 e'32[\staccato( fis'\staccato g'\staccato a'\staccato b'\staccato cis''!\staccato dis''\staccato^1 e''\staccato fis''\staccato g'']\staccato^4) | % 67
  a16_1 g'32[\staccato(_3 fis'\staccato e'\staccato d'!\staccato cis'!\staccato b\staccato a\staccato g\staccato fis\staccato e]\staccato) d16 d'32[\staccato(^0 e'\staccato f'\staccato g'\staccato a'\staccato b'\staccato cis''!\staccato d''\staccato^1 e''\staccato f'']\staccato) | % 68
  <d'^4 f'^2 bes'^1>8.[ <c'^3 f'^2 c''^2>16\tenuto( <bes^2 f'^2 d''^3>8]\tenuto) <a f' ees''>16 a''32[\staccato(^4 g''\staccato^3 f''\staccato ees''!\staccato^1 d''\staccato^3 c''!\staccato bes'!\staccato a'\staccato^0 g'\staccato f']\staccato) | % 69
  <d'^4 f'^2 bes'^1>8.[ <c'^3 f'^2 c''^2>16\tenuto( <bes^2 f'^2 d''^3>8]\tenuto) <a f' ees''>16 a''32[\staccato(^4 g''\staccato^3 f''\staccato ees''!\staccato^1 d''\staccato^3 c''!\staccato bes'!\staccato a'\staccato^0 g'\staccato f']\staccato) | % 70
  <d'^4 f'^2 bes'^1>8. <c'^3 f'^2 c''^1>16\tenuto( <bes^2 f'^2 d''^3>8\tenuto) <gis^1 f'^2 fis''^4>8 <gis f' e''^4>\tenuto( <gis f' d''^3>\tenuto) | % 71
  <a e' cis''!>16 \clef treble a'32[\staccato(^3 b'\staccato cis''\staccato d''\staccato e''\staccato^1 fis''\staccato gis''\staccato^1 a''\staccato b''\staccato cis''']\staccato) <b^2 fis'^2 d''^3>16 b'32[\staccato(^3 cis''\staccato d''\staccato e''\staccato fis''\staccato^1 gis''\staccato ais''\staccato^1 b''\staccato cis'''\staccato d''']\staccato) | % 72
  \clef alto <g^0 d'^0 b'>8. <b d' d''>16\tenuto( <gis f' d''>8\tenuto) <a fis'! d''>8. <a g' e''>16\tenuto( <a e' cis''>8\tenuto) | % 73
  d'8^0 \clef treble <d''^1 d'''^4>[\tenuto( <e''^1 e'''>]\tenuto) <fis''^1 fis'''>8.[ <g''^1 g'''>16\tenuto( <a''^1 a'''>8]\tenuto) | % 74
  \clef alto <bes^1 g'^3 cis''^2>8. <e'^4 g'^3 cis''^2>16 a32^1[ e''\staccato\upbow( d''\staccato cis''!\staccato] b'!\staccato[ a'\staccato g'\staccato fis'\staccato e'\staccato d'\staccato cis'!\staccato b!\staccato a\staccato g\staccato fis\staccato e\staccato)] | % 75
  <d a fis' d''>8 r r r4. \bar ":|." % 76
}

"viola-07-lower" = \absolute {
  \key d \minor \numericTimeSignature \time 6/8 \partial 4
  \voiceTwo
  s4 | % 0
  s2. | % 1
  s2. | % 2
  s2. | % 3
  s2. | % 4
  s2. | % 5
  s2. | % 6
  s2. | % 7
  s2. | % 8
  s2. | % 9
  s2. | % 10
  s2. | % 11
  s2. | % 12
  s2. | % 13
  s2. | % 14
  s2. | % 15
  s2. | % 16
  s2. | % 17
  s2. | % 18
  s2. | % 19
  s2. | % 20
  s2. | % 21
  s2. | % 22
  s2. | % 23
  <des aes>8. <des aes>16\tenuto( <des aes>8\tenuto) s4. | % 24
  <des aes>8. <des aes>16\tenuto( <des aes>8\tenuto) s4. | % 25
  <des aes>8. <des aes>16\tenuto( <des aes>8\tenuto) <e bes>8. <des bes>16\tenuto( <des bes>8\tenuto) | % 26
  s2. | % 27
  s2. | % 28
  s2. | % 29
  s2. | % 30
  s2. | % 31
  \partial 4 s4 | % 32
  s2. | % 33
  s2. | % 34
  s2. | % 35
  s2. | % 36
  s2. | % 37
  s2. | % 38
  s2. | % 39
  s2. | % 40
  s2. | % 41
  s2. | % 42
  s2. | % 43
  s2. | % 44
  s2. | % 45
  s2. | % 46
  s2. | % 47
  s2. | % 48
  s2. | % 49
  s2. | % 50
  s2. | % 51
  s2. | % 52
  s2. | % 53
  s2. | % 54
  s2. | % 55
  s2. | % 56
  s2. | % 57
  s2. | % 58
  s2. | % 59
  s2. | % 60
  s2. | % 61
  \key d \major s2. | % 62
  s2. | % 63
  s2. | % 64
  s2. | % 65
  s2. | % 66
  s2. | % 67
  s2. | % 68
  s2. | % 69
  s2. | % 70
  s2. | % 71
  s2. | % 72
  s2. | % 73
  s2. | % 74
  s2. | % 75
  s2. \bar ":|." % 76
}
