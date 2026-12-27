\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 11 页

"viola-24" = \absolute {
  \clef alto \key d \minor \numericTimeSignature \time 3/4
  \mergeDifferentlyDottedOn \voiceOne d'8.(\p e'16) e'4.\trill d'16_\tenuto e'_\tenuto \oneVoice | % 1
  <d_1 a f'^2>4. e'8\tenuto( d'\tenuto c'\tenuto) | % 2
  bes8\mp\tenuto g'\tenuto\< f'( e'16 f')\! g'(\>^1 a' bes' d')\! | % 3
  cis'4.\trill b!8(\tenuto^4\< a\tenuto g)\tenuto\! | % 4
  \voiceOne d'8.(\mp e'16) e'4.\trill d'16 e'^1 \oneVoice | % 5
  <d a f'^2>4. d'8(_\markup \italic "cresc." e' f') | % 6
  g'8^1\downbow bes'16(\downbow a') c''( bes' a' g') d''8^4\flageolet f'^2 | % 7
  e'4.\trill\> d'8(^4 c' bes)\! | % 8
  <a f'>8\downbow\p g'16(\upbow_\markup \italic "cresc." a') <bes d' a'>4.\downbow g'16( f') | % 9
  <bes g'>8\downbow a'16(\upbow bes') <g f' bes'>4.\downbow c''16( d'') | % 10
  e'8\mf f' c( g) f'( e') | % 11
  f'4 f2\upbow \bar ":|.|:" % 12
  \voiceOne a'4\downbow\mp a'4.\trill(^0 bes'8)^1 | % 13
  c''8( bes'16 a') \oneVoice \grace { g'16( } fis'8.\trill)( ees'16) d'8 c' | % 14
  bes8( g') a fis' ees''( d'') | % 15
  \voiceOne \grace { c''16( } bes'4.)\trill a'8(\>^4 g' f'!)\! \oneVoice | % 16
  e'!8\p\< bes(\> a)\! f'( g' a') | % 17
  d'8^0\< aes(\> g)\! ees'(\< f' g')\! | % 18
  cis'8^1 bes' a'( g'16^3 f') e'!8(^1 f'16 d') | % 19
  cis'8(\> e'16 a') a8.\! g'16\downbow f'8( e') | % 20
  \voiceOne d'8( e'16 f') f'4. e'16 d' | % 21
  e'8( f'16 g') <bes g'>4.\upbow a'16_2 bes'_3 \oneVoice | % 22
  <f_3 a_1 d' a'^0>8\f cis''16( d'') \voiceOne d'16( e' f' g') f'8\trill e'16 d' \oneVoice | % 23
  d'4(^2\> d16)\mp a( b cis' d' e' f' g') | % 24
  \voiceOne a'16( b'_\markup \italic "cresc." c'' b') c''4.^2 b'16\tenuto a'\tenuto \oneVoice | % 25
  <g d' b'>16( cis'' d'' cis'') <gis'_3 d''^2>4. e''16\tenuto f''\tenuto | % 26
  d''16(\f cis''^2 d'') f'\upbow a8( e') d''( cis'') | % 27
  d''4 d2\downbow \bar ":|." % 28
}

"viola-24-lower" = \absolute {
  \key d \minor \numericTimeSignature \time 3/4
  \voiceTwo
  d'8 s8 a4. s8 | % 1
  s2. | % 2
  s2. | % 3
  s2. | % 4
  <f_3 a>8 s8 a4. s8 | % 5
  s2. | % 6
  s2. | % 7
  s2. | % 8
  s2. | % 9
  s2. | % 10
  s2. | % 11
  s4 s4\> s4\! | % 12
  f'8( ees') ees'4. s8 | % 13
  d'8 s8 s2 | % 14
  s2. | % 15
  <g d'>4. s4. | % 16
  s2. | % 17
  s2. | % 18
  s2. | % 19
  s2. | % 20
  bes8 r8 g4. s8 | % 21
  g8 s8 cis4. s8 | % 22
  s4 r8 g8 a8 r8 | % 23
  s2. | % 24
  f'4 fis'4._3 s8 | % 25
  s2. | % 26
  s2. | % 27
  s4 s4\> s4\! \bar ":|." % 28
}
