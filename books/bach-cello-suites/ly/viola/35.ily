\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 18 页

"viola-35" = \absolute {
  \clef alto \key c \major \numericTimeSignature \time 2/2 \partial 4
  \voiceOne
  \oneVoice e'8\downbow\mf f' | % 0
  g'4 c'8 b c'4\staccato( c''\staccato) | % 1
  <g d' b'>4 a'8\> b' g'4\! d'8\mp e' | % 2
  f'4 b8^2 a^1 b4\staccato^2( g'\staccato^3) | % 3
  \voiceOne f'8^2( e'\> d' e') \oneVoice c'4\! c''8\upbow\mf( b') | % 4
  a'8( b' c'') g' fis'( b' c'') e' | % 5
  d'8( b' c'') c' b d' fis' a' | % 6
  d''4\tenuto b'8 g' d'4\staccato( fis'\staccato) | % 7
  \barLength 3/4 g'4\> d'( g\staccato) \bar ":|.|:" % 8
  \continueBar \partial 4 b'8\downbow\mf c'' | % 9
  \barLength 2/2 d''4 b'8 g' f'!4\staccato( b'\staccato) | % 10
  e'8( g' c'') d'' e''4\tenuto c''8 gis' | % 11
  a'4 f'8 a' d' c''\upbow( b' a') | % 12
  e'8\downbow\> a'\upbow( gis' fis'\!) e'4 b'8\upbow\mp( e') | % 13
  c''8_\markup \italic "cresc." a'( gis' a') b'\accent( e') c''\accent( e') | % 14
  d''8 b'( a' b') c''\accent( e') d''\accent( d') | % 15
  c'8\f e''( b' c'') e'4 a'8( gis') | % 16
  a'4\> e' a\! a'8\downbow\mf b'\upbow | % 17
  c''4 fis'8^3 e'^1 fis'4^2 d'\downbow^0 | % 18
  g8\upbow( d' c'') a'\downbow b'4\upbow g'8\downbow f'! | % 19
  e'8( g' c'') e'_\markup \italic "dim." d' f''^4( e''^3_\fing "(4)" c'') | % 20
  d''8^2\>( c'' b' a'\!) g'4 b'8^1\downbow\f c''\upbow | % 21
  d''8\accent( b') g' a' b'\accent( g') d'^0 e'^1 | % 22
  f'8\accent_\markup \italic "poco dim."( d') b c' d'\accent( b) g f' | % 23
  e'8\mf( c' g) g' e'( c' g_\markup \italic "cresc.") c'' | % 24
  g'8( e') f'( d') e'( c' g) e' | % 25
  d'8\f( e' f') c' b( e' f') a | % 26
  g8( e' f') f e g b d' | % 27
  g'4\tenuto e'8 c' g4\staccato( b\staccato) | % 28
  \barLength 3/4 <c c'>2. \bar ":|." % 29
}

"viola-35-lower" = \absolute {
  \key c \major \numericTimeSignature \time 2/2 \partial 4
  \voiceTwo
  s4 | % 0
  s1 | % 1
  s1 | % 2
  s1 | % 3
  <c g>8 s s4 s2 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  \barLength 3/4 s2. | % 8
  \partial 4 s4 | % 9
  \barLength 2/2 s1 | % 10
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
  s1 | % 24
  s1 | % 25
  s1 | % 26
  s1 | % 27
  s1 | % 28
  \barLength 3/4 s2. \bar ":|." % 29
}
