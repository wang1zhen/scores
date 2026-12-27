\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 44 页

"viola-65" = \absolute {
  \clef alto \key g \major \numericTimeSignature \time 4/4 \partial 2
  \voiceOne
  \oneVoice <g d' b'>4\downbow\f b' | % 0
  \stemUp <c g e' b'>4 \stemNeutral a'8\tenuto^4( g'\tenuto) \voiceOne a'( b' \stemDown c''4) \stemUp | % 1
  g'8( fis' e' d') <c a fis' d''>4 \stemDown d'' \stemUp | % 2
  d''4 \stemDown e''8( d'') \stemUp c''( b' a' b') | % 3
  c''8( b'^4 a' g') b'4 \stemDown b' | % 4
  \oneVoice \stemUp <c g e' b'>4 \stemNeutral a'8\tenuto^4( g'\tenuto) \voiceOne a'( b' \stemDown c''4) | % 5
  \oneVoice \stemNeutral g'8( fis' e' d') <b g'>4\mf g' | % 6
  <b g'>4 fis'8( g') \voiceOne fis'( e') \stemDown a'4\upbow | % 7
  \barLength 2/4 \oneVoice \stemUp <d a fis'>2 \bar ":|.|:" % 8
  \continueBar \partial 2 \voiceOne d''4^2\downbow \stemDown d'' | % 9
  \barLength 4/4 \stemUp d''4 e''8 d'' c''^2( b') \stemDown e''4 | % 10
  \oneVoice \stemNeutral <a e' d''>8\upbow\>( c'' b' a')\! d'^2\downbow\mp c''( b' a') | % 11
  \hold "1" c'8\startTextSpan gis'^2( a'^2 c'') d'^2( b'^3) e'^3( gis'\stopTextSpan) | % 12
  a8^1\< e'( a'^0 b')\! <a e' c''>4\mf <g! e' c''> | % 13
  fis8( a) d'^0( e' fis'_\markup \italic "dim." g' a' b') | % 14
  <g d' c''>8( b' a'^0 g'^2) fis'( g' \holdAbove "3" a'\startTextSpan) e'^4\upbow | % 15
  dis'8( a'^3\stopTextSpan) e'^4( g'^2) a^1( fis') b^3( dis'^1) | % 16
  <e_2 b e'^1>2 \stemUp <e b g'>4\downbow\mp <d! b g'> | % 17
  <cis^1 a^2 g'^4>4 \stemNeutral fis'8^3 e'^2 fis'^2( g') a'4 | % 18
  \voiceOne g'8( fis' e' d') \oneVoice e'( fis') g'( fis') | % 19
  a'8(_\markup \italic "cresc." g') b'( a') c''( b') d''4 | % 20
  \grace { b'8^( } <d' a'>2) <g d' b'>4\downbow\f b' | % 21
  \stemUp <c g e' b'>4 \stemNeutral a'8\tenuto^4( g'\tenuto) \voiceOne a'( b' \stemDown c''4) \stemUp | % 22
  g'8( fis' e' d') <c a fis' d''>4 d'' | % 23
  d''4 e''8( d'') c''( b' a' b') | % 24
  c''8( b' a' g') \oneVoice \stemNeutral <e g e' b'>4 b' | % 25
  \stemUp <c g e' b'>8^( d'' c'') b' \stemNeutral a'^4( g' fis' e') | % 26
  <a fis'>8( e''\downbow d'' c'') b'\upbow( a' g' fis') | % 27
  e'8( d') <b g' d''>4 \voiceOne b'( a'8) g'^2 | % 28
  \barLength 2/4 \oneVoice \stemUp <g b g'>2 \bar ":|." % 29
}

"viola-65-lower" = \absolute {
  \key g \major \numericTimeSignature \time 4/4 \partial 2
  \voiceTwo
  s2 | % 0
  s2 <c' e'>8 s s4 | % 1
  a4 r s2 | % 2
  <b g'>4 s d' r | % 3
  <g d'>8\> s s s\! <g d'>4\f s | % 4
  s2 <c' e'>8 s s4 | % 5
  s1 | % 6
  s2 a4 s | % 7
  \barLength 2/4 s2 | % 8
  \partial 2 <b fis'>4_1\f s | % 9
  \barLength 4/4 <e b gis'>4 s e'8_1 s s4 | % 10
  s1 | % 11
  s1 | % 12
  s1 | % 13
  s1 | % 14
  s1 | % 15
  s1 | % 16
  s1 | % 17
  s1 | % 18
  <d a>8 s s4 s2 | % 19
  s1 | % 20
  s1 | % 21
  s2 <c' e'>8 s s4 | % 22
  a4 r s2 | % 23
  <b g'>4 r d' r | % 24
  <g d'>8 s s4 s2 | % 25
  s1 | % 26
  s1 | % 27
  s2 d'4. s8 | % 28
  \barLength 2/4 s2 \bar ":|." % 29
}
