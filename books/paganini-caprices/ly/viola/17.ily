\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 45–46 页

"viola-17" = \absolute {
  \clef alto \key aes \major \numericTimeSignature \time 4/4 \partial 16
  \tempo "Sostenuto"
  \voiceOne
  \plainTriplets aes16\f^4^1 | % 0
  aes2\fermata \oneVoice r4 r8\fermata r16 <aes^3 ces'^1> | % 1
  <aes ces'!>2\fermata r4 r8\fermata r16 <aes^3 ces'!^1 d'^0> | % 2
  <aes c'! d'!>4 <aes c' d'> <aes^4 bes^1 d'^0> <f^2 bes^3 d'^0> | % 3
  \hiddenTime 65/16 <ees_2 g ees'>2\fermata \clef treble g'8\accent\upbow[ ees' bes'\accent g' ees''\accent bes' g''\accent^4 ees''^2] bes''2\fermata^4 g''16^\=1(_([^3 f''32^2 aes'' g''^3 ees''^1 d''^1 f'' ees''^2 c'') bes'_(^1 d''^3 c''^2 aes'^3 g'^2 bes'^4 aes' f' ees'^1 g'^3 f' d'!)\=1)] \afterGrace ees'2\trill\fermata_( { d'16 ees') } ees''16 r ees'''\upbow^4 r \clef alto ees2\downbow r8 \clef treble \bar "||" % 4
  \time 4/4 \barLength 1/4 \tempo "Andante" r4 \bar ".|:" % 5
  \continueBar \barLength 3/4 \tuplet 11/8 { d''!32\segno^1\downbow\accent( ees''^1 aes''^4 f''^2 ees'' des''!^4 c'' bes' aes' g'^4 f' } ees'8\staccato) \clef alto <c aes>8_\staccato_\tenuto_([ <des bes>_\staccato_\tenuto <d^1 b^3>_\staccato_\tenuto)] | % 6
  \barLength 4/4 <ees^3 c'^2>8_\accent_( <c aes>) \clef treble \tuplet 13/8 { ees''32^2_1\upbow\accent( c'''^4 bes'' aes'' g''^3 f'' ees'' des''^4 c'' bes' aes' g'^4 f' } ees'8\staccato) \clef alto <c aes>8_\staccato_\tenuto[ <des bes>_\staccato_\tenuto_( <ees c'>_\staccato_\tenuto)] | % 7
  \barLength 1/4 <c aes>4 \bar ":|." % 8
  \continueBar \barLength 3/4 \tuplet 12/8 { ees''32^4\accent\f( d''!^3 des''!^2 c''^1 ces''!^2 bes'^1 a'!^0 aes'!^4 g'^3 ges'!^2 f'^1 fes'!^2 } ees'8\staccato) <ees g>8_\staccato_\tenuto_([ <f! aes>_\staccato_\tenuto <fis a>_\staccato_\tenuto)] | % 9
  \barLength 4/4 <g bes>8^\accent_( <ees g>) \tuplet 13/8 { ees'32\accent\upbow( f' g' aes'^1 bes' c'' d''! ees'' \clef treble f'' g''^1 aes'' bes'' c''' } bes''8\staccato) \clef alto <ees g>8_\staccato_\tenuto[ <f aes>_\staccato_\tenuto_( <g bes>_\staccato_\tenuto)] | % 10
  <ees g>4_\accent \tuplet 12/8 { ees''32\accent\downbow( d''! des''! c'' ces''! bes' a'! aes'! g' ges'! f' fes'! } ees'8\staccato) <ees g>8_\staccato_\tenuto_([ <f! aes>_\staccato_\tenuto <fis a>_\staccato_\tenuto)] | % 11
  <g bes>8^\accent_( <ees g>) \tuplet 13/8 { ees'32\accent\upbow( f' g' aes'^1 bes' c'' d''! ees'' \clef treble f'' g''^1 aes'' bes'' c''' } bes''8\staccato) \clef alto <ees g>8_\staccato_\tenuto[ <f aes>_\staccato_\tenuto_( <g bes>_\staccato_\tenuto)] | % 12
  <ees g>4_\accent \tuplet 10/8 { ees''32\accent\downbow\f( d''!^3 des''!^2 c''^1 ces''!^2 bes'^1 a'!^0 aes'!^4 g'^3 ges'!^2 } f'8\staccato^2) <f a!>8_\staccato_\tenuto_([ <ges! bes>_\staccato_\tenuto <e! des'!>_\staccato_\tenuto)] | % 13
  <f c'>8_( a!) \tuplet 10/8 { ees''32\upbow( d''!^3 des''!^2 c''^1 ces''!^2 bes'^1 a'!^0 aes'!^4 g'^3 ges'!^2 } f'8\staccato^2) <f a!>8_\staccato_\tenuto[ <ges! bes>_\staccato_\tenuto <e! des'!>_\staccato_\tenuto] | % 14
  <f c'>8^\accent_( a!) \tuplet 10/8 { des''32^3\accent\p( c''^2 ces''!^1 bes'^1 a'!^0 aes'!^4 g'^3 ges'!^2 f'^1 fes'!^2 } ees'8\staccato) <ees g>8_\staccato_\tenuto_([ <fes! aes!>_\staccato_\tenuto <d! ces'!>_\staccato_\tenuto)] | % 15
  <ees bes>8^\accent_( g) \tuplet 10/8 { des''32^3\accent( c''^2 ces''!^1 bes'^1 a'!^0 aes'!^4 g'^3 ges'!^2 f'^1 fes'!^2 } ees'8\staccato) <ees g>8_\staccato_\tenuto[ <fes! aes>_\staccato_\tenuto_( <d! ces'!>_\staccato_\tenuto)] | % 16
  <ees bes>8^\accent_( g) aes'32\accent( g' ges'!^2 f'!^1 fes'!^2 ees'^1 c' aes aes'\accent g'! ges'!^2 f'!^1 fes'!^2 ees'^1 des' bes) aes'\accent( g'! ges'! f'!^1 fes'!^2 ees'^1 des' c' | % 17
  aes'32 g' ges'! f'!^1 fes'!^2 ees' d'! des'!^4) aes'^4( g'! ges'! f'!^1 fes'!^2 ees' d'! f'! \clef treble aes' bes'^1 d''!^1 f''^3 d'') aes''^3( f'' ces'''!^4 aes''^3 f''^1 d''!^1_"A" ces''!^4 aes' f'^1 d'! f'^1) \clef alto | % 18
  ees'8_\tenuto_( <ees ees'^4>_\tenuto) \tuplet 12/8 { ees''32^4\accent( d''!^3 des''!^2 c''^1 ces''!^2 bes'^1 a'!^0 aes'!^4 g'^3 ges'!^2 f'^1 fes'!^1) } ees'8_\tenuto^4_( <ees_1 ees'^4>_\tenuto) \tuplet 12/8 { g''32\accent^4( fis''!^3 f''!^2 e''!^1 ees''!^3 d''!^2 des''!^1 c''!^3 ces''!^2 bes'^1 a'!^0 aes'!^3) } | % 19
  g'8^\tenuto^4^( <ees^1 ees'^4>^\tenuto) \clef treble \tuplet 37/24 { bes''32\downbow^4( a''!^3 aes''!^2 g''^1 ges''!^3 f''^2 e''!^1 ees''!^3 d''!^2 des''!^1 c''^3 ces''!^2 bes'^1 \clef alto a'!^0 aes'!^4 g'^3 ges'!^2\upbow f'^1 fes'!^2 ees'^1 d'!^0 des'!^4 c'!^3 ces'!^2 bes^1 a!^2 aes!^1 g^0 ges!^4 f^3 fes!^2 ees^2 d! f! aes ces'! d) } | % 20
  \tuplet 10/8 { ees32( g^0 bes des' d'!^0 ees' g'^1_\markup \italic "poco rit." b'!^3 des''!^1) d''!^2\upbow( } \tuplet 10/8 { ees''32^1\accent_\markup \italic "a tempo" aes''^4 f''^2 ees'' des''!^4 c'' b' aes' g'^4 f' } ees'8\staccato) <c aes>8_\staccato_\tenuto[ <des bes>_\staccato_\tenuto_( <d!^3 b!^1>_\staccato_\tenuto)] | % 21
  <ees^3 c'^2>8_\accent_( <c aes>) \clef treble \tuplet 13/8 { ees''32^2\accent\upbow( c'''^4 bes'' aes'' g''^3 f'' ees'' des'' c'' bes' aes' g' f' } \clef alto ees'8\staccato) <c aes>8_\staccato_\tenuto[ <des bes>_\staccato_\tenuto_( <ees c'>_\staccato_\tenuto)] | % 22
  <c aes>4^\accent \tuplet 11/8 { d''!32\accent\downbow( ees'' aes'' f'' ees'' des''! c'' bes' aes' g' f' } ees'8\staccato) <c aes>8_\staccato_\tenuto_([ <des bes>_\staccato_\tenuto <d!^3 b!^1>_\staccato_\tenuto)] | % 23
  <ees^3 c'^2>8_\accent_( <c aes>) \clef treble \tuplet 13/8 { ees''32\accent( c''' bes'' aes'' g''^3 f'' ees'' des'' c'' bes' aes' g' f' } \clef alto ees'8\staccato) <c aes>8_\staccato_\tenuto[ <des bes>_\staccato_\tenuto <ees bes g'>_\staccato_\tenuto]\downbow | % 24
  \barLength 1/4 <c aes aes'>4\downbow_\markup \italic "Fine" \bar "||" % 25
  \continueBar \barLength 3/4 <c' c''^4>8.( <aes aes'>16)\staccato <f f'>_( <e! e'!>) <f f'>_\staccato <g_0 g'^3>_\staccato <aes_1 aes'^4>( <g_3 g'^3>) <aes aes'>\staccato <bes bes'>\staccato | % 26
  \barLength 4/4 <c' c''>16( <b! b'!>) <c' c''>\staccato <d'! d''!>\staccato <e'! e''!>( <d' d''>) <e' e''>\staccato <c' c''>\staccato \clef treble <f'_1 f''^4>( <e'! e''!>) <f' f''>\staccato <g' g''>\staccato <aes' aes''>( <g' g''>) <aes' aes''>\staccato <bes'! bes''!>\staccato | % 27
  <c'' c'''>8 \clef alto <c_0 c'^1> \clef treble <c''_1 c'''^4>8.\downbow <c'' c'''>16\upbow <des''! des'''!>^(^\=1( <c'' c'''> <des'' des'''>) <g' g''>\staccato\=1) <c'' c'''>^(^\=1( <b'! b''!> <c'' c'''>) <f' f''>\staccato\=1) | % 28
  <bes' bes''>16(\=1( <a'! a''!> <bes' bes''>) <e'! e''!>\=1) <aes'! aes''!>(\=1( <g' g''> <aes' aes''>) <f' f''>\staccato\=1) \clef alto <f' f''>( <ees' ees''>) <ees' ees''>( <des' des''>) <des' des''>( <c' c''>) <c' c''>( <b! b'!>) | % 29
  <b! b'!>16( <c' c''>) \clef treble <c'' c'''>8 \clef alto <c' c''>8.\downbow <aes aes'>16\upbow <f f'>_( <e! e'!>) <f f'>_\staccato <g g'>_\staccato <aes aes'>( <g g'>) <aes aes'>\staccato <b b'>\staccato | % 30
  <c' c''>16( <b! b'!>) <c' c''>\staccato <d'! d''!>\staccato <e'! e''!>( <d' d''>) <e' e''>\staccato <c' c''>\staccato \clef treble <f'_1 f''^4>( <e'! e''!>) <f' f''>\staccato <g' g''>\staccato <aes' aes''>( <g' g''>) <aes' aes''>\staccato <bes'! bes''!>\staccato | % 31
  <c'' c'''>8 \clef alto <c_0 c'^1> \clef treble <c''_1 c'''^4>8.\downbow <c'' c'''>16\upbow <des''! des'''!>^(^\=1( <c'' c'''> <des'' des'''>) <g' g''>\staccato\=1) <c'' c'''>^(^\=1( <b'! b''!> <c'' c'''>) <f' f''>\staccato\=1) | % 32
  <bes'! bes''!>16(\=1( <a'! a''!> <bes' bes''>) <e'! e''!>\staccato\=1) <aes'! aes''!>(\=1( <g' g''> <aes' aes''>) <f' f''>\staccato\=1) \clef alto <ees' ees''> <des' des''> <c' c''> <bes bes'> <aes aes'> <c' c''> <bes bes'> <g g'> | % 33
  \barLength 1/4 <e!_1 e'!^4>16( <f f'>) <f' f''>8 \bar ".|:" % 34
  \continueBar \barLength 3/4 <ees!_1 ees'!^4>8. <ees ees'>16 <ees ees'> <d! d'!> <ees ees'> <g_0 g'^2> <bes_1 bes'^4> <ees'_1 ees''^4> \clef treble <g' g''> <bes' bes''> | % 35
  \barLength 4/4 <des''! des'''!>16( <bes' bes''>) <g' g''>8 \clef alto <ees ees'>8. <ees ees'>16 <ees ees'> <d! d'!> <ees ees'> <g_0 g'^2> <bes_1 bes'^4> <ees'_1 ees''^4> \clef treble <g' g''> <bes' bes''> | % 36
  <des''! des'''!>16( <bes' bes''>) <f' f''>8 \clef alto <f f'>8. <f f'>16 <f f'>_( <e! e'!>) <f f'>_\staccato <g_0 g'^3>_\staccato <aes aes'>( <g_0 g'^3>) <aes aes'>\staccato <bes bes'>\staccato | % 37
  <c' c''>16( <b! b'!>) <c' c''>\staccato <d'! d''!>\staccato <e'! e''!>( <d' d''>) <e' e''>\staccato <c' c''>\staccato \clef treble <f' f''> <g' g''> <aes' aes''> <bes'! bes''> <c'' c'''>8 <c' c''> | % 38
  \barLength 1/4 <e'! e''!>16( <f' f''>) \clef alto <f f'>8 \clef treble \bar ":|." % 39
  \continueBar \barLength 3/4 \tuplet 11/8 { d''!32^1\downbow\accent( ees''^1 aes''^4 f''^2 ees'' des''!^4 c'' bes' aes' g'^4 f'^3 } \clef alto ees'8\staccato) <c aes>8_\staccato_\tenuto_([ <des bes>_\staccato_\tenuto <d! b!>_\staccato_\tenuto)] | % 40
  \barLength 4/4 <ees c'>8_\accent_( <c aes>) \clef treble \tuplet 13/8 { ees''32^2\accent\downbow( c'''^4 bes''^3 aes''^2 g''^3 f''^2 ees'' des''^4 c'' bes'^2 aes' g'^4 f' } \clef alto ees'8\staccato) <c aes>8_\staccato_\tenuto_([ <des bes>_\staccato_\tenuto <ees c'>_\staccato_\tenuto)]\downbow | % 41
  \barLength 1/4 <c aes>4_\accent^\segno_\markup \italic "D.C. 到 Fine 不要反复" \bar "|." % 42
}

"viola-17-lower" = \absolute {
  \key aes \major \numericTimeSignature \time 4/4 \partial 16
  \voiceTwo
  aes16 | % 0
  aes2 s2 | % 1
  s1 | % 2
  s1 | % 3
  \hiddenTime 65/16 s1 s1 s1 s1 s16 | % 4
  \time 4/4 \barLength 1/4 s4 | % 5
  \barLength 3/4 s2. | % 6
  \barLength 4/4 s1 | % 7
  \barLength 1/4 s4 | % 8
  \barLength 3/4 s2. | % 9
  \barLength 4/4 s1 | % 10
  s1 | % 11
  s1 | % 12
  s1 | % 13
  s1 | % 14
  s1 | % 15
  s1 | % 16
  s1 | % 17
  s1 | % 18
  s1 | % 19
  s1 | % 20
  s1 | % 21
  s1 | % 22
  s1 | % 23
  s1 | % 24
  \barLength 1/4 s4 | % 25
  \barLength 3/4 s2. | % 26
  \barLength 4/4 s1 | % 27
  s1 | % 28
  s1 | % 29
  s1 | % 30
  s1 | % 31
  s1 | % 32
  s1 | % 33
  \barLength 1/4 s4 | % 34
  \barLength 3/4 s2. | % 35
  \barLength 4/4 s1 | % 36
  s1 | % 37
  s1 | % 38
  \barLength 1/4 s4 | % 39
  \barLength 3/4 s2. | % 40
  \barLength 4/4 s1 | % 41
  \barLength 1/4 s4 \bar "|." % 42
}
