\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 19 页。

"viola-11-bowings" = \absolute {
  \clef alto \key a \major \numericTimeSignature \time 4/4
  \mark \markup \small \bold "1." \tuplet 3/2 4 { e''8(^4 d'' cis''16 e'')^2 \onString "D" cis''8(\startTextSpan b' a'16 cis'')^2 e''8( d'' cis''16 a')^2 cis''8( b' a')\stopTextSpan } \bar "||"
  \mark \markup \small \bold "2." e''16(^4 d'' cis'' e'')^2 \onString "D" cis''(\startTextSpan b' a' cis'')^2 e''( d'' cis'' a')^2 cis''( b' a'8)\stopTextSpan \bar "||"
  \mark \markup \small \bold "3." e''8(^4 d''16 cis'' cis''8^4 b'16 a') e''8(^4 d''16 cis'' cis''8^4 b'16 a') \bar "||"
  \mark \markup \small \bold "4." e''16(^4 d'' cis''8 cis''16^4 b' a'8) e''16(^4 d'' cis''8 cis''16^4 b' a'8) \bar "||"
}

"viola-11" = \absolute {
  \clef alto \key a \major \numericTimeSignature \time 4/4
  \tempo "Andante"
  \tuplet 3/2 4 { e''8(^4\p_\markup \italic "dolce" d'' cis'' \onString "D" cis''^4\startTextSpan b' a' e''^4 d'' cis'' cis''^4 b' a') } | % 1
  \plainTriplets \tuplet 3/2 4 { b'8( a' gis' gis'^3 fis' e' b'^3 a' gis' gis'^3 fis' e')\stopTextSpan } | % 2
  \tuplet 3/2 4 { e''8(^4^"A" d'' cis'' \onString "D" cis''^4\startTextSpan b' a' e''^4 d'' cis'' cis''^4 b' a')\stopTextSpan } | % 3
  \tuplet 3/2 4 { b'8(^3 a' gis' gis'^3 fis' e' b'^3 a' gis' gis'^3 fis' e') } | % 4
  \tuplet 3/2 4 { e''8(^4^"A" d'' cis'' cis''^4^"D" b' a' a'^4 gis' fis' fis'^4^"G" e' d') } | % 5
  \tuplet 3/2 4 { fis''8(^3 e'' d'' d''^3 cis'' b' b'^3 a' gis' gis'^3 fis' e') } | % 6
  \tuplet 3/2 4 { gis''8(^4 fis'' e'' e''^4 d'' cis'' cis''^4 b' a' a'^4 gis' fis') } | % 7
  \tuplet 3/2 4 { a''8(^4 gis''^3 fis'' fis''^3 e'' d'' gis'' fis'' e'' e''^4 d'' cis'') } | % 8
  \tuplet 3/2 4 { fis''8(^3 e'' d'' d''^3 cis'' b' e''^4 d'' cis'' cis''^4 b' a') } | % 9
  \tuplet 3/2 4 { \onString "D" d''8(^3\startTextSpan cis'' b' b'^3 a' gis' d''^3 cis'' b' b'^3 a' gis') } | % 10
  \tuplet 3/2 4 { e''8(^4 d'' cis'' cis''^4 b' a' e''^4 d'' cis'' cis''^4 b' a') } | % 11
  \tuplet 3/2 4 { d''8(^3 cis'' b' b'^3 a' gis' d''^3 cis'' b' b'^3 a' gis') } | % 12
  \tuplet 3/2 4 { e''8(^4 d'' c'' c''^4 b' a' a'^4 g' f'\stopTextSpan f'^4^"G" e' d') } | % 13
  \tuplet 3/2 4 { d''8(^3^"A" c'' b' b'^3 a' g' g'^3 f' e' e'^3 d' c') } | % 14
  \tuplet 3/2 4 { c''8( b' a' a'^4 g' f' f'^4 e' d' d'^4 c' b) } | % 15
  \tuplet 3/2 4 { b'8(^3 a' gis'! gis'^3 fis'! e' e'' d'' c'' c''^4 b' a') } | % 16
  \tuplet 3/2 4 { b'8( a' gis' gis'^3 fis' e' e'' d'' c'' c''^4 b' a') } | % 17
  \tuplet 3/2 4 { e''8( dis'') fis''\staccato e''( dis'') fis''\staccato } e''2 | % 18
  \tuplet 3/2 4 { e''8(^4 d''! cis'' \onString "D" cis''^4\startTextSpan b' a' e''^4 d'' cis'' cis''^4 b' a') } | % 19
  \tuplet 3/2 4 { b'8( a' gis' gis'^3\stopTextSpan fis' e' b'^3 a' gis' gis'^3 fis' e') } | % 20
  \tuplet 3/2 4 { e''8( d'' cis'' \onString "D" cis''^4\startTextSpan b' a' e''^4 d'' cis'' cis''^4 b' a')\stopTextSpan } | % 21
  \tuplet 3/2 4 { b'8( a' gis' gis'^3 fis' e' b'^3 a' gis' gis'^3 fis' e') } | % 22
  \tuplet 3/2 4 { a''8(^4 gis''^3 fis'' fis''^3 e'' d'' d''^3 cis'' b' b'^3 a' gis') } | % 23
  \tuplet 3/2 4 { gis''8( fis'' e'' e''^4 d'' cis'' cis''^4 b' a' a'^4 gis' fis') } | % 24
  \tuplet 3/2 4 { fis''8(^3 e'' d'' d''^3 cis'' b' e'' d'' cis'' cis''^4 b' a') } | % 25
  \tuplet 3/2 4 { \onString "D" d''8(^3\startTextSpan cis'' b' b'^3 a' gis' e''^4 d'' cis'' cis''^4 b' a')\stopTextSpan } | % 26
  \tuplet 3/2 4 { fis''8( e'' d'' cis''^2 d'' b' } \afterGrace b'2^\trill)( { a'16 cis'' b') } | % 27
  a'4 \tuplet 3/2 4 { bes'8(^3 a' g' g'^3 f' e' e'^3 d' cis'!) } | % 28
  d'4 \tuplet 3/2 4 { f'8( e' d' d'^4^"G" c' b! b_3 a_2 gis)_1 } | % 29
  \tuplet 3/2 4 { a8( gis b a gis b a gis b a gis b } | % 30
  \tuplet 3/2 4 { a8 gis b a gis b a gis b a gis b) } | % 31
  a4 \tuplet 3/2 4 { a8(^1 cis' e' \clef treble a'^1 cis'' e'' a''^1 cis'''^3 e''')^4 } | % 32
  a'''1_4_\flageolet \bar "|." % 33
}
