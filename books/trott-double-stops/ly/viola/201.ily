\version "2.24.4"

"viola-201" = \absolute {
  \clef alto \key c \major \time 4/4
  \tempo "Marziale"
  <c' e'>4\f\downbow <c' e'>8.( <c' e'>16)\staccato <e c'>4 <c' e'> | % 1
  <g g'>4 <e' c''>8.( <e' c''>16)\staccato <g' e''>2 | % 2
  <c' e'>4\upbow <c' e'>8.(\downbow <c' e'>16)\staccato <e c'>4 <c' e'> | % 3
  <g g'>4 <e' c''>8.( <e' c''>16)\staccato <g' e''>2 | % 4
  <d' f''>4 <f' d''>8.( <f' d''>16)\staccato <d' b'>4 <g g'> | % 5
  <g' e''>4 <e' c''>8.( <e' c''>16)\staccato <g g'>4 <g e'> | % 6
  <b d'>4 <b g'>8.( <b g'>16)\staccato <d' b'>4 <d' e''> | % 7
  \voiceOne d''8( c'' b' a') g'( f' e' d') | % 8
  \oneVoice <e c'>4\downbow <c' e'>8.(\upbow <c' e'>16)\staccato <c' g'>4 <e' c''> | % 9
  <g' e''>4 <e' c''>8.( <e' c''>16)\staccato <g g'>2 | % 10
  <d b>4\upbow <b f'^1>8.(\downbow <b f'>16)\staccato <b g'>4 <d' b'> | % 11
  <d' f''>4 <f' d''>8.( <f' d''>16)\staccato <d' b'>2 | % 12
  <e' c''>4 <g g'>8.( <g g'>16)\staccato <c' e'>4 <e c'> | % 13
  <f' d''>4 <d' b'>8.( <d' b'>16)\staccato <b g'>4 <d b> | % 14
  <g' e''>4 <e' c''>8.(_\markup \italic "rit." <e' c''>16)\staccato <d' f''>4 <f a>\fermata | % 15
  <d b>4^\markup \italic "a tempo" <d g>8. <d d'>16\staccato <e c'>2\upbow | % 16
  <d b>4\downbow <g d'>8.( <g d'>16)\staccato <b_3 f'^2>4 <f' b'> | % 17
  <f' a'>4 <f' d''>8.( <f' b'>16)\staccato <e' a'>4 <g g'> | % 18
  <d b>4 <g d'>8.( <g d'>16)\staccato <b_3 f'^2>4 <f' b'> | % 19
  <f' a'>4\downbow <b_3 f'>8.\upbow <a f'>16\staccato\downbow <g e'>2\upbow | % 20
  <g' e''>4 <e' c''>8.( <e' c''>16)\staccato <g g'>4 <g e'> | % 21
  <f' d''>4 <d' b'>8.( <d' b'>16)\staccato <b g'>4 <g d'> | % 22
  <e' e''>4 <e' c''>8.(_\markup \italic "rit." <e' c''>16)\staccato <d' f''>4 <a f'>\fermata\tenuto | % 23
  <g g'>4^\markup \italic "a tempo" <g' f''>8.( <d' b'>16)\staccato <e' c''>4\fermata <c g>\stopped_"pizz. l.h." \bar "|." % 24
}

"viola-201-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  s1 | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  d'2 g | % 8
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
  s1 \bar "|." % 24
}
