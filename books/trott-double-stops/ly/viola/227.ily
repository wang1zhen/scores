\version "2.24.4"

"viola-227" = \absolute {
  \clef alto \key c \major \time 4/4
  \tempo "Andante"
  \partial 4. g8(\upbow c' e') | % 1
  \voiceOne g'1^(\downbow | % 2
  e'1^( | % 3
  c''1^( | % 4
  f'1^( | % 5
  d''1^( | % 6
  f''1^(^4 | % 7
  b'1^( | % 8
  a'1^(^4 | % 9
  g'1^( | % 10
  e'1^( | % 11
  g'1^( | % 12
  e'1^( | % 13
  f'1^( | % 14
  d''1^( | % 15
  f''1^(^4 | % 16
  b'1^( | % 17
  d''1^( | % 18
  \oneVoice <e' c''>2(\tenuto <c g>)\tenuto | % 19
  \voiceOne g'1\downbow | % 20
  e'1 | % 21
  c''1 | % 22
  f'1 | % 23
  d'1 | % 24
  f'1 | % 25
  b'1 | % 26
  d''1 | % 27
  c''1 | % 28
  g'1 | % 29
  e'1 | % 30
  g'1 | % 31
  d'1 | % 32
  f'1 | % 33
  b'1 | % 34
  f''1^4 | % 35
  b'1 | % 36
  <e' c''>1 | % 37
  \barLength 5/8 \oneVoice <c g e' c''>4^"r.h. pizz." r r8 \bar "|." % 38
}

"viola-227-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  \partial 4. s4. | % 1
  r4 g8 r g r g) r | % 2
  r4 g8 r g r g) r | % 3
  r4 e'8 r e' r e') r | % 4
  r4 g8 r g r g) r | % 5
  r4 f'8 r f' r f') r | % 6
  r4 d'8 r d' r d') r | % 7
  r4 f'8 r f' r f') r | % 8
  r4 g8 r g r g) r | % 9
  r4 g8 r g r g) r | % 10
  r4 g8 r g r g) r | % 11
  r4 g8 r g r g) r | % 12
  r4 g8 r g r g) r | % 13
  r4 b8_3 r b r b) r | % 14
  r4 f'8 r f' r f') r | % 15
  r4 d'8 r d' r d') r | % 16
  r4 f'8 r f' r f') r | % 17
  r4 f'8 r f' r f') r | % 18
  s1 | % 19
  r4 g4\stopped_2 g\stopped g\stopped | % 20
  r4 g4\stopped_3 g\stopped g\stopped | % 21
  r4 e'4\stopped_3 e'\stopped e'\stopped | % 22
  r4 g4\stopped_3 g\stopped g\stopped | % 23
  r4 g4\stopped_2 g\stopped g\stopped | % 24
  r4 g4\stopped g\stopped g\stopped | % 25
  r4 d'4\stopped_2 d'\stopped d'\stopped | % 26
  r4 d'4\stopped_2 d'\stopped d'\stopped | % 27
  r4 e'4\stopped_4 e'\stopped e'\stopped | % 28
  r4 g4\stopped_2 g\stopped g\stopped | % 29
  r4 g4\stopped_3 g\stopped g\stopped | % 30
  r4 g4\stopped_2 g\stopped g\stopped | % 31
  r4 g4\stopped_2 g\stopped g\stopped | % 32
  r4 g4\stopped_3 g\stopped g\stopped | % 33
  r4 d'4\stopped_3 d'\stopped d'\stopped | % 34
  r4 d'4\stopped_2 d'\stopped d'\stopped | % 35
  r4 d'4\stopped_2 d'\stopped d'\stopped | % 36
  r4 g4\stopped_4 g\stopped g\stopped | % 37
  \barLength 5/8 s2 s8 \bar "|." % 38
}
