\version "2.24.4"

"violin-117" = \absolute {
  \clef treble \key d \major \time 4/4
  \tempo "Allegro moderato"
  \voiceOne a'1\p | % 1
  b'1 | % 2
  cis''8( a' cis'' a' cis'' a' cis'' a') | % 3
  d''1 | % 4
  e''1 | % 5
  fis''1 | % 6
  g''1 | % 7
  fis''1 | % 8
  e''1 | % 9
  fis''8( g'' fis'' g'' fis'' g'' fis'' b'') | % 10
  e''8( fis'' e'' fis'' e'' fis'' e'' a'') | % 11
  g''1^2 | % 12
  fis''1 | % 13
  a''8( fis'' g'' fis'' g'' fis'' g'' fis'') | % 14
  g''8(^2 e'' fis'' e'' fis'' e'' fis'' e'') | % 15
  g''1^2 | % 16
  fis''1 | % 17
  a''8( fis'' g'' fis'' g'' fis'' g'' fis'') | % 18
  g''8(^2 e'' fis'' e'' fis'' e'' fis'' e'') | % 19
  g''1^2 | % 20
  fis''1 | % 21
  a'1 | % 22
  b'1 | % 23
  cis''8( a' cis'' a' cis'' a' cis'' a') | % 24
  d''1 | % 25
  fis'8( a' fis' a' fis' a' fis' a') | % 26
  g'8( e' g' e' g' e' g' e') | % 27
  fis'8( d' fis' d' fis' d' fis' d') | % 28
  e'1 | % 29
  fis'8( a' fis' a' fis' a' fis' a') | % 30
  a'8( d'' a' d'' a' d'' a' d'') | % 31
  b'1 | % 32
  e''1^4 | % 33
  fis''2 d'' | % 34
  e''2 cis'' | % 35
  d''8( a' d'' fis'') \oneVoice <fis' d''>2 \bar "|." % 36
}

"violin-117-lower" = \absolute {
  \key d \major \time 4/4
  \voiceTwo
  fis'8( d' fis' d' fis' d' fis' d') | % 1
  g'8( d' g' d' g' d' g' d') | % 2
  e'1 | % 3
  fis'8( d' fis' d' fis' d' fis' d') | % 4
  cis''8( a' cis'' a' cis'' a' cis'' a') | % 5
  d''8( a' d'' a' d'' a' d'' a') | % 6
  b'8( d'' b' d'' b' d'' b' d'') | % 7
  a'8( d'' a' d'' a' d'' a' d'') | % 8
  a'8( cis'' a' cis'' a' cis'' b' cis'') | % 9
  d''1 | % 10
  cis''1 | % 11
  cis''8(_3 a' cis'' a' cis'' a' cis'' a') | % 12
  d''8( a' d'' a' d'' a' d'' a') | % 13
  d''1 | % 14
  cis''1_3 | % 15
  cis''8(_3 a' b' a' cis'' a' b' a') | % 16
  d''8( a' d'' a' d'' a' d'' a') | % 17
  d''1 | % 18
  cis''1_3 | % 19
  cis''8(_3 a' b' a' cis'' a' b' a') | % 20
  d''8( a' d'' a' d'' a' d'' a') | % 21
  fis'8( d' fis' d' fis' d' fis' d') | % 22
  g'8( d' g' d' g' d' g' d') | % 23
  e'1 | % 24
  fis'8( d' fis' d' fis' d' fis' d') | % 25
  a1 | % 26
  b1 | % 27
  a1 | % 28
  cis'8( a cis' a cis' a b a) | % 29
  a1 | % 30
  fis'1 | % 31
  g'8( e' g' e' g' e' g' e') | % 32
  g'8( e' g' e' g' e' g' e') | % 33
  d''8( cis'' d'' a') fis'( eis' fis' d') | % 34
  g'8( fis' g' e') e'(_1 dis'_1 e'_1 a'_4) | % 35
  fis'4. a'8 s2 \bar "|." % 36
}
