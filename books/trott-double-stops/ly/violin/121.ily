\version "2.24.4"

"violin-121" = \absolute {
  \clef treble \key bes \major \time 3/4
  \tempo "Lento"
  \voiceOne f''2.\p | % 1
  \oneVoice <d'' f''>4\tenuto <bes' f''>\tenuto <f' bes'>\tenuto | % 2
  \voiceOne f''2. | % 3
  \oneVoice <ees'' f''>4\tenuto <c'' f''>\tenuto <f' c''>\tenuto | % 4
  \voiceOne g''2. | % 5
  f''2. | % 6
  f''2. | % 7
  f''8( g'' f'' bes'' g'' e'') | % 8
  f''2. | % 9
  \oneVoice <d'' f''>4\tenuto <bes' f''>\tenuto <f' bes'>\tenuto | % 10
  \voiceOne f''2. | % 11
  \oneVoice <ees'' f''>4\tenuto <c'' f''>\tenuto <f' c''>\tenuto | % 12
  \voiceOne c''8( d'' c'' a' bes' c'') | % 13
  \oneVoice <a'_4 ees''^3>4\tenuto <a' c''>\tenuto <a' f''>\tenuto | % 14
  \voiceOne d''8( ees'' d'' a' bes' c'') | % 15
  \oneVoice <f' d''>4\tenuto <d' bes'>\tenuto <d' f'>\tenuto | % 16
  \voiceOne d''2. | % 17
  \oneVoice <f' d''>4\tenuto <d'' bes''>\tenuto <f' d''>\tenuto | % 18
  \voiceOne ees''8( d'' c'' b' c'' d'') | % 19
  \oneVoice <g' ees''>4\tenuto <ees'' g''>\tenuto <g' ees''>\tenuto | % 20
  \voiceOne f''2. | % 21
  f''2. | % 22
  f''8( g'' f'' bes'' e'' g'') | % 23
  f''2. | % 24
  bes'2. | % 25
  \oneVoice <f' bes'>4\tenuto <d'' bes''>\tenuto <d' bes'>\tenuto | % 26
  \voiceOne c''8( d'' c''^2 b'^2 c''^2 d'') | % 27
  \oneVoice <g' ees''>4\tenuto <ees' c''>\tenuto <bes' g''>\tenuto | % 28
  \voiceOne f''2. | % 29
  f''2. | % 30
  bes'2. | % 31
  \oneVoice <bes d' bes'>2. \bar "|." % 32
}

"violin-121-lower" = \absolute {
  \key bes \major \time 3/4
  \voiceTwo
  d''8( c'' bes' a' bes' c'') | % 1
  s2. | % 2
  ees''8( d'' c''_2 b'_2 c''_2 d'') | % 3
  s2. | % 4
  ees''8( d'' c'' ees'' d'' c'') | % 5
  d''8( c'' bes' d'' c'' bes') | % 6
  ees''8( a' bes' b'_2 c''_2 cis'')_2 | % 7
  d''2. | % 8
  d''8( c'' bes' a' bes' c'') | % 9
  s2. | % 10
  ees''8( d'' c''_2 b'_2 c''_2 d'') | % 11
  s2. | % 12
  a'2. | % 13
  s2. | % 14
  f'2. | % 15
  s2. | % 16
  f'8( g' f' e' f' d') | % 17
  s2. | % 18
  g'2. | % 19
  s2. | % 20
  ees''8( d'' c''_2 b'_2 c''_2 d'') | % 21
  ees''8( c'' a' c'' b'_2 c'')_2 | % 22
  d''2. | % 23
  d''8( c'' bes' d'' c'' bes') | % 24
  f'8( g' f' d' ees' e')_2 | % 25
  s2. | % 26
  ees'2. | % 27
  s2. | % 28
  ees''8( c'' a' ees'' a' bes') | % 29
  b'8(_2 c''_2 d'' c'' ees'' a') | % 30
  d'8( f'_2 e'_2 f'_2 g' f') | % 31
  s2. \bar "|." % 32
}
