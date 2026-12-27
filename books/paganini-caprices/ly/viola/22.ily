\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 55–56 页

"viola-22" = \absolute {
  \clef alto \key bes \major \numericTimeSignature \time 6/8
  \tempo "Macato"
  \clef treble <d''_3 bes''^4>4. <c''_2 a''^3> | % 1
  <d''_3 bes''^4>4. \clef alto bes_2^"C" | % 2
  <bes_2 d'^0>8\tenuto( <c' ees'>\tenuto <d'_3 f'^1>)\tenuto <ees'_3 g'^1>\tenuto( <f' a'>\tenuto <g'_3 bes'^1>)\tenuto | % 3
  <d'_4 f'^2>4\tenuto( <c' ees'>8\staccato) <bes d'^0>4 r8 | % 4
  \clef treble <d''_3 bes''>4. <c'' a''> | % 5
  <d'' bes''>4. \clef alto bes_2^"C" | % 6
  \stemDown bes8^1^"G" <bes'_4 d''^2>\tenuto(_"A" <a' c''>\tenuto <g'_3 bes'^1>\tenuto <f'_2 a'^0>\tenuto <e'_3 g'^1>)\tenuto | % 7
  <f' a'>4\tenuto( c'8\staccato^1) \stemNeutral f8^1 r8 r8 | % 8
  <d'_4 f'^2>8\tenuto(\p <c'_3 ees'^1>\tenuto <bes_2 d'^0>)\tenuto \clef treble <bes' d'''>\tenuto(^"A"_"D" <c'' ees'''>\tenuto <d'' f'''>)\tenuto | % 9
  \clef alto \stemUp <g bes>_\tenuto_(^"G C" <f aes>_\tenuto <ees g>_\tenuto) \stemNeutral \clef treble <ees' g''>\tenuto( <f' aes''>\tenuto <g' bes''>)\tenuto | % 10
  \clef alto <e'^4 g'^2>\tenuto( <d'^4 f'^2>\tenuto <c'^3 e'^1>)\tenuto \clef treble <c'' e'''>\tenuto( <d'' f'''>\tenuto <e'' g'''>)\tenuto | % 11
  \clef alto \stemUp <a^4 c'^2>_\tenuto_( <g^4 bes^2>_\tenuto <f^3 a^1>_\tenuto) \stemNeutral \clef treble <f' a''>\tenuto( <g' bes''>\tenuto <a' c'''>)\tenuto | % 12
  <bes' d'''>\tenuto(\f <c'' ees'''>\tenuto <d'' f'''>)\tenuto <ees'' g'''>\tenuto( <d'' f'''>\tenuto <cis'' e'''>)\tenuto | % 13
  <d'' f'''>4. <bes' d'''> | % 14
  \clef alto <d'^0 bes'^1>8\tenuto(\p <ees' c''>\tenuto <f' d''>)\tenuto <ees' c''>\tenuto( <d' bes'>\tenuto <c' a'>)\tenuto | % 15
  <bes^2 d'^0>4.( bes'8^3) r8 r8 | % 16
  <d'^4 f'^2>\tenuto( <c' ees'>\tenuto <bes d'>)\tenuto <bes d' bes'>\tenuto <c' ees' bes'>\tenuto <d' f' bes'>\tenuto | % 17
  \stemUp <g bes>_\tenuto_( <f aes>_\tenuto <ees g>_\tenuto) <ees g ees'>_\tenuto <f aes ees'>_\tenuto <g bes ees'>_\tenuto \stemNeutral | % 18
  <e'^4 g'^2>\tenuto( <d' f'>\tenuto <c'^3 e'^1>)\tenuto <c' e' c''>\tenuto <d'^3 f'^1 c''^1>\tenuto <e' g' c''>\tenuto | % 19
  \stemUp <a^4 c'^2>_\tenuto_( <g bes>_\tenuto <f^3 a^1>_\tenuto) <f a f'>_\tenuto <g^3 bes^1 f'^1>_\tenuto <a c' f'>_\tenuto \stemNeutral | % 20
  <bes^2 d'^0 bes'^1>\tenuto\f <c' ees' bes'>\tenuto <d' f' bes'>\tenuto <ees'^4 g'^3 bes'^1>\tenuto <d' f' bes'>\tenuto <cis'^4 e'^2 bes'^1>\tenuto | % 21
  <d' f' bes'>4. <bes d' bes'> | % 22
  <d bes>8_\tenuto_(\p <ees c'>_\tenuto <f d'>_\tenuto) <ees c'>_\tenuto_( <d bes>_\tenuto <c a>_\tenuto) | % 23
  <d bes>4. r4._\markup \italic "Fine" \bar "|." % 24
  \tempo "Minore" g16\staccato^0\f d''\staccato( c''\staccato bes'\staccato a'\staccato g'\staccato fis'\staccato ees'\staccato d'\staccato c'\staccato bes\staccato a\staccato) | % 25
  \stemUp g\staccato\trill_2_( fis\staccato g\staccato) bes\staccato d'\staccato g'\staccato \stemNeutral \clef treble bes'\staccato^1_"D" d''\staccato g''\staccato bes''\staccato a''\staccato g''\staccato | % 26
  c'''\staccato^4( a''\staccato^3 fis''\staccato) d''\staccato c''\staccato a'\staccato^1_\fing "(0)" bes''\staccato^4( g''\staccato^3 d''\staccato^1) bes'\staccato a'\staccato g'\staccato | % 27
  \stemUp fis'\staccato^1 d''\staccato a'\staccato^3 fis'\staccato d'\staccato^0 \clef alto a\staccato^2 fis\staccato^4 d\staccato^2 cis\staccato^1 d\staccato^1 e\staccato fis\staccato \stemNeutral | % 28
  g\staccato^0 d''\staccato( c''\staccato bes'\staccato a'\staccato g'\staccato fis'\staccato ees'!\staccato d'\staccato c'\staccato bes\staccato a\staccato) | % 29
  \stemUp g\staccato\trill^2_( fis\staccato g\staccato) bes\staccato d'\staccato g'\staccato \stemNeutral \clef treble bes'\staccato^1 d''\staccato g''\staccato bes''\staccato a''\staccato g''\staccato | % 30
  ees''\staccato^4(_"A" c''\staccato a'\staccato^0) \clef alto ees''\staccato^4 d''\staccato c''\staccato bes'\staccato a'\staccato g'\staccato d''\staccato d'\staccato fis'\staccato | % 31
  g'\staccato( fis'\staccato g'\staccato) d'\staccato^4 cis'\staccato^3 c'\staccato^2 b\staccato^1 bes\staccato^2 a\staccato c'\staccato bes\staccato a\staccato \bar ":|.|:" % 32
  \stemDown g^0 g' g b'^3 g d''^1_"A" g \clef treble g''^1 \clef alto g \clef treble b''^3 \clef alto g \clef treble d'''^4 \stemNeutral | % 33
  \clef alto \stemDown c'\trill^2^( b c') g''^4( ees''^2 b'^1) \stemNeutral c''\trill( b' c'') g'\staccato ees'\staccato c'\staccato | % 34
  \stemDown f^1 f'^4 f a'^2 f c''^4 f f''^3 f a''^4 f \clef treble c'''^4 \stemNeutral | % 35
  \clef alto \stemDown bes\trill^2^( a bes) f''\staccato^4( d''\staccato^3 a'\staccato^0) \stemNeutral bes'\trill( a' bes') f'\staccato d'\staccato bes\staccato | % 36
  \stemUp c aes c \onString "restez" c'\startTextSpan_1 c ees' \stemDown c aes' c c'' c ees''\stopTextSpan \stemNeutral | % 37
  \stemUp cis_1 g_0 cis bes_2 cis cis'_4 \stemDown cis e'^2 cis g'^4 cis cis''^3 \stemNeutral | % 38
  \stemDown d^\trillNatural^2^( cis d) d''\staccato\flageolet^4( a'\staccato^2 f'\staccato) \stemUp d'^\trillNatural_2_( cis' d') a\staccato_( f\staccato a\staccato) \stemNeutral | % 39
  d^\trillNatural_2_( cis d) cis\staccato_( d\staccato cis\staccato) d^\trillNatural_( cis d) cis\staccato_( d\staccato d\staccato) | % 40
  ees!\trill_2_( d ees) d\staccato_( ees\staccato d\staccato) ees\trill_( d ees) d\staccato_( ees\staccato) d | % 41
  \stemUp ees_1 g_3 ees bes ees ees' \stemDown ees g' ees bes'^4 ees ees''^3_"A" | % 42
  c''\trill^2( b' c'') aes\staccato^1^( bes'!\staccato^4 g\staccato) aes'\trill( g' aes') f\staccato^1^( g'\staccato^4 ees\staccato^1) | % 43
  \stemUp g'\trill^3_( fis' g') d\staccato^1_( g'\staccato^3 cis\staccato) g'\trill_( fis' g') d\staccato_( g'\staccato ees\staccato) | % 44
  d^\trillFlat_2_( cis d_1) g'\staccato_( d\staccato bes'\staccato_4) d\trill_2_( cis d_1) fis'\staccato d\staccato a'\staccato | % 45
  \stemDown g\trill^2^( fis g) g'^1 g^0 bes' g d'' g g''^3 g bes''^4 | % 46
  \stemUp g\trill_2_( fis g) \clef treble d''_1 g g''_1 \stemDown g bes''^1 g d'''^3 g g'''^4 | % 47
  \clef alto \stemUp g\trill_( fis g) fis\staccato_( g\staccato fis\staccato) g\trill_( fis g) fis\staccato_( g\staccato fis\staccato) \stemNeutral | % 48
  \ending "1." g\staccato^0 d''\staccato( c''\staccato bes'\staccato a'\staccato g'\staccato fis'\staccato ees'\staccato d'\staccato c'\staccato bes\staccato a\staccato) \bar ":|." % 49
  \endingStop \ending "2." g4. r4._\markup \italic "D.C. al Fine" \bar "||" \endingStop % 50
}
