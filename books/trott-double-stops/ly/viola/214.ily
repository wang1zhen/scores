\version "2.24.4"

"viola-214" = \absolute {
  \clef alto \key f \major \time 3/4
  \tempo "Espressivo"
  <f' a'>4.\p\downbow <g'_3 bes'^1>8( <gis'_3 b'^1> <a'_4 c''^2>) | % 1
  <f' a'>2 <a f'>4 | % 2
  <c' e'>4. <d'_4 f'^2>8( <e'_4 g'^3> <f'_2 a'^0>) | % 3
  <e' c''>2 <e'_2 bes'^1>4 | % 4
  <g' bes'>4. <g' e''>8( <e'_3 g'^4> <f' a'>) | % 5
  <e' c''>2 bes'4 | % 6
  <e' d''>4. <d' f''>8( <d' bes'> <gis'_4 d''^3>) | % 7
  <a' c''>2 c'4 | % 8
  <f' a'>4. <g' bes'>8( <gis' b'> <a' c''>) | % 9
  <f' a'>2 <a f'>4 | % 10
  <bes g' e''>4. <g' d''^3>8( <d' bes'> <d' a'>) | % 11
  <bes g'>2 <d' f'>4 | % 12
  <g_4 bes e'>4. <e' d''>8( <e' c''> <g' bes'>) | % 13
  <f' a'>4 <a f'>2 | % 14
  <c' a'>4. <g bes'^4>8( <c' e'> <bes e'>) | % 15
  <a f'>2 <c' f'>4 | % 16
  <c' e'>2 <bes e'>4 | % 17
  <bes e' d''>2 <e' c''>4 | % 18
  <a'_3 f''^4>2_"stay in 1st pos." <f' a'>4 | % 19
  <a' c''>2 <a' d''>4 | % 20
  <e' c''>2 \voiceOne c''4 | % 21
  \oneVoice <g' e''>2 <d' bes'>4 | % 22
  <c' a'>4. \voiceOne a'8( a'^0 a') | % 23
  \oneVoice <f' a'>2 <c' f'>4 | % 24
  <c' e'>2 <bes e'>4 | % 25
  <bes g' e''>4. \voiceOne d''8(^4 c''^3 bes'^1) | % 26
  a'2 \oneVoice <ees' a'>4 | % 27
  <d' c''>4. <d' bes'>8( <bes d'> des') | % 28
  c'4( <a f'>) <f' a'> | % 29
  <c' a'>4 bes8( <bes g'>)_\markup \italic "rit." <e' c''>\tenuto bes\tenuto | % 30
  <a f'>2 c'4^\markup \italic "a tempo" | % 31
  <f' a'>4.\p <g' bes'>8( <gis' b'> <a' c''>) | % 32
  <f' a'>2 <a f'>4 | % 33
  <c' e'>4. <d' f'>8( <e'_4 g'^3> <f' a'>) | % 34
  <e' c''>2 <e'_2 bes'^1>4 | % 35
  <g' bes'>4. <g' bes'>8( <fis' a'> <g' bes'>) | % 36
  <g' e''>2 <e' d''>4 | % 37
  <e' c''>4. g'8( <f' a'> <e'_2 bes'^1>) | % 38
  <e' bes'>2 <f' a'>4 | % 39
  <f' a'>4. <g' bes'>8( <gis' b'> <a' c''>) | % 40
  <f' a'>2 <a f'>4 | % 41
  <bes g' e''>4. <g' d''>8( <d' bes'> <d' a'>) | % 42
  <bes g'>2 <d' f'>4 | % 43
  <g bes e'>4. <e' d''>8( <e' c''> <g' bes'>) | % 44
  <f' a'>4 <a f'>2 | % 45
  <c' a'>4 <g bes'^4> \voiceOne e'\tenuto | % 46
  \oneVoice <a f'>2 f4 \bar "|." % 47
}

"viola-214-lower" = \absolute {
  \key f \major \time 3/4
  \voiceTwo
  s2. | % 1
  s2. | % 2
  s2. | % 3
  s2. | % 4
  s2. | % 5
  s2. | % 6
  s2. | % 7
  s2. | % 8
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
  s2 d'8( e') | % 21
  s2. | % 22
  s4. c'8 d'_0 e' | % 23
  s2. | % 24
  s2. | % 25
  s4. e'4._2 | % 26
  f'4( e') s4 | % 27
  s2. | % 28
  s2. | % 29
  s2. | % 30
  s2. | % 31
  s2. | % 32
  s2. | % 33
  s2. | % 34
  s2. | % 35
  s2. | % 36
  s2. | % 37
  s2. | % 38
  s2. | % 39
  s2. | % 40
  s2. | % 41
  s2. | % 42
  s2. | % 43
  s2. | % 44
  s2. | % 45
  s2 c'8 bes\tenuto | % 46
  s2. \bar "|." % 47
}
