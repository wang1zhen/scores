\version "2.24.4"

"viola-127" = \absolute {
  \clef alto \key f \major \time 3/4
  \tempo "Vigoroso"
  \partial 8 \voiceOne a'8\f\upbow^4 | % 1
  a'2\downbow \oneVoice <a a'>4 | % 2
  \voiceOne a'2 \oneVoice <a a'>4 | % 3
  <g g'>2 <c c'>4 | % 4
  <a f'>2~ <a f'>8\noBeam <d' d''>\upbow | % 5
  <d' d''>2\downbow <a a'>4 | % 6
  <d' d''>2 <a a'>4 | % 7
  <g g'>2 <d' b'>4 | % 8
  <e' c''>2~ <e' c''>8\noBeam \hold "2" <e' bes'!>\upbow\startTextSpan | % 9
  <e' bes'>2\downbow <g e'>4 | % 10
  <e' bes'>2 <g e'>4\stopTextSpan | % 11
  <f' a'>2 \hold "1" <a f'>4\startTextSpan | % 12
  <f' a'>2 <a f'>4\stopTextSpan | % 13
  <e' e''>2 <d' d''>4 | % 14
  <g g'>2 <a a'>4 | % 15
  <e'_2 bes'>2 <g e'^2>4 | % 16
  <f' a'>2~ <f' a'>8\noBeam \voiceOne a'\upbow | % 17
  a'2\downbow \oneVoice <a a'>4 | % 18
  \voiceOne a'2 \oneVoice <a a'>4 | % 19
  <g g'>2 <a f'>4 | % 20
  <bes e'>2~ <bes e'>8\noBeam <d' d''>\upbow | % 21
  <d' d''>2\downbow <g e'>4 | % 22
  <d' d''>2 <g e'>4 | % 23
  <e' c''>2 <g g'>4 | % 24
  <a a'>2~ <a a'>8\noBeam <a' c''>\upbow | % 25
  <a' c''>2\downbow <a a'>4 | % 26
  <a' c''>2 <a a'>4 | % 27
  <d' bes'>2 <d' a'>4 | % 28
  <d' d''>2 <e' e''>4 | % 29
  <d' f''>2 <d' d''>4 | % 30
  <d' bes'>2 <g g'>4 | % 31
  <d d'>2_\markup \italic "cresc." <e d'>4 | % 32
  <f a f'>2~ <f a f'>8\noBeam <g e'>\p\upbow | % 33
  <g e'>2\downbow <c c'>4 | % 34
  <c c'>2 <g e'>4 | % 35
  <a f'>2 <c c'>4 | % 36
  <c c'>2 <a f'>4 | % 37
  <g g'>2 <c c'>4 | % 38
  <c c'>2\< <g g'>4 | % 39
  <a a'>2 <d' d''>4\! | % 40
  <f' c''>2~\f <f' c''>8\noBeam <g f'>\p\upbow | % 41
  <g e'>2\downbow <e' c''>4 | % 42
  <e' c''>2 <g e'>4 | % 43
  <a f'>2 <f' c''>4 | % 44
  <f' c''>2 <a f'>4 | % 45
  <g e'>2 <e' d''>4 | % 46
  <e' c''>2 <g e'>4\< | % 47
  <a f'>2 e'8( f')\! | % 48
  f''2~ f''8\noBeam \voiceOne a'\f\upbow | % 49
  a'2\downbow \oneVoice <a a'>4 | % 50
  \voiceOne a'2 \oneVoice <a a'>4 | % 51
  <g g'>2 <c c'>4 | % 52
  <a f'>2~ <a f'>8\noBeam <d' d''>\upbow | % 53
  <d' d''>2 <g e'>4 | % 54
  <d' d''>2 <g e'>4 | % 55
  <e' c''>2 <g g'>4 | % 56
  <a a'>2~ <a a'>8\noBeam <a' c''>\upbow | % 57
  <a' c''>2\downbow <a a'>4 | % 58
  <a' c''>2 <a a'>4 | % 59
  <d' bes'>2 <d' a'>4 | % 60
  <d' d''>2 <e' e''>4 | % 61
  <d' f''>2 <d' d''>4 | % 62
  <d' bes'>2 <g g'>4 | % 63
  <d d'>2 <e d'>4 | % 64
  <f a f'>2~ <f a f'>8 r \bar "|." % 65
}

"viola-127-lower" = \absolute {
  \key f \major \time 3/4
  \voiceTwo
  \partial 8 a'8_0 | % 1
  a'2 s4 | % 2
  a'2 s4 | % 3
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
  s2 s8 a' | % 17
  a'2 s4 | % 18
  a'2 s4 | % 19
  s2. | % 20
  s2. | % 21
  s2. | % 22
  s2. | % 23
  s2. | % 24
  s2. | % 25
  s2. | % 26
  s2. | % 27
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
  s2. | % 46
  s2. | % 47
  s2. | % 48
  s2 s8 a' | % 49
  a'2 s4 | % 50
  a'2 s4 | % 51
  s2. | % 52
  s2. | % 53
  s2. | % 54
  s2. | % 55
  s2. | % 56
  s2. | % 57
  s2. | % 58
  s2. | % 59
  s2. | % 60
  s2. | % 61
  s2. | % 62
  s2. | % 63
  s2. | % 64
  s2. \bar "|." % 65
}
