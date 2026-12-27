\version "2.24.4"

"viola-207" = \absolute {
  \clef alto \key c \major \time 4/4
  \tempo "Alla marcia"
  \partial 4 g8.(\upbow g16)\staccato | % 1
  e4\f <e g>8.( <e g>16)\staccato <e c'>4 <g e'>8.( <g e'>16)\staccato | % 2
  <c' a'>4 g'8(\staccato fis')\staccato <e'_4 g'^3>4 <g e'>8(\staccato <g g'>)\staccato | % 3
  <e' c''>4 <e' b'>8(\staccato <e' c''>)\staccato <e' e''>4 <e' c''> | % 4
  <f' b'>2( \hold "3" <b f'^2>4)\startTextSpan <b d'>8(\staccato\stopTextSpan <c'_3 e'>)\staccato | % 5
  <g f'>4 <g e'>8(\staccato <g f'>)\staccato <d' b'>4 <d' ais'^1>8(\staccato <d' b'^1>)\staccato | % 6
  <d' f''>2( <f' b'>4) <b d'>8(\staccato <c' e'>)\staccato | % 7
  <g f'>4 <g e'>8(\staccato <g f'>)\staccato <d' b'>4 <b d'^0>8(\staccato <b dis'^1>)\staccato | % 8
  \voiceOne <c' e'>2. \oneVoice g8.(\upbow_"arco" g16)\staccato | % 9
  e4 <e g>8.( <e g>16)\staccato <e c'>4 <g e'>8.( <g e'>16)\staccato | % 10
  <c' a'>4 g'8(\staccato fis')\staccato <e'_4 g'^3>4 <e' c''>8(\staccato <f'! d''>)\staccato | % 11
  <g' e''>4 <c' e'>8(\staccato <d' f'>)\staccato <e'_4 g'^3>4 <g' e''> | % 12
  \voiceOne a'2. \oneVoice <c' gis'^4>8(\staccato <c' a'^4>)\staccato | % 13
  <d' f''>4 <f' a'>8(\staccato <e' a'>)\staccato <f' a'>4 <c' fis'>8(\staccato <c' g'>)\staccato | % 14
  <g' e''>4 <c' g'>8(\staccato <c' fis'>)\staccato <c' g'>4 <g e'>8(\staccato <d' f'!>)\staccato | % 15
  <f' d''>4 <g f'>8(\staccato <g e'>)\staccato <b_3 f'^2>4 <g' e''>8(\staccato <f' d''>)\staccato | % 16
  \partial 2. \voiceOne <e' c''>2. \bar "||" % 17
  \key f \major \partial 4 \oneVoice c''8(\staccato\upbow bes')\staccato | % 18
  <f' a'>4\downbow <a f'>8.( <a f'>16)\staccato <g_4 c'^3>4 <e_3 bes^2> | % 19
  <f a>4 <f c'>8(\staccato <a f'>)\staccato <c' a'>4 <a' c''>8(\staccato <g' bes'>)\staccato | % 20
  <c' a'>4 <a f'>8.( <a f'>16)\staccato <g c'>4 <e_3 bes^2> | % 21
  <f a>2( <c a>4) <e g>8(\staccato <f a>)\staccato | % 22
  <e_3 bes^2>4\tenuto <g e'>\tenuto <bes g'>\tenuto <d' bes'>\tenuto | % 23
  <c' a'>4\tenuto <a f'>\tenuto <f c'>\tenuto <c g>8(\staccato <f a>)\staccato | % 24
  <g bes>4 <bes e'> <bes g'> <g' e''>8(\staccato <g' d''>)\staccato | % 25
  <a' c''>2( <f' a'>4) <a f'> | % 26
  <bes e'>4 <g e'> <bes g'> <g g'> | % 27
  <a f'>4 <c' f'> <f' a'> <c' a'> | % 28
  <bes g'>4 <c' g'> <c' bes'^4> <e'_2 bes'^1> | % 29
  <f' a'>4 <c' a'> <a' c''> <f' c''> | % 30
  <bes'_4 d''^3>4 <d'_0 bes'^1> <g' e''> <f' d''> | % 31
  <a' c''>4 <c' a'> <bes'_4 d''^3> <a' c''> | % 32
  <d'_0 bes'^1>4 <g_0 bes'^4> <e' c''> <g' bes'> | % 33
  <f' a'>4 <a' c''> f'' <f' a'> | % 34
  \holdAbove "4" <g_0 bes'>4\startTextSpan <c'_3 bes'>\stopTextSpan <a' c''> <g' bes'> | % 35
  <f' a'>4 <c' a'> f'' <f' a'> | % 36
  <bes g'>4 <c' g'> <c' a'> <bes g'> | % 37
  \partial 2. <f a f'>2 r4 \bar "||" % 38
  \key c \major \partial 4 g8.(\upbow g16)\staccato | % 39
  e4 <e g>8.( <e g>16)\staccato <e c'>4 <g e'>8.( <g e'>16)\staccato | % 40
  <c' a'>4 g'8(\staccato fis')\staccato <e'_4 g'^3>4 <g e'>8(\staccato <f! d'>)\staccato | % 41
  <e c'>4 <g e'>8(\staccato <c' g'>)\staccato <g' e''>4 <e' c''> | % 42
  \voiceOne b'2. f'8( e') | % 43
  \oneVoice <g d'>4 <g' f''^4>8(\staccato <g' e''^4>)\staccato <f' d''>4 \voiceOne f'8( e') | % 44
  \oneVoice <b d'>4 <b d'>8(\staccato <g e'>)\staccato <d_1 b_3 f'^2>4 <g b>8(\staccato <f a>)\staccato | % 45
  <e g>4 <d b>8(\staccato <e c'>)\staccato <f d'>4 <a f'>8(\staccato <g e'>)\staccato | % 46
  \partial 2. <e c'>2 <c g e' c''>4_"pizz." \bar "|." % 47
}

"viola-207-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  \partial 4 s4 | % 1
  s1 | % 2
  s1 | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  s1 | % 8
  r4 c\stopped_"pizz. l.h." c\stopped s | % 9
  s1 | % 10
  s1 | % 11
  s1 | % 12
  f'4( e' d') s | % 13
  s1 | % 14
  s1 | % 15
  s1 | % 16
  \partial 2. r4 <c g>\stopped_"pizz. l.h." <c g>\stopped \bar "||" % 17
  \key f \major \partial 4 s4 | % 18
  s1 | % 19
  s1 | % 20
  s1 | % 21
  s1 | % 22
  s1 | % 23
  s1 | % 24
  s1 | % 25
  s1 | % 26
  s1 | % 27
  s1 | % 28
  s1 | % 29
  s1 | % 30
  s1 | % 31
  s1 | % 32
  s1 | % 33
  s1 | % 34
  s1 | % 35
  s1 | % 36
  s1 | % 37
  \partial 2. s2. \bar "||" % 38
  \key c \major \partial 4 s4 | % 39
  s1 | % 40
  s1 | % 41
  s1 | % 42
  d'4( g' f') b_3 | % 43
  s2. g4 | % 44
  s1 | % 45
  s1 | % 46
  \partial 2. s2. \bar "|." % 47
}
