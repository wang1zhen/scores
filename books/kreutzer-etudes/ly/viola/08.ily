\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 13–14 页。

"viola-08-bowings" = \absolute {
  \clef alto \key a \major \numericTimeSignature \time 6/8
  \mark \markup \small \bold "1." a16\tenuto cis'\tenuto e'\tenuto a'\tenuto cis''\tenuto e''\tenuto d''\tenuto b'\tenuto gis'\tenuto e'\tenuto d'\tenuto b\tenuto \bar "||"
  \mark \markup \small \bold "2." a16( cis' e' a' cis'' e'') d''( b' gis' e' d' b) \bar "||"
  \mark \markup \small \bold "3." a16( cis' e' a') cis''\staccato e''\staccato d''( b' gis' e') d'\staccato b\staccato \bar "||"
  \mark \markup \small \bold "4." a16( cis' e') a'\staccato( cis''\staccato e''\staccato) d''( b' gis') e'\staccato( d'\staccato b\staccato) \bar "||"
  \mark \markup \small \bold "5." a16^".." cis'^".." e'^".." a'^".." cis''^".." e''^".." d''^".." b'^".." gis'^".." e'^".." d'^".." b^".." \bar "||"
  \mark \markup \small \bold "6." a16^"..." cis'^"..." e'^"..." a'^"..." cis''^"..." e''^"..." d''^"..." b'^"..." gis'^"..." e'^"..." d'^"..." b^"..." \bar "||"
  \mark \markup \small \bold "7." a16. cis'32 e'16. a'32 cis''16. e''32 d''16. b'32 gis'16. e'32 d'16. b32 \bar "||"
  \mark \markup \small \bold "8." a32 cis'16. e'32 a'16. cis''32 e''16. d''32 b'16. gis'32 e'16. d'32 b16. \bar "||"
}

"viola-08" = \absolute {
  \clef alto \key a \major \numericTimeSignature \time 6/8
  \tempo "Allegro non troppo"
  a16\f cis' e' a'^0 cis'' e'' d'' b' gis' e' d'^0_4 b | % 1
  a16 cis' e' a' cis'' e'' d'' b' gis' e' d' b | % 2
  a16 cis' e' a'^4 cis' e' a'^1 cis'' e' a' cis'' e'' | % 3
  a''16 gis'' fis'' e'' d'' cis'' b' \hold "1" a'\startTextSpan cis'' e''^4 cis'' a'\stopTextSpan | % 4
  e16^2 gis^4 b e' gis' b' a'^4 fis' dis'^4 b a fis | % 5
  e16 gis^4 b e' gis' b' a' fis' dis'^4 b a fis | % 6
  e16 gis^4 b e' gis' b' d'' cis'' e'' d'' cis'' b' | % 7
  a'16^4 gis' cis'' b' a' gis' fis' e' b' gis' e' d'^0 | % 8
  cis'16 e' a'^0 cis'' e'' cis' d' fis' a'^0 d''^1 fis'' e'' | % 9
  d''16 d'^0 gis'^3 b' d'' b cis' e' gis' cis'' e'' d'' | % 10
  cis''16 cis' fis' a'^0 cis'' a b d'^0 fis' b' d'' cis'' | % 11
  b'16 b e' gis' b' d'' cis'' b' a' e'' cis'' a' | % 12
  gis'16 e'' e' gis' fis' a'^4 gis' b' a'^0 cis'' b' d'' | % 13
  cis''16 e'' cis'' a'^4 gis' b' a'^0 e' d'^0 b cis' a | % 14
  e16 e'' e' gis' fis' a'^4 gis' b' a'^0 cis'' b' d'' | % 15
  cis''16 e'' cis'' a'^4 gis' b' a'^0 e' d'^0 b cis' a | % 16
  e16 gis^4 b e' gis' b' e'' b' gis' e' b gis^4 | % 17
  e16 a cis' e' a'^0 cis'' e'' cis'' a'^0 e' cis' a | % 18
  e16 gis^4 b e' gis' b' e'' b' gis' e' b gis^4 | % 19
  e16 a c' e' a'^0 c'' e'' c'' a' e' c' a | % 20
  e16 e' gis' b' e'' d'' c'' e'' b' e'' a' g' | % 21
  f'16 a'^4 e' a' d'^0 c' b d'_4 a d' g_0 f | % 22
  e16 g_4 c e g_0 c' b d'^4 g b d'^0 f' | % 23
  e'16 g' c' e' g' c'' b' d'' g' b' d''^1 f'' | % 24
  e''16 c' e' g' c'' e'' g'' b^2 d'^0 g' b' d'' | % 25
  c''16 a c' e' a'^0 c'' e'' g b e' g' b' | % 26
  a'16 f\accent a c' f' a' c'' c' e' g'^1 c'' e'' | % 27
  g''16 g' f'^1 f'' e'^1 e'' d'' b' c'' g' e' c' | % 28
  g16 g'^2 f' f'' e'^1 e'' d'' b' c'' g' e' c' | % 29
  g16 b d' g'^1 b' d'' g'' g' b' d'' g'' f'' | % 30
  e''16 c' e' g' c'' e'' g'' e'' c'' g' e' c' | % 31
  b16^2 b d'^0 gis'! \hold "1" b'\startTextSpan d'' f''^4 d''^3 b'\stopTextSpan gis' d' b | % 32
  a16 a c' e' a'^0 c'' e'' c'' a'^0 e' c' a | % 33
  f16 a c' a f a e a c' a f dis | % 34
  e16 e'' gis' b' a' c'' b' d''! c'' a' f' dis'' | % 35
  e'16 e'' gis' b' a' c'' b' d''! c'' a' f' dis'' | % 36
  e'16 e'' b' gis' e' b' gis' e' b gis' e' b | % 37
  gis16^\fing "(4)"_1 b_2 e fis! gis_4 a b cis'! d'! b gis_4 e | % 38
  a16 cis' e' a' cis'' e'' d'' b' gis' e' d' b | % 39
  a16 cis' e' a'^0 cis'' e'' d'' b' gis' e' d'^4 b | % 40
  a16 cis' e' a'^4 cis' e' a'^0 cis'' e' a' cis'' e'' | % 41
  d16 fis a d'_4 fis a d'^0 fis' a d' fis' a'^4 | % 42
  b16^1 dis' fis' b' dis' fis' b' dis'' fis' b' dis'' fis'' | % 43
  e16 gis b e' gis b e' gis' b e' gis' b' | % 44
  d''16^3 b' gis' e' e'' d'' cis'' a'^0 e' cis' a cis'' | % 45
  d''16 b' gis' e' e'' d'' cis'' a'^0 e' cis' a cis'' | % 46
  d''16 b' gis' d'^0 b d'' e'' cis'' a'^0 e' cis' e'' | % 47
  d'16 fis' a'^0 \hold "1" d''^1\startTextSpan fis'' a''^4 e''^2 cis''^4\stopTextSpan a' cis'' b' gis' | % 48
  a'16^0 e''^4 d'' fis' e' cis'' b' d'^0 cis'^2^\fing "(3" a' gis' b | % 49
  a16^1_3 fis' e' gis^\fing "4)" fis d' e_2 cis' b d cis_1 e_2 | % 50
  d16 a'^4 fis' d' cis' b e' cis' a d' b gis_1 | % 51
  a16^1 cis' e' a'^0 cis''^3 e'' a'' e'' cis'' a'^0 e'^1 cis' | % 52
  a16 cis' e' a'^0 cis''^3 e'' a'' e'' cis'' a'^0 e'^1 cis' | % 53
  a16 cis' e' a' cis' e' a'^1 cis'' e' \hold "1" a'\startTextSpan cis'' e''^4 | % 54
  a'16 cis'' e' a' cis'' e''^1\stopTextSpan \clef treble a''^1 cis''' e'' a'' cis''' e'''^4 | % 55
  a'''2.\flageolet^4 \bar "|." % 56
}
