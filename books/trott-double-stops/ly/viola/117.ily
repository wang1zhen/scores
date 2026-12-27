\version "2.24.4"

"viola-117" = \absolute {
  \clef alto \key g \major \time 4/4
  \tempo "Allegro moderato"
  \voiceOne d'1\p | % 1
  e'1 | % 2
  fis'8( d' fis' d' fis' d' fis' d') | % 3
  g'1 | % 4
  a'1 | % 5
  b'1 | % 6
  c''1 | % 7
  b'1 | % 8
  a'1 | % 9
  b'8( c'' b' c'' b' c'' b' e'') | % 10
  a'8( b' a' b' a' b' a' d'') | % 11
  c''1^2 | % 12
  b'1 | % 13
  d''8( b' c'' b' c'' b' c'' b') | % 14
  c''8(^2 a' b' a' b' a' b' a') | % 15
  c''1^2 | % 16
  b'1 | % 17
  d''8( b' c'' b' c'' b' c'' b') | % 18
  c''8(^2 a' b' a' b' a' b' a') | % 19
  c''1^2 | % 20
  b'1 | % 21
  d'1 | % 22
  e'1 | % 23
  fis'8( d' fis' d' fis' d' fis' d') | % 24
  g'1 | % 25
  b8( d' b d' b d' b d') | % 26
  c'8( a c' a c' a c' a) | % 27
  b8( g b g b g b g) | % 28
  a1 | % 29
  b8( d' b d' b d' b d') | % 30
  d'8( g' d' g' d' g' d' g') | % 31
  e'1 | % 32
  a'1^4 | % 33
  b'2 g' | % 34
  a'2 fis' | % 35
  g'8( d' g' b') \oneVoice <b g'>2 \bar "|." % 36
}

"viola-117-lower" = \absolute {
  \key g \major \time 4/4
  \voiceTwo
  b8( g b g b g b g) | % 1
  c'8( g c' g c' g c' g) | % 2
  a1 | % 3
  b8( g b g b g b g) | % 4
  fis'8( d' fis' d' fis' d' fis' d') | % 5
  g'8( d' g' d' g' d' g' d') | % 6
  e'8( g' e' g' e' g' e' g') | % 7
  d'8( g' d' g' d' g' d' g') | % 8
  d'8( fis' d' fis' d' fis' e' fis') | % 9
  g'1 | % 10
  fis'1 | % 11
  fis'8(_3 d' fis' d' fis' d' fis' d') | % 12
  g'8( d' g' d' g' d' g' d') | % 13
  g'1 | % 14
  fis'1_3 | % 15
  fis'8(_3 d' e' d' fis' d' e' d') | % 16
  g'8( d' g' d' g' d' g' d') | % 17
  g'1 | % 18
  fis'1_3 | % 19
  fis'8(_3 d' e' d' fis' d' e' d') | % 20
  g'8( d' g' d' g' d' g' d') | % 21
  b8( g b g b g b g) | % 22
  c'8( g c' g c' g c' g) | % 23
  a1 | % 24
  b8( g b g b g b g) | % 25
  d1 | % 26
  e1 | % 27
  d1 | % 28
  fis8( d fis d fis d e d) | % 29
  d1 | % 30
  b1 | % 31
  c'8( a c' a c' a c' a) | % 32
  c'8( a c' a c' a c' a) | % 33
  g'8( fis' g' d') b( ais b g) | % 34
  c'8( b c' a) a(_1 gis_1 a_1 d'_4) | % 35
  b4. d'8 s2 \bar "|." % 36
}
