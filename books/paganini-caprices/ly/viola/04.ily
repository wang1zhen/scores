\version "2.24.4"

% 中提琴版 王昌海编著，安徽文艺出版社。第 11–16 页（PDF 第 18–23 页）

"viola-04" = \absolute {
  \clef alto \key f \minor \numericTimeSignature \time 2/4
  \tempo "Maestoso"
  \voiceOne
  \oneVoice \slashedGrace { f8_1\p( } f'4^4)~ f'16 c'( f' g') | % 1
  <f' aes'>4~ <f' aes'>16 <c' g'>( <f' aes'> \onString "DG" <g'^3 bes'^1>)\startTextSpan | % 2
  <aes' c''>4~ <aes' c''>16 <g'^4 bes'^2>( <f' aes'> <e'!^3 g'^1>) | % 3
  <f' aes'>4( <e'! g'>16) \stemUp <c c'>\f\stopTextSpan( <des des'> <c c'>) \stemNeutral | % 4
  \slashedGrace { f8_1\p( } f'4^4)~ f'16 c'( f' g') | % 5
  <f' aes'>4~ <f' aes'>16 <c' g'>( <f' aes'> <g'^3 bes'^1>) | % 6
  <aes' c''>4~ <aes' c''>16 <g'^4 bes'^2>( <f' aes'> <e'!^3 g'^1>) | % 7
  <f' aes'>4( <e'! g'>16) \stemUp <c c'>\f( <des des'> <c c'>) \stemNeutral | % 8
  <des des'>4~ <des des'>16 <f' f''>( <ees' ees''> <des' des''>) | % 9
  <c' c''>4~ \stemUp <c' c''>16 <c c'>_( <des des'> <c c'>) \stemNeutral | % 10
  \voiceOne <des b!>4~ <des b>16 aes'(^4 g'^3 f'^2) | % 11
  <c c' f'>4~( <c c' e'!>16) c''( des'' c'') | % 12
  \stemDown <aes f' c''>4( \stemUp f''16) c''( des'' c'') | % 13
  \stemDown <aes f' c''>4( \stemUp f''16) des''( bes' ges'!) | % 14
  <f_1 f'^4>4 <c g'>16^0 f'(^1 g' aes') | % 15
  \oneVoice <f^1 c'^2 g'^2>4 \stemUp <f^2 c'^2 f'^1>8 \stemNeutral r | % 16
  \plainTriplets \tuplet 3/2 8 { <f aes>16\staccato <g bes>\staccato <aes^3 c'^1>\staccato <bes des'!>\staccato <c'^3 e'!^1>\staccato <d'! f'>\staccato <e'^3 g'^1>\staccato <f' aes'>\staccato <g'^3 bes'^1>\staccato <aes'^3 c''^1>\staccato <bes' des''!>\staccato <g' e''!>\staccato } | % 17
  \tuplet 3/2 8 { <f'^1 f''^3>16\tenuto f\tenuto^2 \clef treble <f' aes''>\tenuto <g' bes''>\tenuto <aes' c'''>\tenuto <bes' des'''!>\tenuto <c'' e'''!>\tenuto <d''! f'''>\tenuto <e''! g'''>\tenuto <f'' aes'''>\tenuto \clef alto <aes^3 c'^1>\staccato <f^3 aes^1>\staccato } | % 18
  \tuplet 3/2 8 { <e! g>16\staccato <f aes>\staccato <g bes>\staccato <aes c'>\staccato <bes des'>\staccato <c' e'!>\staccato <d'! f'>\staccato <e' g'>\staccato <f' aes'>\staccato <g' bes'>\staccato <aes' c''>\staccato <bes' des''!>\staccato } | % 19
  \tuplet 3/2 8 { <g' e''!>16\tenuto c\tenuto \clef treble <e'! g''>\tenuto <f' aes''>\tenuto <g' bes''>\tenuto <aes' c'''>\tenuto <bes' des'''>\tenuto <c'' e'''!>\tenuto <d''! f'''>\tenuto <e''! g'''>\tenuto \clef alto <g bes>\staccato <e! g>\staccato( } | % 20
  \tuplet 3/2 8 { <f aes>16)\staccato des''(\downbow c'') <f aes>\staccato\upbow des''( c'') <ees! aes>\staccato des''( c'') <ees aes>\staccato des''( c'') } | % 21
  \tuplet 3/2 8 { <des aes>16\staccato c''( bes') <des aes>\staccato c''( bes') <des''^4 f''^2>\staccato <bes'^3 des''^1>\staccato <f'^2 bes'^1>\staccato <des'^4 f'^2>\staccato <f des'>\staccato <des bes>\staccato } | % 22
  \tuplet 3/2 8 { <d! aes>16\staccato\upbow c''(\downbow bes') <d aes>\staccato c''( bes') <aes'^3 f''^4> <f'^1 d''!^2> <des'^0 bes'^1> <bes f'> <aes! d'!> <f aes> } | % 23
  \tuplet 3/2 8 { <ees g>16\staccato\upbow \clef treble <d''!^3 f''^1>( <ees''^4 g''^2>) <g''^4 bes''^2>\staccato <f''^4 aes''^2>( <ees''^3 g''^1>) <des''!^2 g''^1>\staccato <des''^3 fes''^1>( <des'' ees''^1>) <des''^3 g''^2>\staccato <des'' fes''>( <des'' ees''^1>) } | % 24
  \numberedTriplets \tuplet 3/2 8 { <c''^3 ees''^1>16 <c'' aes''> <bes' g''> <aes' f''> <g'^4 ees''^3> <f' d''!> \clef alto <ees' c''> <d'! bes'> <bes aes'> <bes f'> <aes d'> <f aes> } | % 25
  \tuplet 3/2 8 { <ees g>16\staccato\upbow <d'!^3 f'^1>( <ees' g'>) <g'^4 bes'^2>\staccato <f'^4 aes'^2>( <ees'^3 g'^1>) <des'!^2 g'^1>\staccato <des'^3 fes'^1>( <des' ees'^1>) <des'^3 g'^2>\staccato <des' fes'>( <des' ees'^1>) } | % 26
  \tuplet 3/2 8 { <c'^3 ees'^1>16 <c' aes'> <bes g'> <aes f'> <g ees'> <f d'!> <ees c'> <d! bes> <aes' bes'> <f' bes'> <d'! f'>\staccato <f aes> } | % 27
  \voiceOne s4 s16 ees'^1 ees' ees' | % 28
  ees'4(^1 d'!16)^0 d'[ d' d'] | % 29
  \oneVoice \stemUp <f aes d'!>4 <ees g ees'>8 <f aes d'>_\trill | % 30
  <f aes d'!>4 <ees g ees'>8 <f aes d'>_\trill | % 31
  \grace { d'!16_\tenuto^( ees'_\=1( f'\=1) } <ees g ees'>4)~_\tenuto\fermata <ees g ees'>8 r\fermata \stemNeutral | % 32
  \clef treble <c''^3 ees''^1>32\f\staccato aes''\staccato^4 <b'!^3 d''!^1>\staccato aes''\staccato^4 <c'' ees''>^\markup \italic "simile" aes'' <b' d''> aes'' <c'' ees''> aes'' <b' d''> aes'' <c'' ees''> aes'' <b' d''> aes'' | % 33
  <c'' ees''>32 <aes'^3 c''^1> <bes'! des''!> <c''^3 ees''^1> <des'' f''> <ees''^3 g''^1> <f'' aes''> <g''^3 bes''^1> <aes'' c'''> <g'' bes''> <f''^4 aes''^2> <ees'' g''> <des''^4 f''^2> <c'' ees''> <bes'^4 des''^2> <aes' c''> | % 34
  \clef alto \stemUp <g_0 ees'^1>32 bes <aes d'!> ces'! <g ees'> bes <aes d'> ces' <g ees'> bes <aes d'> ces' <g ees'> bes <aes d'> ces' \stemNeutral | % 35
  \onString "GD" <g ees'>32\startTextSpan <ees'^3 g'^1> <g'^4 bes'^2> <f'^4 aes'^2> <ees'^3 g'^1> <g'^3 bes'^1> <bes'^4 des''^2> <aes'^3 c''^1> <g'^4 bes'^2>_\markup \italic "dim." <f' aes'> <ees'^4 g'^2> <des' f'>\stopTextSpan <c'^4 ees'^2>^"CG" <bes des'> <aes^4 c'^2> <g bes> | % 36
  <c aes>32\p ees <fes! g> des <c aes> ees <fes g> des <c aes> ees <fes g> des <c aes> ees <fes g> des | % 37
  <c aes>32 ees <fes! g> des <c aes> ees <ges! a!>_\markup \italic "cresc." ees <d! bes!> fes <fes ges> ees <d bes> fes <aes!_4 b!_1> fes | % 38
  <e! c'>32 g <aes b!> f <e c'> g <bes!_4 c'_1> g <f des'> aes <bes_4 d'!_2> aes <g_0 ees'!_1> bes <des'! ees'> bes | % 39
  <aes ees'>32 c' <a!^2 ees'^1> c' <bes ees'> g' <ces'!^2 ees'> aes'!^4 \onString "GD" <d'!^3 f'^1>\startTextSpan <f'^3 aes'^1> <f' aes'> <aes'^3 ces''!^1> <aes' ces''> <ces''^3 d''!^1> <ces'' d''!> <d''^3 f''^1>\stopTextSpan | % 40
  ees32\f \clef treble \onString "GD" <aes' c'''>\staccato\startTextSpan <g' bes''>\staccato <f' aes''>\staccato <ees' g''>\staccato <des' f''>\staccato <c' ees''>\staccato <bes des''>\staccato <aes c''>\staccato <bes des''>\staccato <c' ees''>\staccato <des' f''>\staccato <ees' g''>\staccato <f' aes''>\staccato <g' bes''>\staccato <aes' c'''>\staccato\stopTextSpan | % 41
  \clef alto <ees bes>4\trill <g'_1 ees''_2>\trill | % 42
  \clef treble \stemDown aes'32\staccato^1 aes''\staccato <c'' e''!>\staccato aes''\staccato <des''! f''>\staccato aes''\staccato <b'!^3 d''!^1>\staccato g''\staccato <c'' ees''!>\staccato g''\staccato <a'!^3 c''^1>\staccato f''\staccato <bes'! des''!>\staccato f''\staccato \clef alto <g'^3 bes'^1>\staccato ees''\staccato \stemNeutral | % 43
  <aes' c''>32^\markup \italic "simile" ees'' <f'^3 aes'^1> des'' <g' bes'>_\markup \italic "dim." des'' <e'!^3 g'^1> c'' <f' aes'> c'' <d'!^3 f'^1> bes' <e' ges'!> bes' <c' bes'> aes' | % 44
  <des' ges'!>32\p f' <c' f'> aes' <b!^2 aes'^4> g'! <d'! g'> f' <c' f'> ees' <b ees'> ges'! <a! ges'> f' <c' f'> ees' | % 45
  \stemUp \onString "GC" <bes_4 des'!_2>32\startTextSpan <c'_3 ees'_1>_\markup \italic "cresc." <des' f'> <c' ees'> <bes_4 des'_2> <aes c'> <g_4 bes_2> <f aes>\stopTextSpan <ees g> \clef treble <des''_3 bes''_4> <bes' g''> <g'_3 ees''_4>^"A" <ees'_1 des''_3> <des'_3 bes'_4> <bes_1 g'_2> \clef alto <des_1 g_0> \stemNeutral | % 46
  <c aes>32\f \clef treble \onString "DG" <c' ees''>\startTextSpan <des' f''> <ees' g''> <f' aes''> <g' bes''> <aes' c'''> <bes' des'''> <c'' ees'''> <bes' des'''> <aes' c'''> <g' bes''> <f' aes''> <ees' g''> <des' f''> <c' ees''>\stopTextSpan | % 47
  \stemDown <c' g'>32\tenuto <ees' g'>\tenuto <g'^3 c''^2>\tenuto <g' ees''^4>\tenuto <ees''^4 g''^2> <g''^2 c'''^1> \clef treble <des''^3 f''^1> <f''^4 aes''^3> <d''!^3 f''^1> ces'''!^4 <c''^3 des''!^1> aes''^4 <aes'^3 c''^1> f''^4 <f'^3 aes'^1> des''^4 \stemNeutral | % 48
  \stemDown ees'16^2 <g' b''!>32( <aes' c'''>) <fis'! a''!>( <g' bes''!>) <e'! g''>( <f'! aes''!>) \stemUp <d'! fis''!>( <ees'! g''>) <c' e''!>( <des'! f''!>) <b! d''!>( <c' ees''!>) <a! c''>( <bes! des''!>) \stemNeutral | % 49
  \clef alto <ees^1 bes^1 g'^2>4\trill \afterGrace <bes g' ees''>4\trill( { des''16 ees'') } | % 50
  \voiceOne <c aes>4~ aes16 aes'( g' ges'!^2) | % 51
  <des aes ges'!>4^3( f'16) bes'( a'!^4 aes'!) | % 52
  <ees bes aes'>4( g'!16) ees''(^4 d''!^4 des''!^3) | % 53
  \oneVoice \stemDown <aes^1 ees' des''>16( c'') <d! ces'! f'>( aes') <ees c'! aes'>( ees') <ees des'!>( bes) \stemNeutral | % 54
  \voiceOne aes4( <fes! aes>16) g( g g) | % 55
  aes4( <fes! aes>16) g( g g) | % 56
  \oneVoice <des g>2^(_\=1( | % 57
  <c aes>4)\=1) r \bar ":|." % 58
  \voiceOne <ees a!>4^\downbow( ges!16) a( a a) | % 59
  <des bes>4( des'16) des'( c' bes) | % 60
  \oneVoice <ees a!>2^\downbow_\trill | % 61
  \voiceOne <des bes>4^\downbow( des'16) des'( c' bes) | % 62
  <des ces'! f'>4^\downbow_\f( aes'16) aes'( ges'! f') | % 63
  <des bes ges'!>4( bes'16)^4 bes'( aes'^4 ges') | % 64
  <d! bes f'>4_( f16) <bes f'>( <bes f'> <bes f'>) | % 65
  <ees_1 bes ges'!>4_( ges!16) <bes ges'>( <bes ges'> <bes ges'>) | % 66
  \clef treble <ces'!_1 ges'! ees''>4( ges''!16) ges''( f'' ees'') | % 67
  <bes_1 ges'! ees''>4( ges''!16) ges''(^4 f''^4 ees'') | % 68
  <a!^1 ges'!^2 ees''^3>4( ges''!16) ges''( f''^4 ees'') | % 69
  \oneVoice \clef alto <bes f' d''!>16 \onString "CG" <bes bes'>(\startTextSpan <ces'! ces''!>) <a! a'!>( <bes bes'>) <g g'>( <aes! aes'!>) <f f'>( | % 70
  \voiceOne <ges! ges'!>16) <e! e'!>_( <f f'>) <d! d'!>_( <ees! ees'!>[)\stopTextSpan <ges'! ees''!> <ges' ees''> <ges' ees''>] | % 71
  \oneVoice <bes_1 f' d''!^3>16 \clef treble <bes' bes''>( <ces''! c'''>) <a'! a''!>( <bes' bes''>) <g'! g''!>( <aes'! aes''!>) <f' f''>( | % 72
  \voiceOne <ges'! ges''!>16) <e'! e''!>( <f' f''>) <d'! d''!>( <ees'! ees''!>)[ <ges' ees''>\upbow <ges' ees''>\downbow <ges' ees''>] | % 73
  <bes_1 f' d''!^3>16 <ges'! ees''^3> <ges' ees''> <ges' ees''> <bes_1 f' d''^3>\downbow des''!(^3\upbow ces''! bes') | % 74
  \clef alto <aes ees' des''!>8( ces''!) f16_1\downbow ces''!(^4 bes'^3 aes'!^1) | % 75
  <ges!_1 des'! ces''!>8( bes') ces'!16_1\downbow ees''(^4 ces''^4 aes') | % 76
  \oneVoice <des bes ges'!>4 \afterGrace <des aes f'>4\trill^( { ees'16 f') } | % 77
  \stemUp ges!4\p~ ges16 des( ges aes) | % 78
  <ges! beses!>4~ <ges beses>16 <des aes>( <ges beses> <aes^3 ces'!^1>) | % 79
  \stemDown <beses! des'>4~ \stemUp <beses des'>16 <aes des'>_( <g!^3 des'^2> <g^3 ees'^4>) | % 80
  <aes des'>4~^( <aes ces'!>16) ees( aes bes) | % 81
  <aes ces'!>4~ <aes ces'>16 <ees bes>( <aes ces'> <bes des'>) \stemNeutral | % 82
  \voiceOne <b! dis'!>4~ <b dis'>16 dis' dis' dis' \bar "||" % 83
  \oneVoice \key e \major \stemUp <e_1 b gis'>4~_\f \stemDown <e b gis'>16 <gis b b'>( <fis b a'> <e b gis'>) \stemNeutral | % 84
  \voiceOne <dis_1 c'! fis'>4( <dis b fis'>16) a'( gis' fis') | % 85
  <d!_2 gis_1 f'!^3>4~( <d gis e'>16)^2 gis'(^4 fis'!^3 e'^2) | % 86
  e'8. a'16 \stemDown <d! a fis'>( a') <dis! b fis'>( b') \stemUp | % 87
  \oneVoice <e_1 b gis'^2>16( b') <eis! cis' gis'>( cis'') <fis_1 d'! a'^2>( d''!) <gis_1 e'! b'^2>( e'') | % 88
  \voiceOne <a e' cis''>4( cis''16) e'' dis'' cis'' | % 89
  <gis^1 e'^2 cis''^3>4( cis''16) e''(^4 dis''^4 cis'') \bar "||" % 90
  \oneVoice \key f \minor <g e'!^2 des''^3>4(_\markup \italic "cresc." des''16) <g e' des''>\tenuto <g e' des''>\tenuto <g e' des''>\tenuto | % 91
  \voiceOne <g^0 e'!^2 c''!^3>4( c''16) des''!(^4 c''^3 bes'^1) | % 92
  <f^1 c'^1 bes'^3>8( <f c' aes'>) ees16\downbow_1 bes'( aes' g') | % 93
  g'8( f') <des_1 b!_3>16\downbow aes'(^4 g'^4 f'^2) | % 94
  <c c' e'!>4 <des b! f'>16 aes'( g'^4 f') | % 95
  <c c' e'!>4 <des b! f'>16 aes'( g' f') | % 96
  \oneVoice \stemDown <c c' e'!>16 \clef treble <b'! b''!>( <c'' c'''>) <fis'! fis''!>( \stemUp <g' g''>) <dis'! dis''!>_(_\=1( <e'! e''!>) <c' c''>_\staccato\=1) | % 97
  \clef alto c4. r8\fermata \stemNeutral \bar "||" % 98
  \key f \major \clef treble \stemDown <a'^3 c''^1>32\f f''^4 <gis'!^3 b'!^1> f'' <a' c''> f'' <gis' b'> f'' <a' c''> f'' <gis' b'> f'' <a' c''> f'' <gis' b'> f'' \stemNeutral | % 99
  \stemDown <a' c''>32 <f'^2 a'^0> <g' bes'> <a'^3 c''^1> <bes' d''> <c'' e''> <d'' f''> <e''^3 g''^1> <f'' a''> <e'' g''> <d''^4 f''^2> <c'' e''> <bes'^4 d''^2> <a' c''> <g'^3 bes'^1> <f' a'> \stemNeutral | % 100
  \clef alto <e' c''>32 g' <f' b'!> aes'! <e' c''> g' <f' b'> aes' <e' c''> g' <f' b'> aes' <e' c''> g' <f' b'> aes' | % 101
  <e' c''>32 <e'^3 g'^1> <f' a'> <g'^3 bes'^1>_"A"_"D" \clef treble <a' c''> <bes'^3 d''^1> <c'' e''> <d'' f''> <e'' g''> <d'' f''> <c''^4 e''^2>_\markup \italic "dim." <bes' d''> \clef alto <a'^4 c''^2> <g' bes'> <f'^2 a'^0> <e' g'> | % 102
  \stemDown <a^1 f'^2>32\p c' <des'! e'> bes <a f'> c' <des' e'> bes <a f'> c' <des' e'> bes <a f'> c' <des' e'> bes | % 103
  <a f'>32 c' <des'! e'> bes <a f'> c' <ees'!^4 fis'!^1>_\markup \italic "cresc." c' <b! g'> des' <ees' fis'> c' <b g'> des' <f'!^4 gis'!^1> des' | % 104
  <cis'! a'>32 e' <f'!^4 gis'!^1> e' <cis' a'> e' <g'!^4 a'^1> e' <d'^0 bes'^1> f' <g' b'!> f' <e' c''!> g' <bes'!^4 c''^1> g' | % 105
  <f' c''>32 a' <fis'!^2 c''^1> a' <g'^2 c''^1> e'' <aes'!^2 c''^1> f''^4 \clef treble <b'!^3 d''^1>_\markup \italic "molto cresc." <d''^3 f''^1> <d'' f''> <f''^3 aes''!^1> <f'' aes''> <a''!^4 bes''^1> <a'' bes''> <b''!^4 d'''^2> | % 106
  \clef alto c32^\tenuto\f <f' a''> <e' g''> <d' f''> <c' e''> <bes d''> <a c''> <g bes'> <f a'> <g bes'> <a c''> <bes d''> <c' e''> <d' f''> <e' g''> <f' a''> \stemNeutral | % 107
  <c g>4\trill <e' c''>\trill | % 108
  \stemDown f'32^1 f'' <a' cis''!> f'' <bes'! d''> f'' <gis'!^3 b'!^1> e'' <a' c''!> e'' <fis'! a'> d'' <g'! bes'!> d'' <e'^3 g'!^1> c'' | % 109
  <f'! a'>32 c'' <d'^3 f'^1>_\markup \italic "dim." bes' <e' g'> bes' <cis'!^3 e'^1> a' <d' f'> a' <b! d'> g' <c'! ees'!> g' <a g'> f' \stemNeutral | % 110
  \stemDown <bes! ees'!>32\p d' <a^1 d'^0> f'^2 <gis!_1 f'> e'!^2 <b!_3 e'> d'^0 \stemUp <a_3 d'^2> c' <g! c'> ees'! <fis!_2 ees'^4> d' <a d'> c' | % 111
  <g bes!>32_\markup \italic "cresc." <a_1 c'> <bes d'> <a c'> <g_4 bes_2> <f a> <e! g> <des! bes> \stemDown <c bes> <bes'^3 g''^4> <g' e''> <e'^1 c''^2> <c'^3 a'^4> <bes g'> <g_0 e'> <c bes> | % 112
  <f a>32 \clef treble <f' a''> <g' bes''> <a' c'''> <bes' d'''> <c'' e'''> <d'' f'''> <e'' g'''> <f'' a'''> <e'' g'''> <d'' f'''> <c'' e'''> <bes' d'''> <a' c'''> <g' bes''> <f' a''> | % 113
  \clef alto <d bes>32 <f d'> <d' f'> <f' bes'> <bes'^3 d''^1> \clef treble <d''^3 f''^1> <d'' bes''> <d'' f''> <b'!^3 d''^1> aes''! <aes'!^3 b'!^1> f'' <f'^1 aes'^3> d'' <d'^3 f'^1> b'! | % 114
  \clef alto f16 \clef treble <e'' gis'''!>32( <f'' a'''>) <dis''! fis'''!>( <e'' g'''!>) <cis''! e'''>( <d''! f'''!>) <b'! dis'''!>( <c''! e'''>) <a' cis'''!>( <bes'! d'''!>) <gis'! b''!>( <a'! c'''!>) <fis'! a''>( <g'! bes''!>) \stemNeutral | % 115
  \voiceOne \clef alto g'4\trill \afterGrace c''4\trill( { bes'16 c'') } | % 116
  <f c' a' f''>4( f''16) f''(^4 e''^4 ees''!^3) | % 117
  \stemDown <bes_1 f' ees''!>4( \stemUp d''16) g''(^4 fis''!^4 f''!^3) | % 118
  \oneVoice <c'_1 g' f''>4( e''16) <c'^3 e'^1 c''^2>\tenuto <d'^3 f'^1 c''^1>\tenuto <e'^4 g'^2 c''^1>\tenuto | % 119
  <e' g' c''>16\tenuto <f'^4 a'^3 c''^1> <b! aes'! d''> f''^4 <c' a'! f''>( c''^1) <c' bes'!>( g') | % 120
  \stemUp <f_3 a f'^2>4~^( <f des'! e'>16) des'_( c' bes) | % 121
  <f a f'>4~^( <f des'! e'>16) des'_( c' bes) | % 122
  <f a f'>8 r \stemDown <c c'^1 g'^1 e''^2>\downbow r | % 123
  <f^1 c'^1 a'^2 f''^3>4\downbow r\fermata \bar "|." % 124
}

"viola-04-lower" = \absolute {
  \key f \minor \numericTimeSignature \time 2/4
  \voiceTwo
  \slashedGrace { s8 } s2 | % 1
  s2 | % 2
  s2 | % 3
  s2 | % 4
  \slashedGrace { s8 } s2 | % 5
  s2 | % 6
  s2 | % 7
  s2 | % 8
  s2 | % 9
  s2 | % 10
  s4 s16 <des b>( <des b> <des b>) | % 11
  s4 s16 <g e'>( <g e'> <g e'>) | % 12
  s4 r16 <g e'!>( <g e'> <g e'>) | % 13
  s4 r16 <ges!_2 des'!_2>( <ges des'> <ges des'>) | % 14
  s4 s16 <c c'_2>( <c c'> <c c'>) | % 15
  s2 | % 16
  s2 | % 17
  s2 | % 18
  s2 | % 19
  s2 | % 20
  s2 | % 21
  s2 | % 22
  s2 | % 23
  s2 | % 24
  s2 | % 25
  s2 | % 26
  s2 | % 27
  \stemUp \slurUp <ees g>4^\downbow( \stemDown ees'16) <ees g> <f aes> <g bes> \slurDown | % 28
  <aes_4 c'_3>4( <aes_4 c'_2>16) <aes c'> <g_4 bes_2> <f aes> | % 29
  s2 | % 30
  s2 | % 31
  s2 | % 32
  s2 | % 33
  s2 | % 34
  s2 | % 35
  s2 | % 36
  s2 | % 37
  s2 | % 38
  s2 | % 39
  s2 | % 40
  s2 | % 41
  s2 | % 42
  s2 | % 43
  s2 | % 44
  s2 | % 45
  s2 | % 46
  s2 | % 47
  s2 | % 48
  s2 | % 49
  s2 | % 50
  s4 r16 <c aes>( <c aes> <c aes>) | % 51
  s4 r16 <d! bes>( <d bes> <d bes>) | % 52
  s4 r16 <g ees'>( <g ees'> <g ees'>) | % 53
  s2 | % 54
  c4\p s16 fes( ees des) | % 55
  c4 s16 fes( ees des) | % 56
  s2 | % 57
  s2 | % 58
  s4 r16 ges( f ees) | % 59
  s4 r16 des( des des) | % 60
  s2 | % 61
  s4 r16 des( des des) | % 62
  s4 r16 <des ces'>( <des ces'> <des ces'>) | % 63
  s4 r16 <des bes>( <des bes> <des bes>) | % 64
  s4 r16 f( ees d) | % 65
  s4 r16 ges( f_3 ees) | % 66
  s4 r16 <ces' ges'>( <ces' ges'> <ces' ges'>) | % 67
  s4 r16 <bes ges'>( <bes ges'> <bes ges'>) | % 68
  s4 r16 <a ges'>( <a ges'> <a ges'>) | % 69
  s2 | % 70
  s4 s16 ces'!_2 bes a! | % 71
  s2 | % 72
  s4 s16 ces'!_2 bes a! | % 73
  s16 c'_2[ bes a!] s <g!_0 fes'!_2>( <g fes'> <g fes'>) | % 74
  s4 s16 <f_1 d'!>( <f d'> <f d'>) | % 75
  s4 s16 ces'( ces' ces') | % 76
  s2 | % 77
  s2 | % 78
  s2 | % 79
  s2 | % 80
  s2 | % 81
  s2 | % 82
  s4 s16 ais!( a! fis!) | % 83
  \key e \major s2 | % 84
  s4 s16 <dis b>( <dis b> <dis b>) | % 85
  s4 s16 <d gis>( <d gis> <d gis>) | % 86
  <cis a>4 s | % 87
  s2 | % 88
  s4 r16 <a e'>( <a e'> <a e'>) | % 89
  s4 r16 <gis_1 e'_2>( <gis e'> <gis e'>) | % 90
  \key f \minor s2 | % 91
  s4 r16 <g e'>( <g e'> <g e'>) | % 92
  s4 s16 <ees c'>( <ees c'> <ees c'>) | % 93
  <des aes>4 s16 <des b>( <des b> <des b>) | % 94
  s4 s16 <des b>( <des b> <des b>) | % 95
  s4 s16 <des b>( <des b> <des b>) | % 96
  s2 | % 97
  s2 | % 98
  \key f \major s2 | % 99
  s2 | % 100
  s2 | % 101
  s2 | % 102
  s2 | % 103
  s2 | % 104
  s2 | % 105
  s2 | % 106
  s2 | % 107
  s2 | % 108
  s2 | % 109
  s2 | % 110
  s2 | % 111
  s2 | % 112
  s2 | % 113
  s2 | % 114
  s2 | % 115
  <c e'>4_\trill g'_\trill | % 116
  s4 r16 <a f'>( <a f'> <a f'>) | % 117
  s4 r16 <b! g'>( <b g'> <b g'>) | % 118
  s2 | % 119
  s2 | % 120
  s2 | % 121
  s2 | % 122
  s2 | % 123
  s2 \bar "|." % 124
}
