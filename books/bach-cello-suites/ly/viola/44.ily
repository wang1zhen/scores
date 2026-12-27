\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 25 页

"viola-44" = \absolute {
  \clef alto \key ees \major \numericTimeSignature \time 3/4
  \voiceOne
  \voiceOne bes'4\upbow\p( c'' des'') | % 1
  des''!8.( bes'16) \oneVoice c''4\=1(~ c''16 bes' aes' g'\=1) | % 2
  \voiceOne f'4( g' aes') | % 3
  aes'8.^3( f'16) \oneVoice g'8.( bes'16) ees'4^1\=1(~ | % 4
  \voiceOne ees'8. c'16^2\=1) \oneVoice d'8.( f'16) aes'4\=1(~ | % 5
  \voiceOne aes'8.\arpeggio f'16^2\=1) \oneVoice g'8._\markup \italic "cresc."( bes'16) des''!4\=1(~ | % 6
  \voiceOne des''8. bes'16\=1) \oneVoice c''8.( e''16_2) g''4 | % 7
  \voiceOne bes'4^1\mf( a'8.[\>) g'16\upbow f'8.( ees'!16]) | % 8
  \oneVoice <d'! bes'>8.[\!\p( d''16^1) f''8.( a'16]^0) bes'4^1\=1(~ | % 9
  \voiceOne bes'8. d''16^1\=1) g''8.( a'16^0) bes'4^1~ | % 10
  bes'8 a'16^0_\tenuto g'^2_\tenuto \oneVoice f'8\tenuto( ees'\tenuto^4) d'( ees'16 c') | % 11
  bes2.\trill \bar ":|.|:" % 12
  \voiceOne f'4\upbow\p( g' aes'!) | % 13
  \oneVoice <b aes'>8._2( f'16) g'4\=1(~ g'16\< f' ees' d'\=1) | % 14
  <c' g' ees''>4\downbow\!\mp <aes! f' d''>^2^3_1 <a fis' c''> | % 15
  <g d' c''>8.( a'16) b'8._\markup \italic "cresc."( d''16) g'8.( f'?16) | % 16
  <bes! e'>4^1_2\mf <aes! f'>^2_1 <g g'> | % 17
  <f c' aes'>8.^3( f'16) d'8.( b'16^2) <ees' c''>4\=1(_(^2_1~ | % 18
  <f' c''>8.)^1_1 d''16\=1) \voiceOne d''4.\trill^2( c''8) | % 19
  \oneVoice c''8. g'16\downbow ees'8._\markup \italic "cresc." g'16^3 c'8.^3( bes!16) | % 20
  \voiceOne c''4\f d''^2( \oneVoice ees'') | % 21
  <bes f' ees''>8.^1^1^3( c''16) d''8. f''16\downbow aes'!4_\markup \italic "dim."~ | % 22
  \voiceOne aes'8.\arpeggio( f'16) \oneVoice g'8.( bes'16) \voiceOne ees'4\upbow^2^1~ | % 23
  ees'8. c'16^1 \oneVoice d'8.\> f'16 bes8.^2\upbow( aes!16) | % 24
  <g ees'>8.\!\p( g'16^1) bes'8.( d'16^0) ees'4^1\=1(~ | % 25
  <aes ees'>8. g'16^1\=1) c''8.( d'16^0) ees'4^1\=1(~ | % 26
  <bes ees'>8. aes'16\=1)_\markup \italic "cresc." g'8.( f'16) ees'8 f'16( d') | % 27
  <c' ees'>8( g'16 bes') ees''8( bes'16 g') ees'4\=1(~ | % 28
  \voiceOne ees'8.\< ges'16\=1) \oneVoice c''8. f'16\downbow ees''4~ | % 29
  \voiceOne ees''8\downbow\!\f\arpeggio s8 \oneVoice d''8.\tenuto^1 f''16\downbow bes'4^1~ | % 30
  \voiceOne bes'8\downbow\arpeggio aes'16_\tenuto g'_\tenuto f'8\tenuto ees'\tenuto \oneVoice bes\tenuto^\fing "(1)"( ees'16 d') | % 31
  ees16\downbow^1_\markup \italic "poco rit."( g bes d') ees'( g' bes' d''\>) ees''4^3\! \bar ":|." % 32
}

"viola-44-lower" = \absolute {
  \key ees \major \numericTimeSignature \time 3/4
  \voiceTwo
  ees'2. | % 1
  <aes ees'>8 s8 s2 | % 2
  bes2. | % 3
  <ees bes>8_1 s8 s2 | % 4
  bes8 s8 s2 | % 5
  <ees bes>8\arpeggio s8 s2 | % 6
  e'8_2 s8 s2 | % 7
  f'4_2 s2 | % 8
  s2. | % 9
  ees'8 s8 s2 | % 10
  f'8 s8 s2 | % 11
  s2. | % 12
  bes2. | % 13
  s2. | % 14
  s2. | % 15
  s2. | % 16
  s2. | % 17
  s2. | % 18
  s4 g'2 | % 19
  s2. | % 20
  <a f'>4 s2 | % 21
  s2. | % 22
  <ees bes>8\arpeggio s8 s4 <c a>4 | % 23
  bes8 s8 s2 | % 24
  s2. | % 25
  s2. | % 26
  s2. | % 27
  s2. | % 28
  a8 s8 s2 | % 29
  <aes! f'>8[\arpeggio d''16^\tenuto c''^\tenuto] s2 | % 30
  <g ees'>8\arpeggio s8 aes8 s8 s4 | % 31
  s2. \bar ":|." % 32
}
