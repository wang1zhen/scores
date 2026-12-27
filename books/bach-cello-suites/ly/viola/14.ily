\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 6 页

"viola-14" = \absolute {
  \clef alto \key g \major \numericTimeSignature \time 3/4
  \voiceOne
  \oneVoice <g d' b'>4\p \voiceOne c''4.( b'8) \oneVoice | % 1
  fis'16( a'^0 b') c''\tenuto <g d' b'>4\trill a'8(^4 g') | % 2
  d''8\flageolet f'^2 e'8.( \tuplet 3/2 { d'32^4 c' b } c'8) e' | % 3
  fis'16^3 c''(^2 b'^1 g') fis'4\trill\> e'8( d')\! | % 4
  a'16^4\p fis'( d'^4 c') b8. g16\downbow b( d' g'^1 a') | % 5
  b'16 g'( e' d') cis'8.\trill a32(^1\mf b cis'16 d' e' fis') | % 6
  g'16 cis''( d'' cis'') d'' a'^4_\markup \italic "dim." g' fis' e'( g') fis'( d') | % 7
  a16( d'^2 e') cis'!\tenuto d'4 d \bar ":|.|:" % 8
  <d a fis'>8\mf e'16( d') \voiceOne c''!4. \oneVoice b'16( a') | % 9
  <g d' b'>16 fis'( g' e') \voiceOne dis'8.\trill(^1 e'16)^1 \oneVoice fis'( g'^1 a' b') | % 10
  dis'16^2 a'(^1 b' c'') b'8\trill a'16(^2 g') fis'(^2 e') a'( fis') | % 11
  g'16( e') fis'( dis')^1 e'4^1\> e\! | % 12
  <b d'>8.(\downbow\p e'32 f') <c g e'>8.( fis'!16) g'! a'( b' c'') | % 13
  gis16\tenuto^1 d''(^3 c'' b') <a e' c''>8.( b'16)\downbow a'(^4 g'! fis' e') | % 14
  \voiceOne d'4~^0 d'16 e' fis' g' \oneVoice a'(^2 c'') b'( g') | % 15
  d'16(^2 g' a') fis'^1 g'4\downbow\> g^3\downbow\! \bar ":|." % 16
}

"viola-14-lower" = \absolute {
  \key g \major \numericTimeSignature \time 3/4
  \voiceTwo
  s4 <g e'>2 | % 1
  s2. | % 2
  s2. | % 3
  s2. | % 4
  s2. | % 5
  s2. | % 6
  s2. | % 7
  s2. | % 8
  s4 <d a fis'>4. s8 | % 9
  s4 a16 s8. s4 | % 10
  s2. | % 11
  s2. | % 12
  s2. | % 13
  s2. | % 14
  r16 b c'( a b) s8. s4 | % 15
  s2. \bar ":|." % 16
}
