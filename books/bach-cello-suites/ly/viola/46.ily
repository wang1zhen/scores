\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 26 页

"viola-46" = \absolute {
  \clef alto \key ees \major \numericTimeSignature \time 4/4 \partial 4
  \voiceOne
  \voiceOne ees'4\staccato\upbow\mf | % 0
  ees'4\staccato f'2\tenuto( d'4^0) | % 1
  ees'8\tenuto\> f'\tenuto \slurToLower g'2 ees'4\staccato^1\!\mp | % 2
  \oneVoice aes4\staccato f'\staccato bes\staccato d'\staccato^0 | % 3
  \barLength 3/4 ees'4\staccato\> bes\staccato ees\staccato\! \bar ":|.|:" % 4
  \continueBar \partial 4 \voiceOne bes'4\staccato\f | % 5
  \barLength 4/4 bes'4\staccato c''2\tenuto( bes'4) | % 6
  \oneVoice aes'8\tenuto g'\tenuto\> aes'4 f'\! aes'\staccato\downbow^2\mf | % 7
  \voiceOne bes'4\staccato^4\upbow aes'2^2\downbow( g'4) | % 8
  \oneVoice f'8^2\> ees' d'^4 c' bes aes \voiceOne ees'4\staccato\!\p | % 9
  ees'4\staccato f'2\tenuto( d'4) | % 10
  ees'8\tenuto f'\tenuto \slurToLower g'2 ees'4\staccato | % 11
  \oneVoice aes4\staccato f'\staccato bes\staccato d'\staccato | % 12
  <ees bes ees'>2.\downbow r4_\markup \italic "D.C. Bourrée I" \bar ":|." % 13
}

"viola-46-lower" = \absolute {
  \key ees \major \numericTimeSignature \time 4/4 \partial 4
  \voiceTwo
  g4 | % 0
  aes4 s bes s | % 1
  c'4 s g s | % 2
  s1 | % 3
  \barLength 3/4 s2. | % 4
  \partial 4 ees'4 | % 5
  \barLength 4/4 aes'4 s g' s | % 6
  s1 | % 7
  d'4_3 s ees'_3 s | % 8
  s2. g4 | % 9
  aes4 s bes s | % 10
  c'4 s g s | % 11
  s1 | % 12
  s1 \bar ":|." % 13
}
