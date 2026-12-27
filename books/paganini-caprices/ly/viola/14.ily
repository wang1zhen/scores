\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。PDF 第 47 页。

"viola-14" = \absolute {
  \clef alto \key aes \major \numericTimeSignature \time 2/4
  \tempo "Moderato"
  \voiceOne
  \oneVoice <aes^4 c'^3>8\upbow <aes c'>16\downbow <aes c'>\upbow <aes c'>8\downbow <aes c'>\downbow | % 1
  <aes c'>8\downbow <ees bes>\downbow <c aes>4 | % 2
  <aes^4 c'^3 ees'^1>8\upbow <aes c' ees'>16\downbow <aes c' ees'> <aes c' ees'>8^\markup \italic "simile" <aes c' ees'> | % 3
  <aes c' ees'>8 <ees bes g'> <c aes aes'>4 | % 4
  <aes ees' c''>8\upbow <aes ees' c''>16\downbow <aes ees' c''> <c' ees' ees''>8 <aes ees' c''> | % 5
  <g ees' bes'>8 <b!_1 aes' d''!^2> <c'_1 g' ees''>4 | % 6
  <aes f' ees''>8\upbow( d''!16 c'') <aes_2 d'!^0 bes'^1>16( c'' d'' bes') | % 7
  <g ees' ees''>4( ees8) r \bar ":|." % 8
  \voiceOne ees'8^1\upbow_\staccato\p ees'16\downbow_\tenuto ees'\upbow_\tenuto ees'8\downbow_\staccato ees'\upbow_\staccato | % 9
  \oneVoice <ees'_4 g'_2>8\upbow <ees' g'>16\downbow_\markup \italic "cresc." <ees' g'> <ees' g'>8 <ees' g'>\upbow | % 10
  <ees'^4 g'^3 bes'^1>8\upbow <ees' g' bes'>16 <ees' g' bes'> <ees' g' bes'>8 <ees' g' bes'> | % 11
  <des' f' b'!>8\downbow <des' f' b'>16\downbow <des' f' b'> <des' f' b'>8 <des' f' b'>\upbow | % 12
  <c' e'! c''>8\tenuto\downbow( c''\tenuto) <bes! e'! b'!>16( c'' des'' c'') | % 13
  <aes f' c''>8\tenuto( f''^4\tenuto) <aes d'!^0 a'!>16( bes' ces''! bes') | % 14
  <g ees'! bes'>8\tenuto( ees''^4\tenuto) <ges!_2 c' g'!>16( aes' beses'! aes') | % 15
  <f des' aes'>8\tenuto( des''\tenuto) <f!_3 b!^2 fis'^2>16( g' aes'! g') | % 16
  <e!^1 c'^2 g'^2>8\tenuto( c''^4\tenuto) <ees!_2 a! e'!>16^( f' ges'! f') | % 17
  <des bes f'>8( bes'^4) <d! bes bes'>( aes'^3) | % 18
  <ees^1 bes^1 g'^2>8_\staccato ees16_2\downbow_\tenuto ees\upbow_\tenuto <fes! aes d'!>8\downbow_\staccato <fes aes d'>\upbow_\staccato | % 19
  <ees g ees'>8\downbow bes'16\downbow bes' <aes d'! ces''!>8 <aes d' ces''>\upbow | % 20
  <g ees' bes'>8\downbow ees'16\downbow ees' <fes'! aes' d''!>8 <fes' aes' d''>\upbow | % 21
  <ees' g' ees''>8\downbow \clef treble bes''16[^2\upbow bes''] <aes'^2 d''!^1 ces'''!^3>8 <aes' d'' ces'''>\downbow | % 22
  <g' ees'' bes''>8\downbow bes''16[\upbow\p bes''\downbow] bes''8\staccato\upbow( bes''\staccato) | % 23
  bes''8\staccato <des'' bes''>16\tenuto <des'' bes''>\tenuto_\markup \italic "cresc." <des'' bes''>8\staccato\upbow( <des'' bes''>\staccato) | % 24
  <des'' bes''>8\staccato <fes'!_1 des''^2 bes''^3>16\downbow <fes' des'' bes''> <fes' des'' bes''>8 <fes' des'' bes''>\upbow | % 25
  <ees'_1 des''^2 bes''^3>8\ff \clef alto <des g fes'!>16[\downbow <des g fes'>] <des g fes'>8 <des g fes'>\upbow | % 26
  <des g ees'>4\downbow\fermata r\fermata | % 27
  aes8\staccato\upbow aes16\tenuto\downbow aes\tenuto\upbow aes8\staccato\downbow aes\staccato\upbow | % 28
  <aes^4 ces'!^2>8\upbow <aes ces'>16_\markup \italic "cresc." <aes ces'> <aes ces'>8 <aes ces'> | % 29
  <aes^4 ces'!^2 fes'!^1>8\upbow <aes ces' fes'>16\downbow <aes ces' fes'> <aes ces' fes'>8 <aes ces' fes'>\upbow | % 30
  <fes!^2 ces'!^2 aes'^3>8\upbow <fes ces' aes'>16\downbow <fes ces' aes'> <fes ces' aes'>8 <fes ces' aes'>\upbow | % 31
  <d!_1 ces'! aes' f''!>8\downbow\ff <d ces' aes' f''>16\downbow <d ces' aes' f''> <d ces' aes' f''>8 <d ces' aes' f''>\upbow | % 32
  <ees_1 c'!^2 aes'^3 ees''!^3>8\downbow \clef treble <ees''^3 c'''!^4>16[ <ees'' c'''>] <c'' aes''>8\tenuto\upbow( <ees'' c'''>\tenuto) | % 33
  \clef alto <ees_1 bes g' ees''>8 \clef treble <des'' bes''>16[ <des'' bes''>] <bes' g''>8\tenuto( <des'' bes''>\tenuto) | % 34
  <aes^1 ees'^1 c''^2 aes''^3>8^( f''16[^3 ees'']) \clef alto <des'! g' d''!>16( ees'' f'' ees'') | % 35
  <c' aes' ees''>8\tenuto( c''^1\tenuto) <bes!_3 e'! b'!^2>16( c'' des''! c'') | % 36
  <aes f' c''>8\tenuto( aes'\tenuto) <ges!_2 c' g'!>16( aes' beses'! aes') | % 37
  <f des' aes'>8 <fes!_1 d'!^3 aes'^2>\downbow <ees_1 ees'^4 aes'^3>\downbow <ees des'! g'>\downbow | % 38
  <aes_3 c' aes'>8\tenuto( ees'_3\tenuto) <des! g d'!^0>16^( ees' fes'! ees') | % 39
  <c aes ees'>8_\tenuto^( aes'_\tenuto) <g ees' bes'>16( c'' des'' ees'') | % 40
  <aes ees' c''>8\tenuto( ees''\tenuto) <des'!_2 g' d''!>16( ees'' fes''! ees'') | % 41
  <c' aes' ees''>8\tenuto( aes''\tenuto) <g_0 ees' d''!>16( ees'' des''! bes') | % 42
  <c aes aes'>8\downbow <ees bes g'>\downbow <c aes aes'>\downbow <ees bes g'>\downbow | % 43
  <c aes aes'>8\downbow\staccato <c aes>16[\downbow\tenuto <c aes>]\upbow\tenuto <c aes>8\downbow\staccato <c aes>\downbow\staccato | % 44
  <c aes>4\downbow r \bar "|." % 45
}

"viola-14-lower" = \absolute {
  \key aes \major \numericTimeSignature \time 2/4
  \voiceTwo
  s2 | % 1
  s2 | % 2
  s2 | % 3
  s2 | % 4
  s2 | % 5
  s2 | % 6
  s2 | % 7
  s2 | % 8
  ees'8 ees'16 ees' ees'8 ees' | % 9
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
  s2 \bar "|." % 45
}
