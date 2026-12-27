\version "2.24.4"

"violin-113" = \absolute {
  \clef treble \key g \major \time 4/4
  \tempo "Moderato con moto"
  \voiceOne b'2^(\mf\downbow b') | % 1
  \oneVoice b'8^(_\=1(\staccato\upbow d''\=1)\staccato fis''_\=1(\staccato g''\=1)\staccato <b' b''>2)\tenuto | % 2
  \voiceOne b'2^( b') | % 3
  \oneVoice b''8^(_\=1(\staccato fis''\=1)\staccato a''_\=1(\staccato g''\=1)\staccato <c'' e''>2)\tenuto | % 4
  \voiceOne e''2 e'' | % 5
  \oneVoice fis'8(\staccato a'\staccato b'\staccato c''\staccato <a' fis''>2)\tenuto | % 6
  \voiceOne e''2 e'' | % 7
  \oneVoice fis''8(\staccato e''\staccato d''\staccato c''\staccato <g' b'>2)\tenuto | % 8
  \voiceOne b'2 b' | % 9
  \oneVoice b'8(\staccato d''\staccato fis''\staccato g''\staccato <b' b''>2)\tenuto | % 10
  \voiceOne b'2 b' | % 11
  \oneVoice b''8(\staccato a''\staccato g''\staccato fis''\staccato <c'' e''>2)\tenuto | % 12
  \voiceOne e''2 e'' | % 13
  \oneVoice gis'8(\staccato a'\staccato c''\staccato e''\staccato <a'_0 c'''^4>2)\tenuto | % 14
  \voiceOne e''2 e'' | % 15
  \oneVoice c'''8(\staccato fis''\staccato b''\staccato a''\staccato <b' g''>2)\tenuto | % 16
  \voiceOne b'2 b' | % 17
  \oneVoice b'8(\staccato d''\staccato b'\staccato d''\staccato <fis'_3 c''^2>2)\tenuto | % 18
  \voiceOne a'2 a' | % 19
  \oneVoice d''8(\staccato a'\staccato b'\staccato c''\staccato <g' b'>2)\tenuto | % 20
  \voiceOne b'2 b' | % 21
  \oneVoice b'8(\staccato g''\staccato d''\staccato b'\staccato <fis'_3 c''^2>2)\tenuto | % 22
  \voiceOne a'2 a' | % 23
  \oneVoice fis''8(\staccato e''\staccato c''\staccato fis'\staccato^3 <b g'^3>2)\tenuto | % 24
  \voiceOne b'2 b' | % 25
  \oneVoice b'8(\staccato d''\staccato g''\staccato b'\staccato <fis'_3 c''^2>2)\tenuto | % 26
  \voiceOne a'2 a' | % 27
  \oneVoice d''8(\staccato c''\staccato b'\staccato a'\staccato <g' b'>2)\tenuto | % 28
  \voiceOne b'2 b' | % 29
  \oneVoice b'8(\staccato d''\staccato b''\staccato b'\staccato <fis' c''>2)\tenuto | % 30
  \voiceOne a'2 a' | % 31
  \oneVoice d''8(\staccato c''\staccato e'\staccato fis'\staccato <g g'>2)\tenuto \bar "|." % 32
}

"violin-113-lower" = \absolute {
  \key g \major \time 4/4
  \voiceTwo
  g'8( d' g' d') g'( d' g' d') | % 1
  s1 | % 2
  g'8( d' g' d') g'( d' g' d') | % 3
  s1 | % 4
  c''8( a' c'' a' c'' a' c'' a') | % 5
  s1 | % 6
  c''8( a' c'' a' c'' a' c'' a') | % 7
  s1 | % 8
  g'8( d' g' d' g' d' g' d') | % 9
  s1 | % 10
  g'8( d' g' d' g' d' g' d') | % 11
  s1 | % 12
  c''8( a' c'' a' c'' a' c'' a') | % 13
  s1 | % 14
  c''8( a' c'' a' c'' a' c'' a') | % 15
  s1 | % 16
  g'8( d' g' d' g' d' g' d') | % 17
  s1 | % 18
  fis'8(_2 d' fis' d' fis' d' fis' d') | % 19
  s1 | % 20
  g'8( d' g' d' g' d' g' d') | % 21
  s1 | % 22
  fis'8(_2 d' fis' d' fis' d' fis' d') | % 23
  s1 | % 24
  g'8( d' g' d' g' d' g' d') | % 25
  s1 | % 26
  fis'8(_2 d' fis' d' fis' d' fis' d') | % 27
  s1 | % 28
  g'8( d' g' d' g' d' g' d') | % 29
  s1 | % 30
  fis'8( d' fis' d' fis' d' fis' d') | % 31
  s1 \bar "|." % 32
}
