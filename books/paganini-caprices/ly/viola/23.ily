\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 57–58 页

"viola-23" = \absolute {
  \clef alto \key aes \major \numericTimeSignature \time 6/8 \partial 8
  \tempo "Posato"
  \voiceOne
  \oneVoice <ees'_1 ees''^4>8\downbow\f | % 0
  <aes'_1 aes''^4>4\downbow ees16_(^1\upbow f32 g aes4) <ees' ees''>8\downbow | % 1
  <aes' aes''>4\downbow ees16_1_(\upbow f32 g aes4) \clef treble \stemUp <ees'_1 ees''^4>8 \stemNeutral | % 2
  \holdAbove "" <aes'^1 aes''^4>4\tenuto(\startTextSpan <bes' bes''>8\staccato) <c'' c'''>16([ <des'' des'''>32 <des'' des'''> <bes' bes''>8 <aes' aes''>8\staccato]) | % 3
  \barLength 5/8 \slashedGrace { <g' bes''>8_( } <ees' ees''>4.\stopTextSpan) r4 \bar ":|." % 4
  \continueBar \partial 8 <ees'_1 ees''>16( <ees''_1 ees'''^4>16) | % 5
  \barLength 6/8 <ees''_1 ees'''^4>8 \plainTriplets \tuplet 10/8 4 { <ees'' ees'''>32^4\upbow([ <d'' d'''> <des'' des'''> <c''! c'''!> <ces'' ces'''> <bes' bes''> <a' a''> <aes' aes''> <g' g''> <ges' ges''>] } \numberedTriplets <f' f''>8[) \clef alto <f f'>8\downbow <ees ees'>8]\downbow | % 6
  <des des'>8\downbow[ \clef treble <des'' des'''>16( <c'' c'''>16]) \tuplet 3/2 8 { <c'' c'''>16( <bes' bes''> <a' a''>) } <bes' bes''>8[ <bes bes'>8 <bes'_1 bes''^4>16( <des''_1 des'''^4>16]) | % 7
  <des'' des'''>8 \plainTriplets \tuplet 10/8 4 { <des'' des'''>32([ <c'' c'''> <ces'' ces'''> <b' b''> <a' a''> <aes' aes''> <g' g''> <ges' ges''> <f' f''> <ees' ees''>] } \numberedTriplets <ees' ees''>8[) \clef alto <ees ees'>8\downbow <des des'>8]\downbow | % 8
  <c c'>8\downbow[ \clef treble <c'' c'''>16( <bes' bes''>16]) \tuplet 3/2 8 { <bes' bes''>16( <aes' aes''> <g' g''>) } <aes' aes''>8[ <aes aes'>8 <aes' aes''>16( <ces'' ces'''>16]) | % 9
  <ces'' ces'''>8.\accent <bes' bes''>32([ <a' a''> <aes' aes''> <g' g''> <ges' ges''> <f' f''>] <fes' fes''>8[) \clef alto <f_1 f'^4>8 \clef treble <aes'_1 aes''^4>16( <ces'' ces'''>16]) | % 10
  <ces'' ces'''>8.\accent \plainTriplets \tuplet 7/6 { <bes' bes''>32([ <a' a''> <aes' aes''> <g' g''> <ges' ges''> <f' f''> <fes' fes''>] } \numberedTriplets <ees' ees''>8[) \clef alto <ees ees'>8 \clef treble <aes' aes''>16( <ces'' ces'''>16]) | % 11
  <ces'' ces'''>8\accent <bes' bes''>32([ <a' a''> <aes' aes''> <g' g''> <ges' ges''> <f' f''> <fes' fes''> <ees' ees''>] <d'_0 d''^3>8[) \clef alto <d_1 d'^4>8\downbow \clef treble <ces''! ces'''!>16( <aes'! aes''!>16]) | % 12
  <g'! g''!>16[ \clef alto <ees_1 ees'^4>16\staccato <g_0 g'^2>\staccato <bes_1 bes'^4>16\staccato <ees'_1 ees''^4>16\staccato \clef treble <g'_1 g''^4>16\staccato] <bes'_1 bes''^4>16[\staccato <ees'' ees'''>16\staccato \clef alto <ees ees'>8\downbow] <ees'_1 ees''^4>8\downbow | % 13
  <aes' aes''>4\downbow ees16_1_(\upbow f32 g) aes4 <ees' ees''>8\downbow | % 14
  \clef treble <c''! c'''!>4\downbow \clef alto \plainTriplets \tuplet 5/4 8 { ees32_2_( f_1 g aes_1 bes } \numberedTriplets c'4^1) \clef treble <ees''_2 ees'''^4>16 r16 | % 15
  \clef alto \voiceOne <c_0 ees'^4>4( <des_1 des'^4>8) c'4\downbow bes8\trill\upbow \oneVoice | % 16
  \barLength 5/8 \stemUp <c aes aes'>4. \stemNeutral r4_\markup \italic "Fine" \bar ":|.|:" % 17
  \tempo "Minore" \continueBar \partial 8 \stemDown c'8\upbow\f \stemUp | % 18
  \barLength 7/8 <c aes f'>16[\downbow c'32_(\upbow bes aes g] f16[) <c aes aes'>\downbow] c'16[\downbow c'32_( bes aes g] f16[) <c aes f' c''>\downbow] c'32_([ b des' c'] bes[ aes g f]) | % 19
  <c g e'>16[\downbow g32_4_(\upbow f e des] c16[) <c g e' c''>\downbow] g16_4_([\upbow g32 f e des] c16[) <c g e'! g''>\downbow] e32_([ f_1 g aes_1] bes[ des'!) c'\staccato bes\staccato_2] \stemNeutral | % 20
  \barLength 6/8 \stemDown aes32^3^( g f^1) aes''\staccato^4 aes^3^( g f) aes''\staccato^4 g^2^( e^1 c^0) g''\staccato^4 aes^3^( g f^1) aes''\staccato^4 aes^3^( g f) aes''\staccato^4 g^2^( e^1 c^0) g''\staccato^4 | % 21
  \barLength 5/8 aes^3^( g f^1) aes''\staccato^4 f^3^( ees des) f''\staccato^4 f^( ees des) b'\staccato^2 \stemNeutral <c^0 g^0 e'^1 c''^2>8 r8 \bar ":|.|:" % 22
  \continueBar \partial 8 c''8\staccato_4\upbow | % 23
  \barLength 6/8 \stemDown <c'^1 a'^2 f''^3>16[ c'64^1^( bes^4 a! g f16)^1 \clef treble <ees'^2 c''^3 a''^4>16\downbow] \clef alto c'64[^1^( bes^4 a! g f16)^1] \clef treble <des'^1 bes'^2 bes''^4>16\downbow[ \clef alto f'64^2^(\upbow ees' des' c' bes16)] des''32^3\upbow^([ c''] bes'[ aes'! g' f']) | % 24
  <g ees' ees''>16[ bes64^1^( aes^4 g f] ees16)[ <des'^2 bes'^3 g''^4>] \stemUp bes64_1_([ aes_4 g f ees16)] \stemDown \clef treble <c' aes'^2 aes''^4>16[ \clef alto ees'64^1^(\upbow des'^4 c' bes aes16)^1] c''32^2\upbow^([ bes'] aes'[ g' f' ees']) \stemNeutral | % 25
  \voiceOne des'32^(_\=1( aes des' aes \oneVoice \stemDown <ees c'>16[)\=1) c''32^( bes' aes' g' f' ees']) \voiceOne des'32^(_\=1( aes des' aes \oneVoice \stemDown <ees c'>16[)\=1) c''32^( bes' aes' g' f' ees']) | % 26
  \voiceOne des'32^4^([ aes^1 des' aes] c'^3[ aes c' aes] ces'^3[ aes^1 ces' aes] \oneVoice \stemDown <ees_2 g^0>16\staccato[) bes'64^(\upbow aes' g' f'] ees'16)[ \clef treble bes''64^4^( aes'' g'' f''^1] \stemUp ees''16[) \clef alto <des! g>\downbow] | % 27
  \stemDown <c aes>16\downbow[ ees'64^(\upbow des' c' bes] aes16)[ aes'64^4^( g' f' ees'] \stemUp d'16[) <f aes>\downbow] \stemDown <ees g>\downbow[ bes'64^(\upbow aes' g' f'] ees'16)[ \clef treble bes''64^4^( aes'' g'' f''] \stemUp ees''16_1[) \clef alto <des! g>\downbow] | % 28
  \stemDown <c aes>16\downbow[ ees'64^(\upbow des' c' bes] aes16)[ aes'64^4^( g' f' ees'] \stemUp d'16[) <f aes>\downbow] \stemDown <ees g>\downbow[ bes'64^(\upbow aes' g' f'] ees'16)[ \clef treble bes''64^4^(\downbow aes'' g'' f''^1] ees''16^4)[ \clef alto bes'64^4^( aes' g' f'] | % 29
  ees'16^4)[ bes64^1^( aes^4 g f] ees16^1)[ bes'64^4^( aes' g' f'^1] ees'16^4)[ bes64^1^( aes^4 g f] e16^1)[ \clef treble bes''64^4^(\upbow aes'' g'' f''^1] e''16^4)[ \clef alto bes'64^( aes' g' f'^1] e'16^4)[ c'64^2^( bes^1 aes^4 g] | % 30
  f16)[ \clef treble c'''64^4^( bes'' aes'' g''^1] f''16^4)[ c''64^4^( bes' aes' g'^1] \clef alto f'16^4)[ c'64^3^( aes f ees] d16)[ f''64^4^(\upbow d''^3 b'^1 aes'] f'16)[ b'64^1^( aes'^4 f' d'] \stemUp b16[) b64_( aes f d!] | % 31
  \stemDown c16)[ \clef treble c''64^2^(\downbow d'' b' d''] c''16)[ e''64^2^( f'' d''! f''] e''16)[ \clef alto e64^( g e des!] c16)[ \clef treble e''!64^2^(\upbow f'' d''! f''] e''16)[ g''64^2^(\upbow aes'' f'' aes''] \stemUp g''16[) \clef alto g64_2_(\downbow bes g f] | % 32
  \stemDown e16^1)[ \clef treble g''64^2^(\upbow aes'' f'' aes''] g''16)[ bes''64^2^(\downbow c''' a'' c'''] bes''16)[ g''64^4\accent^(\upbow f'' e'' des''!] \stemUp c''[) bes' aes' g'] \clef alto \stemDown e''!^4\accent^([\downbow des''!^3 c'' bes'] aes'[ g' f'^2 e']) des''^([\upbow c'' bes' aes'] g'[ f' e'! des'!] c'[ bes aes g]) | % 33
  <a^1 f'^2 f''^4>16\downbow[ c'64^1^( bes^4 a g] f16)^1[ \clef treble <ees'^2 c''^3 a''^4>] \clef alto c'64[^1^( bes^4 a g f16)^1] \clef treble <des'_1 bes'^2 bes''^4>16[ \clef alto f'64^2^(\upbow ees' des' c'] bes16)[ des''32^(\upbow c'' ees'' des'' c'' bes']) | % 34
  aes32\staccato\downbow[ c''^( aes' f']) des'\staccato[ des''^( bes' g']) c\staccato[ bes'^4^( g'^3 e'^1]) aes^3^( g f^1) \clef treble aes''\staccato^4 \clef alto aes^( g f) \clef treble aes''\staccato^4 \clef alto g^( e c) \clef treble g''\staccato^4 | % 35
  \clef alto aes^3^( g f^1) \clef treble aes''\staccato^4 \clef alto aes^3^( g f) \clef treble aes''\staccato^4 \clef alto g^2^( e^1 c^0) \clef treble g''\staccato^4 \clef alto aes^3^( g f^1) \clef treble aes''\staccato^4 \clef alto bes^3^( aes g^1) \clef treble bes''\staccato^4 \clef alto c'^3^( bes aes^1) \clef treble c'''\staccato^4 | % 36
  \barLength 5/8 \clef alto des'^3^( c' bes^1) \clef treble des'''\staccato^4 r8 \clef alto <c g e' c''>16\upbow r16 \stemUp f4\downbow_\markup \italic "D.C. al Fine" \bar ":|." % 37
}

"viola-23-lower" = \absolute {
  \key aes \major \numericTimeSignature \time 6/8 \partial 8
  \voiceTwo
  s8 | % 0
  s2. | % 1
  s2. | % 2
  s2. | % 3
  \barLength 5/8 s2 s8 | % 4
  \partial 8 s8 | % 5
  \barLength 6/8 s2. | % 6
  s2. | % 7
  s2. | % 8
  s2. | % 9
  s2. | % 10
  s2. | % 11
  s2. | % 12
  s2. | % 13
  s2. | % 14
  s2. | % 15
  s4. ees4. | % 16
  \barLength 5/8 s2 s8 | % 17
  \partial 8 s8 | % 18
  \barLength 7/8 s2.. | % 19
  s2.. | % 20
  \barLength 6/8 s2. | % 21
  \barLength 5/8 s2 s8 | % 22
  \partial 8 s8 | % 23
  \barLength 6/8 s2. | % 24
  s2. | % 25
  f8 s4 f8 s4 | % 26
  f8_3 ees_2 d_2 s4. | % 27
  s2. | % 28
  s2. | % 29
  s2. | % 30
  s2. | % 31
  s2. | % 32
  s2. | % 33
  s2. | % 34
  s2. | % 35
  s2. | % 36
  \barLength 5/8 s2 s8 \bar ":|." % 37
}
