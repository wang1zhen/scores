\version "2.24.4"

"viola-128" = \absolute {
  \clef alto \key c \major \time 6/8
  \tempo "Con grazia"
  <c g>4(\mf <e a>8)\staccato <c g>4( <e c'>8)\staccato | % 1
  <g d'>4( <c' e'>8)\staccato <g g'>4. | % 2
  <c g>4( <e a>8)\staccato <c g>4( <e c'>8)\staccato | % 3
  <g d'>4( <c' e'>8)\staccato <g g'>4. | % 4
  <g' e''>4( <e' c''>8)\staccato <c' g'>4( <g' e''>8)\staccato | % 5
  <e' c''>4( <c' g'>8)\staccato <g e'>4. | % 6
  <g' e''>4( <e' c''>8)\staccato <c' g'>4( <c' e'>8)\staccato | % 7
  <e' c''>4( <c' e'>8)\staccato <b_3 f'^2>4. | % 8
  <d b>4( <g_4 d'^4>8)\staccato <d b>4( <g_0 d'^0>8)\staccato | % 9
  <g e'>4( <g f'>8)\staccato <d' b'>4. | % 10
  <d b>4( <g d'>8)\staccato <d' b'>4( <d' a'>8)\staccato | % 11
  <b d'>4( <b dis'>8)\staccato <c' e'>4. | % 12
  <c g>4( <e a>8)\staccato <c g>4( <g e'>8)\staccato | % 13
  <g d'>4( <e c'>8)\staccato <c g>4. | % 14
  <c g>4( <e c'>8)\staccato <g e'>4( <c' g'>8)\staccato | % 15
  <e' c''>4( <e' b'>8)\staccato <f' a'>4. | % 16
  <d' f''>4( <f' d''>8)\staccato <f' a'>4( <d' f''>8)\staccato | % 17
  <g' e''>4( <e' c''>8)\staccato <c' g'>4( <g' e''>8)\staccato | % 18
  <f' d''>4( <f' a'>8)\staccato <f' b'>4( <f' e''>8)\staccato | % 19
  <e' c''>4. c8\stopped r r | % 20
  <d' b'>4( <f' d''>8) <d' b'>4 g8\stopped | % 21
  <e' c''>4( <g' e''>8) <e' c''>4 g8\stopped | % 22
  <d' b'>4( <f' d''>8) \voiceOne f''4( b'8) | % 23
  a'4( c''8) g'4. | % 24
  f'4( g'8) \oneVoice <c' e'>4 g8\stopped | % 25
  \voiceOne f'4. \oneVoice <c' e'>4 c8\stopped | % 26
  \voiceOne a'4( b'8) \oneVoice <e' c''>4( <c' e'>8) | % 27
  \voiceOne g'4( d'8) \oneVoice <c' e'>4 c8\stopped | % 28
  \voiceOne f'4( g'8) \oneVoice <c' e'>4 g8\stopped | % 29
  \voiceOne f'4. \oneVoice <c' e'>4 c8\stopped | % 30
  \voiceOne a'4( b'8) \oneVoice <e' c''>4( <g e'>8) | % 31
  <f' d''>4(_\markup \italic "rit." <g f'>8) <e' c''>4 c8\stopped | % 32
  <c g>4(^\markup \italic "a tempo" <e a>8)\staccato <c g>4( <e c'>8)\staccato | % 33
  <g d'>4( <c' e'>8) <g g'>4. | % 34
  <g' e''>4( <e' c''>8)\staccato <c' g'>4( <g e'>8)\staccato | % 35
  <c' g'>4( <g e'>8)\staccato <b d'>4. | % 36
  <d b>4( <g_4 d'^4>8)\staccato <d b>4( <g_0 d'^0>8)\staccato | % 37
  <g e'>4( <g f'>8)\staccato <d' b'>4. | % 38
  <f' d''>4( <d' b'>8)\staccato <b g'>4( <b d'>8)\staccato | % 39
  <g e'>4( <b_3 f'^2>8)\staccato <c' e'>4. | % 40
  <c g>4( <e a>8)\staccato <c g>4( <e c'>8)\staccato | % 41
  <g d'>4( <c' e'>8)\staccato <g g'>4. | % 42
  <g' e''>4( <e' c''>8)\staccato <c' g'>4( <g e'>8)\staccato | % 43
  <e c'>4( <e g>8)\staccato <f a>4. | % 44
  <f a>4( <a d'>8)\staccato <a e'>4( <a f'>8)\staccato | % 45
  <e' a'>4( <f' a'>8)\staccato <f' d''>4. | % 46
  <d' f''>4( <d' a'>8)\staccato <d' b'>4( <f' d''>8)\staccato_\markup \italic "rit." | % 47
  <g' e''>4( <f' d''>8)\staccato <e' c''>4 c8\stopped \bar "|." % 48
}

"viola-128-lower" = \absolute {
  \key c \major \time 6/8
  \voiceTwo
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
  s4. d'4. | % 23
  ees'4. g8\stopped\noBeam g\stopped r | % 24
  g4. s4. | % 25
  b4(_3 g8) s4. | % 26
  f'4. s4. | % 27
  b4. s4. | % 28
  g4. s4. | % 29
  b4(_3 g8) s4. | % 30
  f'4. s4. | % 31
  s2. | % 32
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
  s2. \bar "|." % 48
}
