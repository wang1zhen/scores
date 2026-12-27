\version "2.24.4"

% 小提琴版 王振山编订，人民音乐出版社。PDF 第 27 页。

"violin-11" = \absolute {
  \clef treble \key e \major \time 4/4
  \tempo "Andante"
  \tuplet 3/2 4 { b''8(^4_\markup \italic "dolce" a'' gis'' gis''^4 fis'' e'' b''^4^"V" a'' gis'' gis''^4^"III" fis'' e'') } | % 1
  \plainTriplets \tuplet 3/2 4 { fis''8( e'' dis'' dis''^3 cis'' b' fis''^4 e'' dis'' dis''^3 cis'' b') } | % 2
  \tuplet 3/2 4 { b''8(^"I" a'' gis'' gis''^4 fis'' e'' b''^4^"V" a'' gis'' gis''^4^"III" fis'' e'') } | % 3
  \tuplet 3/2 4 { fis''8( e'' dis'' dis''^3 cis'' b' fis''^4 e'' dis'' dis''^3 cis'' b') } | % 4
  \tuplet 3/2 4 { b''8( a'' gis'' gis''^4 fis'' e'' e''^3 dis'' cis'' cis''^4 b' a') } | % 5
  \tuplet 3/2 4 { cis'''8( b'' a'' a''^3 gis'' fis'' fis''^4 e'' dis'' dis''^3 cis'' b') } | % 6
  \tuplet 3/2 4 { dis'''8(^4 cis''' b'' b''^3 a'' gis'' gis''^4 fis'' e'' e''^3 dis'' cis'') } | % 7
  \tuplet 3/2 4 { e'''8(^4 dis''' cis''' cis'''^3 b'' a'' dis''' cis''' b'' b''^3 a'' gis'') } | % 8
  \tuplet 3/2 4 { cis'''8( b'' a'' a''^3 gis'' fis'' b'' a'' gis'' gis''^4 fis'' e'') } | % 9
  \tuplet 3/2 4 { a''8(^4 gis'' fis'' fis''^3 e'' dis'' a''^4 gis'' fis'' fis''^3 e'' dis'') } | % 10
  \tuplet 3/2 4 { b''8(^4^"V" a'' gis'' gis''^3 fis'' e'' b''^4 a'' gis'' gis''^3 fis'' e'') } | % 11
  \tuplet 3/2 4 { a''8( gis'' fis'' fis''^3 e'' dis'' a''^4 gis'' fis'' fis''^3 e'' dis'') } | % 12
  \tuplet 3/2 4 { b''8(^4^"V" a'' g'' g''^3 fis'' e'' e''^3 d'' c'' c''^3^"IV" b' a') } | % 13
  \tuplet 3/2 4 { a''8(^4^"IV" g'' fis'' fis''^3 e'' d'' d''^3 c'' b' b'^3 a' g') } | % 14
  \tuplet 3/2 4 { g''8( fis'' e'' e''^3 d'' c'' c''^4 b' a' a'_3 g' fis') } | % 15
  \tuplet 3/2 4 { fis''8( e'' dis''! dis''^3 cis''! b' b''_"I" a'' g'' g''^4_"III" fis'' e'') } | % 16
  \tuplet 3/2 4 { fis''8( e'' dis'' dis''^3 cis'' b' b''^4_"V" a'' g'' g''^4 fis'' e'') } | % 17
  \numberedTriplets \tuplet 3/2 4 { b''8( ais'') cis''' b''( ais'') cis''' } b''2 | % 18
  \plainTriplets \tuplet 3/2 4 { b''8(^4^"I" a''! gis''! gis''^4 fis'' e'' b''^4^"V" a'' gis'' gis''^4^"III" fis'' e'') } | % 19
  \tuplet 3/2 4 { fis''8( e'' dis'' dis''^3 cis'' b' fis''^4 e'' dis'' dis''^3 cis'' b') } | % 20
  \tuplet 3/2 4 { b''8( a'' gis'' gis''^4 fis'' e'' b''^4 a'' gis'' gis''^4 fis'' e'') } | % 21
  \tuplet 3/2 4 { fis''8( e'' dis'' dis''^3 cis'' b' fis''^4 e'' dis'' dis''^3 cis'' b') } | % 22
  \tuplet 3/2 4 { e'''8(^4^"IV" dis''' cis''' cis'''^3 b'' a'' a''^3 gis'' fis'' fis''^3 e'' dis'') } | % 23
  \tuplet 3/2 4 { dis'''8( cis''' b'' b''^3 a'' gis'' gis''^4 fis'' e'' e''^3 dis'' cis'') } | % 24
  \tuplet 3/2 4 { cis'''8( b'' a'' a''^3 gis'' fis'' b'' a'' gis'' gis''^4 fis'' e'') } | % 25
  \tuplet 3/2 4 { a''8(^4 gis'' fis'' fis''^3 e'' dis'' b''^4^"V" a'' gis'' gis''^4 fis'' e'') } | % 26
  \tuplet 3/2 4 { cis'''8( b'' a'' gis''^2 a'' fis'') } \afterGrace fis''2^\trill( { e''16 gis'' fis'') } | % 27
  e''4 \tuplet 3/2 4 { f''8(^4 e'' d'' d''^3 c'' b' b'^3 a' gis'!) } | % 28
  a'4 \tuplet 3/2 4 { c''8( b' a' a'_3 g' fis' fis'_4 e' dis'!) } | % 29
  \tuplet 3/2 4 { e'8( dis' fis' e' dis' fis' e' dis' fis' e' dis' fis' } | % 30
  \tuplet 3/2 4 { e'8 dis' fis' e' dis' fis' e' dis' fis' e' dis' fis') } | % 31
  e'4 \tuplet 3/2 4 { e'8(_1^"I" gis' b' e''^1 gis'' b'' \ottava 1 e'''^1 gis'''^3 b''')^4 } | % 32
  e''''1_4_\flageolet \ottava 0 \bar "|." % 33
}
