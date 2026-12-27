\version "2.24.4"

"violin-227" = \absolute {
  \clef treble \key g \major \time 4/4
  \tempo "Andante"
  \partial 4. d'8(\upbow g' b') | % 1
  \voiceOne d''1^(\downbow | % 2
  b'1^( | % 3
  g''1^( | % 4
  c''1^( | % 5
  a''1^( | % 6
  c'''1^(^4 | % 7
  fis''1^( | % 8
  e''1^(^4 | % 9
  d''1^( | % 10
  b'1^( | % 11
  d''1^( | % 12
  b'1^( | % 13
  c''1^( | % 14
  a''1^( | % 15
  c'''1^(^4 | % 16
  fis''1^( | % 17
  a''1^( | % 18
  \oneVoice <b' g''>2(\tenuto <g d'>)\tenuto | % 19
  \voiceOne d''1\downbow | % 20
  b'1 | % 21
  g''1 | % 22
  c''1 | % 23
  a'1 | % 24
  c''1 | % 25
  fis''1 | % 26
  a''1 | % 27
  g''1 | % 28
  d''1 | % 29
  b'1 | % 30
  d''1 | % 31
  a'1 | % 32
  c''1 | % 33
  fis''1 | % 34
  c'''1^4 | % 35
  fis''1 | % 36
  <b' g''>1 | % 37
  \barLength 5/8 \oneVoice <g d' b' g''>4^"r.h. pizz." r r8 \bar "|." % 38
}

"violin-227-lower" = \absolute {
  \key g \major \time 4/4
  \voiceTwo
  \partial 4. s4. | % 1
  r4 d'8 r d' r d') r | % 2
  r4 d'8 r d' r d') r | % 3
  r4 b'8 r b' r b') r | % 4
  r4 d'8 r d' r d') r | % 5
  r4 c''8 r c'' r c'') r | % 6
  r4 a'8 r a' r a') r | % 7
  r4 c''8 r c'' r c'') r | % 8
  r4 d'8 r d' r d') r | % 9
  r4 d'8 r d' r d') r | % 10
  r4 d'8 r d' r d') r | % 11
  r4 d'8 r d' r d') r | % 12
  r4 d'8 r d' r d') r | % 13
  r4 fis'8_3 r fis' r fis') r | % 14
  r4 c''8 r c'' r c'') r | % 15
  r4 a'8 r a' r a') r | % 16
  r4 c''8 r c'' r c'') r | % 17
  r4 c''8 r c'' r c'') r | % 18
  s1 | % 19
  r4 d'4\stopped_2 d'\stopped d'\stopped | % 20
  r4 d'4\stopped_3 d'\stopped d'\stopped | % 21
  r4 b'4\stopped_3 b'\stopped b'\stopped | % 22
  r4 d'4\stopped_3 d'\stopped d'\stopped | % 23
  r4 d'4\stopped_2 d'\stopped d'\stopped | % 24
  r4 d'4\stopped d'\stopped d'\stopped | % 25
  r4 a'4\stopped_2 a'\stopped a'\stopped | % 26
  r4 a'4\stopped_2 a'\stopped a'\stopped | % 27
  r4 b'4\stopped_4 b'\stopped b'\stopped | % 28
  r4 d'4\stopped_2 d'\stopped d'\stopped | % 29
  r4 d'4\stopped_3 d'\stopped d'\stopped | % 30
  r4 d'4\stopped_2 d'\stopped d'\stopped | % 31
  r4 d'4\stopped_2 d'\stopped d'\stopped | % 32
  r4 d'4\stopped_3 d'\stopped d'\stopped | % 33
  r4 a'4\stopped_3 a'\stopped a'\stopped | % 34
  r4 a'4\stopped_2 a'\stopped a'\stopped | % 35
  r4 a'4\stopped_2 a'\stopped a'\stopped | % 36
  r4 d'4\stopped_4 d'\stopped d'\stopped | % 37
  \barLength 5/8 s2 s8 \bar "|." % 38
}
