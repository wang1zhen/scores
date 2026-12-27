\version "2.24.4"

"violin-127" = \absolute {
  \clef treble \key c \major \time 3/4
  \tempo "Vigoroso"
  \partial 8 \voiceOne e''8\f\upbow^4 | % 1
  e''2\downbow \oneVoice <e' e''>4 | % 2
  \voiceOne e''2 \oneVoice <e' e''>4 | % 3
  <d' d''>2 <g g'>4 | % 4
  <e' c''>2~ <e' c''>8\noBeam <a' a''>\upbow | % 5
  <a' a''>2\downbow <e' e''>4 | % 6
  <a' a''>2 <e' e''>4 | % 7
  <d' d''>2 <a' fis''>4 | % 8
  <b' g''>2~ <b' g''>8\noBeam \hold "2" <b' f''!>\upbow\startTextSpan | % 9
  <b' f''>2\downbow <d' b'>4 | % 10
  <b' f''>2 <d' b'>4\stopTextSpan | % 11
  <c'' e''>2 \hold "1" <e' c''>4\startTextSpan | % 12
  <c'' e''>2 <e' c''>4\stopTextSpan | % 13
  <b' b''>2 <a' a''>4 | % 14
  <d' d''>2 <e' e''>4 | % 15
  <b'_2 f''>2 <d' b'^2>4 | % 16
  <c'' e''>2~ <c'' e''>8\noBeam \voiceOne e''\upbow | % 17
  e''2\downbow \oneVoice <e' e''>4 | % 18
  \voiceOne e''2 \oneVoice <e' e''>4 | % 19
  <d' d''>2 <e' c''>4 | % 20
  <f' b'>2~ <f' b'>8\noBeam <a' a''>\upbow | % 21
  <a' a''>2\downbow <d' b'>4 | % 22
  <a' a''>2 <d' b'>4 | % 23
  <b' g''>2 <d' d''>4 | % 24
  <e' e''>2~ <e' e''>8\noBeam <e'' g''>\upbow | % 25
  <e'' g''>2\downbow <e' e''>4 | % 26
  <e'' g''>2 <e' e''>4 | % 27
  <a' f''>2 <a' e''>4 | % 28
  <a' a''>2 <b' b''>4 | % 29
  <a' c'''>2 <a' a''>4 | % 30
  <a' f''>2 <d' d''>4 | % 31
  <a a'>2_\markup \italic "cresc." <b a'>4 | % 32
  <c' e' c''>2~ <c' e' c''>8\noBeam <d' b'>\p\upbow | % 33
  <d' b'>2\downbow <g g'>4 | % 34
  <g g'>2 <d' b'>4 | % 35
  <e' c''>2 <g g'>4 | % 36
  <g g'>2 <e' c''>4 | % 37
  <d' d''>2 <g g'>4 | % 38
  <g g'>2\< <d' d''>4 | % 39
  <e' e''>2 <a' a''>4\! | % 40
  <c'' g''>2~\f <c'' g''>8\noBeam <d' c''>\p\upbow | % 41
  <d' b'>2\downbow <b' g''>4 | % 42
  <b' g''>2 <d' b'>4 | % 43
  <e' c''>2 <c'' g''>4 | % 44
  <c'' g''>2 <e' c''>4 | % 45
  <d' b'>2 <b' a''>4 | % 46
  <b' g''>2 <d' b'>4\< | % 47
  <e' c''>2 b'8( c'')\! | % 48
  c'''2~ c'''8\noBeam \voiceOne e''\f\upbow | % 49
  e''2\downbow \oneVoice <e' e''>4 | % 50
  \voiceOne e''2 \oneVoice <e' e''>4 | % 51
  <d' d''>2 <g g'>4 | % 52
  <e' c''>2~ <e' c''>8\noBeam <a' a''>\upbow | % 53
  <a' a''>2 <d' b'>4 | % 54
  <a' a''>2 <d' b'>4 | % 55
  <b' g''>2 <d' d''>4 | % 56
  <e' e''>2~ <e' e''>8\noBeam <e'' g''>\upbow | % 57
  <e'' g''>2\downbow <e' e''>4 | % 58
  <e'' g''>2 <e' e''>4 | % 59
  <a' f''>2 <a' e''>4 | % 60
  <a' a''>2 <b' b''>4 | % 61
  <a' c'''>2 <a' a''>4 | % 62
  <a' f''>2 <d' d''>4 | % 63
  <a a'>2 <b a'>4 | % 64
  <c' e' c''>2~ <c' e' c''>8 r \bar "|." % 65
}

"violin-127-lower" = \absolute {
  \key c \major \time 3/4
  \voiceTwo
  \partial 8 e''8_0 | % 1
  e''2 s4 | % 2
  e''2 s4 | % 3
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
  s2 s8 e'' | % 17
  e''2 s4 | % 18
  e''2 s4 | % 19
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
  s2 s8 e'' | % 49
  e''2 s4 | % 50
  e''2 s4 | % 51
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
