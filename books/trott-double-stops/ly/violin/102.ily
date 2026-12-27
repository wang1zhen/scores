\version "2.24.4"

"violin-102" = \absolute {
  \clef treble \key g \major \time 3/4
  \tempo "Allegretto"
  <d' d''>4\staccato\mf\downbow <d' b'>\staccato <g g'>\staccato | % 1
  \voiceOne d'8( e' fis' g') a'( b') | % 2
  \oneVoice <d' c''>4\staccato <d' a'>\staccato <a' fis''>\staccato | % 3
  \voiceOne a''8( fis'') d''( c'' b' c'') | % 4
  \oneVoice <d' b'>4\staccato <d' d''>\staccato <g g'>\staccato | % 5
  \voiceOne a'8( b' c'' a') d''( c'') | % 6
  \oneVoice <d' b'>4\staccato <d' c''>\staccato <d' e''>\staccato | % 7
  \voiceOne d''8( e'' d'') b'( c'' a') | % 8
  \oneVoice <d' b'>4\staccato <d' d''>(\tenuto <d' d''>)\tenuto | % 9
  <d' c''>4\staccato <d' a'>(\tenuto <d' a'>)\tenuto | % 10
  <d' c''>4\staccato <a' a''>(\tenuto <a' a''>)\tenuto | % 11
  <a' fis''>4\staccato <d' d''>(\tenuto <d' d''>)\tenuto | % 12
  <d' b'>4\staccato <d' d''>(\tenuto <d' d''>)\tenuto | % 13
  <d' c''>4\staccato <a' fis''>(\tenuto <a' fis''>)\tenuto | % 14
  \voiceOne a''8( fis'') d''( c'' b' a') | % 15
  \oneVoice <g g'>2 g''4\stopped^"pizz. l.h." \bar "|." % 16
}

"violin-102-lower" = \absolute {
  \key g \major \time 3/4
  \voiceTwo
  s2. | % 1
  g2 d'4 | % 2
  s2. | % 3
  a'4 d'2 | % 4
  s2. | % 5
  d'2 d'4 | % 6
  s2. | % 7
  d'4( d'8)[ d'(] d'4) | % 8
  s2. | % 9
  s2. | % 10
  s2. | % 11
  s2. | % 12
  s2. | % 13
  s2. | % 14
  a'4 d'2 | % 15
  s2. \bar "|." % 16
}
