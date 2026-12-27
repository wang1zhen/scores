\version "2.24.4"

"violin-109" = \absolute {
  \clef treble \key g \major \time 4/4
  \tempo "Moderato con moto"
  <g g'>2\accent\f <d' d''>\accent | % 1
  <b' g''>2.\accent \holdAbove "3" <d' d''>4\startTextSpan | % 2
  <e' e''>4 <d' d''>\stopTextSpan <e' e''> <a' fis''> | % 3
  <b' g''>2. <b g'>4\p | % 4
  <a fis'>2 <d' d''>4(\staccato <d' d''>)\staccato | % 5
  <b g'>2 <d' d''>4(\staccato <d' d''>)\staccato | % 6
  <a fis'>2 <d' d''>4(\staccato <d' d''>)\staccato | % 7
  <d''\harmonic^3>2^"harm." <g'\harmonic_3> | % 8
  <g g'>2\accent\f <d' d''>\accent | % 9
  <b' g''>2.\accent <d' d''>4 | % 10
  <e' e''>4 <d' d''> <e' e''> <fis'_3 c''^2> | % 11
  <g' b'>2. <g' b'>4\p | % 12
  <fis' a'>2 <d' d''>4(\staccato <d' d''>)\staccato | % 13
  <g' b'>2 <d' d''>4(\staccato <d' d''>)\staccato | % 14
  <fis' a'>2 <d' d''>4(\staccato <d' d''>)\staccato | % 15
  \voiceOne d''4( c'') b'( a') | % 16
  \oneVoice <b g'>2\accent\f <d' d''>\accent | % 17
  <b' g''>2.\accent <d' d''>4 | % 18
  <e' e''>4 <d' d''> <e' e''> <a' fis''> | % 19
  <b' g''>2. <b g'>4\p | % 20
  <a fis'>2 <d' d''>4(\staccato <d' d''>)\staccato | % 21
  <b g'>2 <d' d''>4(\staccato <d' d''>)\staccato | % 22
  <a fis'>2 <d' d''>4(\staccato <d' d''>)\staccato | % 23
  <d''\harmonic^3>2^"harm." <g'\harmonic_3> | % 24
  <g g'>2\accent\f <d' d''>\accent | % 25
  <b' g''>2.\accent <d'' b''>4 | % 26
  <b' g''>4 <d' d''> <d' b'> <g g'> | % 27
  <e' e''>2. <a' fis''>4\ff | % 28
  <b' g''>4 <c'' a''> <d'' b''> <b' g''> | % 29
  <c'' a''>4 <b' g''> <a' fis''> <g' e''> | % 30
  <fis' d''>4 <e' c''> <d' b'> <a fis'> | % 31
  <b g'>2 <b' g''>4\staccato r \bar "|." % 32
}

"violin-109-lower" = \absolute {
  \key g \major \time 4/4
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
  d'2 d' | % 16
  s1 | % 17
  s1 | % 18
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
  s1 \bar "|." % 32
}
