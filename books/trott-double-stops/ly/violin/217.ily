\version "2.24.4"

"violin-217" = \absolute {
  \clef treble \key bes \major \time 3/4
  \tempo "Lento"
  \voiceOne f''8(\p g'' f'' g'' f'' bes'') | % 1
  f''8( e'' g'' f'' \oneVoice <f' d''> <d' bes'>) | % 2
  \voiceOne a'8( c'' a' c'' a' c'') | % 3
  a'2. | % 4
  c''8(^2 b'^2 c''^2 d''^3 ees''^4 d'') | % 5
  f''8( e'' f''^1 fis''^1 a'' g'') | % 6
  f''2. | % 7
  a''8([ g''] \oneVoice <d'' f''>[ <cis'' e''> <g' ees''> <a'_0 f''^1>)] | % 8
  \voiceOne d''8( ees'' d'') g''( ees''^4 d'') | % 9
  c''8( d'' c'') f''( d'' c'') | % 10
  bes'8( c'' bes') ees''(^4 c'' bes') | % 11
  a'8( bes' a' d'' bes' a') | % 12
  a'8( bes' a' bes' d'' bes') | % 13
  a'8(^4 g' a' g' fis'^3 g')^3 | % 14
  d''8( c'' d'' c''^2 b'^2 c''^2) | % 15
  a''8( g'' a'' g''^2 fis''^2 g''^2) | % 16
  f''!8( bes'' f'' fis'' a'' g'') | % 17
  \oneVoice <d'' f''!>8( <ees'' g''> <d'' f''>) <cis'' e''>\tenuto <f' ees''>\tenuto <f' a' f''>\arpeggio\tenuto\upbow | % 18
  \voiceOne bes'2. | % 19
  f''8( e'' g'' f'' \oneVoice <f' d''> <d' bes'>) | % 20
  \voiceOne a'2. | % 21
  a'8( c'' a' c'' d'' ees'') | % 22
  ees''8( c'' a' c'' d'' ees'') | % 23
  a''8( g'' f'' fis'' g'' \oneVoice <g' ees''>) | % 24
  \voiceOne d''4. d'' | % 25
  d''8( ees'' d'' ees'' d'' bes') | % 26
  f''8( g'' f'' bes'' a'' g'') | % 27
  ees''8( d'' ees'' c'' d'' ees'') | % 28
  a''8 bes'' a'' g'' ees''4 | % 29
  d''8( ees'' d'') bes''(^4 c'''^4 bes'')^4 | % 30
  c''8( d'' c'') a''( bes'' a'') | % 31
  bes'8( c'' bes') g''( a'' g'') | % 32
  a'8( ees'' d'' c''^1 bes'^1 a') | % 33
  a'8( g' a' g'^3 fis'^3 g')^3 | % 34
  d''8( c'' d'' c''^2 b'^2 c'')^2 | % 35
  a''8( g'' a'' g''^2 fis''^2 g'')^2 | % 36
  f''!8( bes'' f'' fis'') a''( g'') | % 37
  \oneVoice <d'' f''!>8( <ees'' g''> <d'' f''>) <cis'' e''>( <f' ees''> <f' a'>) | % 38
  <bes d' bes'>2 r4 \bar "|." % 39
}

"violin-217-lower" = \absolute {
  \key bes \major \time 3/4
  \voiceTwo
  d''2. | % 1
  d''2 s4 | % 2
  ees'2. | % 3
  ees'8( f' ees' f' ees' f') | % 4
  ees'2. | % 5
  a'2. | % 6
  a'8( c''_2 b'_2 c''_2 d'' ees'') | % 7
  ees''4 s2 | % 8
  f'4. s4. | % 9
  a'4. s4. | % 10
  g'4. s4. | % 11
  fis'2. | % 12
  d'2. | % 13
  bes2. | % 14
  ees'2. | % 15
  bes'2. | % 16
  d''2 ees''4 | % 17
  s2. | % 18
  d'8( f' d' f' d' f') | % 19
  d''2 s4 | % 20
  ees'8( f' ees' f' ees' f') | % 21
  ees'2. | % 22
  f'2. | % 23
  ees''4. ees''4 s8 | % 24
  f'8(\tenuto bes'_4\tenuto a'_4)\tenuto g'(\tenuto f'\tenuto d')\tenuto | % 25
  f'2. | % 26
  bes'2. | % 27
  f'2. | % 28
  c''2( g'8 g')\tenuto | % 29
  f'4. d'' | % 30
  a'4. c'' | % 31
  g'4. bes' | % 32
  fis'2. | % 33
  bes2. | % 34
  ees'2. | % 35
  bes'2. | % 36
  d''2 ees''4 | % 37
  s2. | % 38
  s2. \bar "|." % 39
}
