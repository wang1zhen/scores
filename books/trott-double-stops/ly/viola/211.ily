\version "2.24.4"

"viola-211" = \absolute {
  \clef alto \key c \major \time 4/4
  \tempo "Allegretto"
  <c' e'>8(\mf <d' f'>) <c' e'>( <d' f'>) <c' e'>4 <e' c''> | % 1
  <f' c''>4( <d' b'>) <d' b'>2 | % 2
  <b d'>8( <c' e'>) <b d'>( <c' e'>) <b d'>4 <f' a'> | % 3
  <e' a'>4( <g g'>) <e'_4 g'^3>2 | % 4
  <g g'>8( <a a'>) <g g'>( <a a'>) <g g'>4 <g' e''> | % 5
  \voiceOne e''4( d'') \oneVoice <f'! d''>2 | % 6
  <g f'>8( <g g'>) <g f'>( <g g'>) <g f'>4 <f' d''> | % 7
  \voiceOne d''4( c'') \oneVoice <e' c''>2 | % 8
  <g g'>8( <a a'>) <g g'>( <a a'>) <g g'>4 <c' e'> | % 9
  \voiceOne g'4( f')^1 \oneVoice <b d'>2 | % 10
  <g f'>8( <g g'>) <g f'>( <g g'>) <d' f'>4 <b_3 f'^2> | % 11
  <f' a'>4( <ees' a'>) <g e'!>2 | % 12
  <g g'>8( <a a'>) <g g'>( <a a'>) <g g'>4 <g' e''> | % 13
  <e' c''>4(\tenuto <g' e''>)\tenuto <d' f''^4>2 | % 14
  <f' a'>8( <f' b'>) <f' a'>( <aes aes'>) <g g'>4 <c' e'> | % 15
  <b_3 f'^2>4( <f_4 b>) <e_2 c'^3>2 | % 16
  <b d'>8( <c' e'>) <b d'>( <c' e'>) <b d'>4 <d' b'> | % 17
  <b d'>8( <c' e'>) <b d'>( <g b>) <fis_4 c'^3>2 | % 18
  <d c'>8( <d d'>) <d c'>( <d d'>) <d c'>4 <c' a'> | % 19
  <d c'>8( <d d'>) <d c'>( <d bes>) <g b!>2 | % 20
  <b d'>8( <c' e'>) <b d'>( <c' e'>) <b d'>4 <d' b'> | % 21
  <c' e'>8( <d' fis'>) <c' e'>( <d' fis'>) <c' e'>4 <e' e''> | % 22
  <d' fis'>8( <d' g'>) <d' fis'>( <d' g'>) <c' a'>4 <d' b'> | % 23
  \voiceOne c''8(^3 d''^4) c''( bes'^1) \oneVoice <d' b'!^1>4 <b g'> | % 24
  <b d'>8( <c' e'>) <b d'>( <c' e'>) <b d'>4 <d' b'> | % 25
  <b d'>8( <c' e'>) <b d'>( <g b>) <fis_4 c'^3>2 | % 26
  \voiceOne c'8( d') c'( d') \oneVoice <d c'>4 <c' a'> | % 27
  \voiceOne c'8( d') \oneVoice <d c'>( <fis a>) <g b>2 | % 28
  <b d'>8( <c' e'>) <b d'>( <c' e'>) <b d'>4 <d' b'> | % 29
  <c' e'>8( <d' fis'>) <c' e'>( <d' fis'>) <c' e'>4 <e' e''> | % 30
  <a fis'>8( <b g'>) <a fis'>( <b g'>) <c' a'>4 <d' b'> | % 31
  <b g'>4 <a f'!> <g e'> <f! d'> | % 32
  <g_4 c' e'>8( <d' f'>) <c' e'>( <d' f'>) <c' e'>4 <e' c''> | % 33
  <f' c''>4( <d' b'>) <d' b'>2 | % 34
  <b d'>8( <c' e'>) <b d'>( <c' e'>) <b d'>4 <f' a'> | % 35
  <e' a'>4( <g g'>) <e'_4 g'^3>2 | % 36
  <g g'>8( <a a'>) <g g'>( <a a'>) <g g'>4 <g' e''> | % 37
  <f' a'>8( <g' b'>) <f' a'>( <g' b'>) <f' a'>4 <d' f''> | % 38
  <g' b'>8( <a' c''>) <g' b'>( <a' c''>) <f' d''>4 <g' e''> | % 39
  <c g>4 <e' c''> c\stopped_"pizz. l.h." r \bar "|." % 40
}

"viola-211-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  s1 | % 3
  s1 | % 4
  s1 | % 5
  fis'2 s2 | % 6
  s1 | % 7
  e'2 s2 | % 8
  s1 | % 9
  b2 s2 | % 10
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
  e'4_2 e' s2 | % 24
  s1 | % 25
  s1 | % 26
  d4 d s2 | % 27
  d4 s2. | % 28
  s1 | % 29
  s1 | % 30
  s1 | % 31
  s1 | % 32
  s1 | % 33
  s1 | % 34
  s1 | % 35
  s1 | % 36
  s1 | % 37
  s1 | % 38
  s1 | % 39
  s1 \bar "|." % 40
}
