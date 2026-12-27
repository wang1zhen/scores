\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 12 页

"viola-26" = \absolute {
  \clef alto \key d \major \numericTimeSignature \time 3/4
  \voiceOne
  \oneVoice fis'4\trill(\p d'8 e' fis' g') | % 1
  a'4\staccato fis\staccato a'\staccato | % 2
  g8( b) e'4\staccato g'\staccato\upbow | % 3
  d'8(^4 cis' b cis') a( g)^0 | % 4
  fis8^1 d''(\flageolet^4 cis''^4 b' a' g') | % 5
  b'8( a' g' fis'^2 e' d') | % 6
  cis'8( d') g'4 fis'8( g'16 a') | % 7
  \voiceOne e'2.\trill \oneVoice \bar ":|.|:" % 8
  cis''4\mp^2^\trillParen e''8( d'' cis'' b') | % 9
  cis''4\staccato g\staccato cis''\staccato | % 10
  fis'8(^1 a') d''4\staccato fis''\staccato | % 11
  b'8( a' g' fis') g'( b') | % 12
  e'8^1 d''( cis'' b' cis'') ais'^1 | % 13
  d'8 b'(^3_\markup \italic "dim." a'! g' fis'^2 e') | % 14
  g'8( fis' e' d' cis' d') | % 15
  b8( cis' d' e' fis' g') | % 16
  a'8( g' fis'\> g' a' b')\! | % 17
  c''4\staccato\p^2 dis\staccato^1_2 c''\staccato^2_4 | % 18
  b'8( a') c''( b' a' g') | % 19
  fis'8( g') a'( fis') g'( e') | % 20
  cis'!4\trill(^2 a8^1_4 b cis' d') | % 21
  e'8( fis' g') b'^1 a'4^4 | % 22
  g'8( fis') e'(^1_4 d') e'(^4 cis') | % 23
  d'2._\markup \italic "D.C. Minuetto I" \bar ":|." % 24
}

"viola-26-lower" = \absolute {
  \key d \major \numericTimeSignature \time 3/4
  \voiceTwo
  s2. | % 1
  s2. | % 2
  s2. | % 3
  s2. | % 4
  s2. | % 5
  s2. | % 6
  s2. | % 7
  a2. | % 8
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
  s2. \bar ":|." % 24
}
