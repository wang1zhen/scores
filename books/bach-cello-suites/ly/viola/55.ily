\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 34–35 页

"viola-55" = \absolute {
  \clef alto \key c \minor \numericTimeSignature \time 2/2 \partial 2
  \voiceOne
  \oneVoice <c ees'^3 g'^1>4\f_\staccato c''\staccato | % 0
  <f' aes'>4 bes'8( g') <d' aes'>4^3^2 bes'8(^4 f'^1) | % 1
  g'4 ees'8( b) c'4 aes'8(^4 ees') | % 2
  f'4 d'8( a) b[( d')] g'4 | % 3
  <c g ees'>4(\> d'8) c'\! g'[(\p ees')] c''[( g')] | % 4
  aes'8( f') bes'( e'^2) aes'(^4 f') bes'( d') | % 5
  g'8( ees'!) aes'( d') g'( ees') bes'(_\markup \italic "cresc." g') | % 6
  c''8(^1 aes') des''( g'^3_\fing "(4") c''( aes') ees''(^3_\fing "4)" a'^0) | % 7
  d''!8(^3 bes') ees''( d'') c''( bes') aes'( g') | % 8
  <c' g' a'>4\f bes'8( g') <ees' a'>4 c''8( a') | % 9
  <d' bes'>4 c''8( a') <c' g' bes'>4 ees''8( c'') | % 10
  \voiceOne d''4\staccato g'\staccato bes'8[( a')] g'[( fis')] | % 11
  \barLength 1/2 \oneVoice <g g'>2 \bar ":|.|:" % 12
  \continueBar \partial 2 <g d' bes'>4\f\staccato\downbow g'\staccato | % 13
  \barLength 2/2 <c g e'>4 f'8( d') <bes e'>4 c''8(_\fing "(3" e'_\fing "2)") | % 14
  <aes f'>4^1^2 g'8( e') f'4 c''8(^1 f') | % 15
  <e' g'>4^4^2 aes'8( f') <c'_2 g'^2>4 c''8(^4 g') | % 16
  \voiceOne bes'8(\> aes' g' f') aes'( g' f' ees'!\!) | % 17
  \oneVoice d'8(\p^4 aes) ees'( c') d'( aes) bes'(^4 d'^0) | % 18
  ees'8(^1 g_\markup \italic "cresc.") f'( d') ees'( g) bes'(^4 ees') | % 19
  f'8( bes) g'( ees') f'( bes^1) bes'(^4 f') | % 20
  aes'8(\>^1 g'^4 f' ees'\!) <c'^4 ees'^2 aes'^1>4\mf <bes^4 ees'^3 g'^1> | % 21
  \voiceOne f'8(^1^2 ees' f' d') \oneVoice <aes ees' c''>4 <g ees' bes'> | % 22
  \voiceOne ees'8( d' ees') c' <f aes d'>4 \oneVoice <d'_3 aes'^2>\f | % 23
  \voiceOne aes'8( f'^1 g') ees'^1\downbow g'( f' ees' d') | % 24
  \oneVoice \stemUp <ees bes ees'>2 \stemNeutral <ees bes g'>4\p\downbow ees' | % 25
  <d' bes'>4 c''8( a') bes'4 \voiceOne c''8( g') | % 26
  bes'8( a'^0 g' f') \oneVoice a'(_\markup \italic "cresc." f') b'( a') | % 27
  \voiceOne c''8(^2 b') d''( b') \oneVoice c'' ees'!(\upbow d' c') | % 28
  g8( d' c'' b') ees''\f g'( aes'! f') | % 29
  d''8 f'( g' ees') c'' ees'( f' d') | % 30
  \voiceOne c''8( b' a'_0 g'_1) \oneVoice c'' ees'( f'_\markup \italic "dim." d') | % 31
  bes'!8 d'( ees' c') aes'! c'(^3 d' b) | % 32
  \stemUp <f b g'>8_(\> f') ees'_( d'\!) <ees c'>4\p\downbow \stemNeutral ees'8( c') | % 33
  \stemUp <f c' d'>4 \stemNeutral ees'8( c') \stemUp <aes? d'>4 \stemNeutral f'8( d') | % 34
  \stemUp <g ees'>4 \stemNeutral f'8( d') \stemUp <f c' ees'>4 \stemNeutral aes'8( f') | % 35
  g'4 \stemUp <ees c'>\f <f c' ees'>8_( d') g_( b) | % 36
  \barLength 1/2 <c c'>2 \bar ":|." % 37
}

"viola-55-lower" = \absolute {
  \key c \minor \numericTimeSignature \time 2/2 \partial 2
  \voiceTwo
  s2 | % 0
  s1 | % 1
  s1 | % 2
  s1 | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
  r4 bes <c' g'>8 r d' r | % 11
  \barLength 1/2 s2 | % 12
  \partial 2 s2 | % 13
  \barLength 2/2 s1 | % 14
  s1 | % 15
  s1 | % 16
  f'8 s4. s2 | % 17
  s1 | % 18
  s1 | % 19
  s1 | % 20
  s1 | % 21
  aes8 s4. s2 | % 22
  <f aes>8 s4. s2 | % 23
  ees'8_4 s4. bes8 s4. | % 24
  s1 | % 25
  s2. e'8 s | % 26
  f'8 s4. s2 | % 27
  fis'8_3 s4. s2 | % 28
  s1 | % 29
  s1 | % 30
  <g d'>8 s4. s2 | % 31
  s1 | % 32
  s1 | % 33
  s1 | % 34
  s1 | % 35
  s1 | % 36
  \barLength 1/2 s2 \bar ":|." % 37
}
