\version "2.24.4"

"viola-202" = \absolute {
  \clef alto \key ees \major \time 3/4
  \tempo "Adagio"
  <c' ees'>4.(\p\downbow <g d'>8) <ees c'>4 | % 1
  <c' ees'>4.( <g d'>8) <ees c'>4 | % 2
  <d b>4.( <g d'>8) <c' ees'>4 | % 3
  <g f'>2. | % 4
  \hold "3" <b f'^2>4.(\upbow\startTextSpan <b ees'>8) <b d'>4\stopTextSpan | % 5
  \hold "3" <b f'>4.(\startTextSpan <b ees'>8) <b d'>4\stopTextSpan | % 6
  <c' ees'>4.( <b d'>8) <c' ees'>4 | % 7
  <ees c'>2. | % 8
  <ees' c''>4.( <d' b'>8) <g f'>4 | % 9
  <c' ees'>4.( <g d'>8) <ees c'>4 | % 10
  <ees' c''>4.( <d' b'>8) <g f'>4 | % 11
  <c' ees'>2 <ees c'>4 | % 12
  <d b>4.( <g d'>8) <g ees'>4 | % 13
  <b_3 f'^2>4.( <b ees'>8) <b d'>4 | % 14
  <ees c'^3>4.( <c g>8) <c' ees'>4 | % 15
  <ees c'>2 r4 | % 16
  <g f'>4.(\f\downbow <f' b'>8) <f' d''>4 | % 17
  <g f'>4.( <c' ees'>8) <b d'>4 | % 18
  <c' ees'>4.( <b d'>8) <c' ees'>4 | % 19
  <ees c'>2. | % 20
  <g f'>4.( <f' b'>8) <f' d''>4 | % 21
  <d' f''>4.( <g g'>8) <g f'>4 | % 22
  \grace { ees'16( f') } <g ees'>4.( <g d'>8) <c' ees'>4 | % 23
  <ees c'>2. | % 24
  <g' ees''>4.(\ff <f' d''>8) <ees' c''>4 | % 25
  <g' ees''>4.( <f' d''>8) <ees' c''>4 | % 26
  <d' b'>4.( <g d'>8) <g ees'>4 | % 27
  <g f'>4.( <g ees'>8) <g d'>4 | % 28
  <f' d''>4.( <ees' c''>8) <d' b'>4 | % 29
  <f' d''>4.( <ees' c''>8) <d' b'>4 | % 30
  <ees' c''>4.( <g ees'>8) <d' b'>4 | % 31
  <c g ees' c''>2 r4 | % 32
  <c' ees'>4.(\pp <g d'>8) <ees c'>4 | % 33
  <c' ees'>4.( <g d'>8) <ees c'>4 | % 34
  <d b>4.( <g d'>8) <c' ees'>4 | % 35
  <g f'>2. | % 36
  <f' d''>4.( <ees' c''>8)_\markup \italic "rit. poco a poco" <d' b'>4 | % 37
  <f' d''>4.( <ees' c''>8) <d' b'>4 | % 38
  <f' d''>4 <d' f''> <d' b'> | % 39
  <c g ees' c''>2 r4 \bar "|." % 40
}
