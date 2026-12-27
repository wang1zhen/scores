\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 12 页

"viola-25" = \absolute {
  \clef alto \key d \minor \numericTimeSignature \time 3/4
  \voiceOne
  \oneVoice <d' f' a'>2\f\downbow bes'4 | % 1
  \voiceOne bes'8( a')\> bes'\upbow g'\downbow \oneVoice a'4\! | % 2
  <bes d'>4\mf g' f'8 e' | % 3
  \voiceOne f'8( e' d')\< cis'_\staccato b_\staccato a_\staccato\! \oneVoice | % 4
  <d' f' a'>2\f bes'4 | % 5
  \voiceOne bes'8( a') bes'\upbow g'\downbow \oneVoice c''4\upbow | % 6
  <f' a'>4 \voiceOne <f' d''>\downbow <g' e''>\upbow | % 7
  <e' cis''>2.\downbow \bar ":|.|:" % 8
  \oneVoice <a'_2 e''^2>2\downbow d''8( e''16 f'') | % 9
  \voiceOne e''8( d'' cis''_1 e''_3) a'_0 g'_3 | % 10
  a'4( d'') cis''^2\upbow | % 11
  g''8(^4 f''_\markup \italic "dim." e'' f'') d''^3 c''! | % 12
  bes'2\mp c''4^2\upbow | % 13
  a'8(^0 g') a'\upbow f'\staccato\downbow <e' d''>4\upbow | % 14
  <f' c''>4 \oneVoice bes'8( a') g' a' | % 15
  f'8( e' f') a'\staccato g'\staccato bes'\staccato | % 16
  \voiceOne a'2\trill^0 bes'4 | % 17
  c''8( bes') c''\upbow a'\staccato\downbow \voiceTwo \afterGrace fis'4^\trill( { \stemUp e'16 fis') \stemNeutral } | % 18
  \voiceOne <g' d''^2>4\f\downbow <g' c''>\upbow \slurDown bes'8( a') \slurNeutral | % 19
  \oneVoice <g d' c''>8( bes' a' bes') g' bes' | % 20
  \voiceOne d''4(\mf cis'') d''^2 | % 21
  g'8(^2 f')_\markup \italic "dim." g' e'\staccato^1\downbow f'4 | % 22
  \oneVoice g8 g' \voiceOne e'4.\trill d'8 | % 23
  \oneVoice <d a d'>2. \bar ":|." % 24
}

"viola-25-lower" = \absolute {
  \key d \minor \numericTimeSignature \time 3/4
  \voiceTwo
  s2. | % 1
  <c' e'>8 s8 s2 | % 2
  s2. | % 3
  a8 s8 s2 | % 4
  s2. | % 5
  e'8 s8 s2 | % 6
  s4 bes g | % 7
  a2. | % 8
  s2. | % 9
  g'8 s8 s2 | % 10
  f'2 e'4 | % 11
  d'8 s8 s2 | % 12
  g'4( f') e'_1 | % 13
  f'8 s8 s4 bes4 | % 14
  a4 s2 | % 15
  s2. | % 16
  fis'2_3 r4 | % 17
  ees'8 s8 s2 | % 18
  bes4_1 c' d' | % 19
  s2. | % 20
  g'4 s4 f'!_1 | % 21
  cis'8_3 s8 s4 d'4 | % 22
  s4 a4. r8 | % 23
  s2. \bar ":|." % 24
}
