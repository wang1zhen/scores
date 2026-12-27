\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 45 页

"viola-66" = \absolute {
  \clef alto \key g \major \numericTimeSignature \time 4/4 \partial 2
  \voiceOne
  \oneVoice <g d' b'>8\downbow\p a' b'4 | % 0
  d'4^0 <b d'>\staccato <c' e'>\staccato <a fis'>\staccato\upbow | % 1
  \voiceOne g'8^2( fis' g') a'^0 g'^2 a'^0 \stemDown b'4^1 | % 2
  \oneVoice \stemNeutral d'4^0 <b d'>\staccato <c' e'>\staccato <a fis'>\staccato\upbow | % 3
  \barLength 2/4 <g g'>2 \bar ":|.|:" % 4
  \continueBar \partial 2 \voiceOne d'8^0\downbow( c') d'4 | % 5
  \barLength 4/4 e'4 g' g'8( f'^1) e'^1( d') | % 6
  e'2 d'4 g'\upbow | % 7
  e'4 g' fis'8( e') fis'( g') | % 8
  <fis' a'>2 \oneVoice <g d' b'>8\downbow\f a' b'4 | % 9
  d'4^0 <b d'>\staccato <c' e'>\staccato <a fis'>\staccato\upbow | % 10
  \voiceOne g'8^2( fis' g') a'^0 g'^2 a'^0 \stemDown b'4^1 | % 11
  \oneVoice \stemNeutral d'4\staccato^0 <b d'>\staccato <c' e'>\staccato <a fis'>\staccato\upbow | % 12
  \voiceOne g'2 g'8( d' g'^1 a') | % 13
  b'8( d') c''( d') b'( d') a'( d') | % 14
  b'8^2( d') d''( d') c''( d') a'( d') | % 15
  b'8( d'^0 a'^4 g') fis'( g' a' fis') | % 16
  g'8( d' e' d') g'( d' g'^1 a') | % 17
  b'8( d') c''^3( d') b'( d') a'( d') | % 18
  b'8^2( d') d''( d') c''( d') a'( d') | % 19
  b'8( d' a'^4 g') fis'( g' a' fis') | % 20
  \oneVoice \stemUp <g d'>2 \stemNeutral <g d' b'>8\downbow\p a' b'4 | % 21
  d'4 <b d'>\staccato <c' e'>\staccato <a fis'>\staccato\upbow | % 22
  \voiceOne g'8^2( fis' g') a'^0 g'^2 a'^0 \stemDown b'4^1 | % 23
  \oneVoice \stemNeutral d'4 <b d'>\staccato <c' e'>\staccato <a fis'>\staccato\upbow | % 24
  \barLength 2/4 <g g'>2_\markup \italic "D.C. Gavotta I" \bar ":|." % 25
}

"viola-66-lower" = \absolute {
  \key g \major \numericTimeSignature \time 4/4 \partial 2
  \voiceTwo
  s2 | % 0
  s1 | % 1
  g8 s s4 <g_3 b_1>8 s s4 | % 2
  s1 | % 3
  \barLength 2/4 s2 | % 4
  \partial 2 b4\mf g | % 5
  \barLength 4/4 c'4 g b g | % 6
  c'4_( g) b g_\markup \italic "cresc." | % 7
  c'4 b a g | % 8
  g2 s | % 9
  s1 | % 10
  g8 s s4 <g_3 b_1>8 s s4 | % 11
  s1 | % 12
  g2 g\mf | % 13
  g4 g g g | % 14
  g4 g g g | % 15
  g2 g | % 16
  g2 g\pp | % 17
  g4 g g g | % 18
  g4 g g g | % 19
  g2 g | % 20
  s1 | % 21
  s1 | % 22
  g8 s s4 <g b>8 s s4 | % 23
  s1 | % 24
  \barLength 2/4 s2 \bar ":|." % 25
}
