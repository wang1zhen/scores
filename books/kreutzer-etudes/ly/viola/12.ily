\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 20 页。

"viola-12" = \absolute {
  \clef alto \key d \minor \numericTimeSignature \time 4/4
  \tempo "Allegro Moderato"
  d16( f) a d'_0 f' a d'^0 f' a'^4 d' f' a'^0 d'' f' a' d''^1 | % 1
  f''16 a' d'' \hold "1" f''\startTextSpan \clef treble a''^4 d''\stopTextSpan \hold "1" f''^1\startTextSpan a''^3 d'''2^4\stopTextSpan | % 2
  \clef alto g16(^0 bes) d'^0 g'^1 bes' d' g' bes' d'' g' bes' d'' g'' bes' d'' g''^1 | % 3
  \clef treble bes''16 d'' \hold "1" g''\startTextSpan bes'' d''' g''\stopTextSpan bes''^1 d'''^3 g'''2 | % 4
  \clef alto c16( e) g c'_1 e' g c'^1 e' g'_\fing "(4)" c' e' g' c'' e' g' \hold "1" c''\startTextSpan | % 5
  e''16 g'^2 c'' e'' g''^4 c''\stopTextSpan e'' g'' \clef treble c'''2^4 | % 6
  \clef alto f16(_2 a) c' f' a' c' f' a' c''_\fing "(4)" f' a' c'' f'' a' c'' f''^1 | % 7
  a''16 c'' f'' a'' \clef treble c''' f'' \hold "1" a''^1\startTextSpan c''' f'''2\stopTextSpan^4 | % 8
  \clef alto a16(^1^"G" cis') e' a'^1 cis'' e' a' cis'' e''_\fing "(4)" a' cis''^3 e'' a'' cis'' e'' a''^1 | % 9
  \clef treble cis'''16 e'' \hold "1" a''\startTextSpan cis''' e'''^4 a''\stopTextSpan cis'''^1 e'''^2 a'''2^4\flageolet | % 10
  \clef alto d16( f) a d'_0 f' a d'^0 f' a'^4 d' f' a'^0 d'' f' a' d''^1 | % 11
  f''16 a'^2 \hold "1" d''\startTextSpan f'' \clef treble a''^4 d''\stopTextSpan \hold "1" f''^1\startTextSpan a'' d'''2\stopTextSpan^4 | % 12
  \clef alto gis16(^1^"G" b) d'^0 gis' b' d' gis' b' d''( b') gis'^4 e' f' d' b^3 gis | % 13
  a16\staccato_1 a( cis') e' a'^4_\fing "(1)" a'^0 cis'' e'' a''2^4\flageolet | % 14
  cis16( e) a cis' e' a cis' e' a' cis' e' a'^1 cis'' e' a' cis'' | % 15
  e''16_\fing "(4" a' cis''^3_\fing "1)" e'' a'' cis'' e'' a''^2 \clef treble cis'''2^4 | % 16
  \clef alto d16( f) a d'_0 f' a d'^0 f' a'^4 d' f' a'^0 d'' f' a' d''^1 | % 17
  f''16 a'^2 \hold "1" d''\startTextSpan f'' a''^4 d''\stopTextSpan f''^1 a'' \clef treble d'''2 | % 18
  \clef alto e16(_2 g) cis'_4 e' g' cis'^4 e'^1 g' cis'' e' g' cis'' e'' g'_\fing "(2" \hold "1" cis''\startTextSpan e''^1 | % 19
  g''16_4 cis''^4_3 e''^1 g''^1_\fing "1)"\stopTextSpan \clef treble cis''' e'' g'' cis''' e'''2^4\flageolet | % 20
  \clef alto f16( a) d' f' a'^4 d' f' a' d'' f' a' d''^1 f'' a' d'' f'' | % 21
  \clef treble a''16^4 d'' f'' a''^1 d''' f'' a''^1 d'''^3 f'''2 | % 22
  \clef alto g16(_4 ees) g_0 bes ees' bes ees' g' bes' ees' g' bes' ees'' g' bes' ees''^1 | % 23
  g''16 bes' \hold "1" ees''\startTextSpan g'' \clef treble bes''^4 ees''!\stopTextSpan g''^1 bes''_\fing "(2)" ees'''2 | % 24
  \clef alto gis8_1 b16 d'_0 gis' b d' gis'^1 b' d' gis'^1 b' d''^4 gis' b' d''^1 | % 25
  gis''16 b' d'' gis''^1 \clef treble b'' d'' gis''! b'' d'''2^4 | % 26
  \clef alto a8^1^"G" d'16 f' a'^4 d'^0 f' a' d'' f' a' d''^1 f'' a' d'' f'' | % 27
  \clef treble a''16^4 d'' f''_\fing "(1" a''^1 d''' f'' a''_\fing "1)" d'''^3 f'''2 | % 28
  \clef alto a8^1^"G" cis'16 e' a' cis' e' a'^1 cis'' e' a' cis'' e''^4 a' cis''^3 e'' | % 29
  a''16 cis'' e'' a''^1 \clef treble cis''' e'' a'' cis''' e'''2^4\flageolet | % 30
  \clef alto d16( d') f' a' d'' f' a' d''^1 f'' a' d'' f'' \clef treble a''^4 d'' g'' a''^1 | % 31
  d'''1\fermata \bar "|." % 32
}
