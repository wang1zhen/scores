\version "2.24.4"

"viola-218" = \absolute {
  \clef alto \key f \major \time 4/4
  \tempo "Lamentoso"
  d8(\tenuto\staccato\p[ <a f'>)] <a f'>([ <g e'>)] <f d'>4 <f a> | % 1
  d8(\tenuto\staccato[ <bes g'>)] <bes g'>([ <a f'>)] <g e'>4 <g bes> | % 2
  d8(\tenuto\staccato[ <c' a'>)] <c' a'>([ <bes g'>)] <a fis'>4 <d c'> | % 3
  d8(\tenuto\staccato[ <d c'>)] <g bes>([ <fis a>)] <g bes>4 \voiceOne g^4 | % 4
  \oneVoice d8(\tenuto\staccato\f[ <d' f''>)] <d' f''>([ <g' e''>)] <f' d''>4 <f' a'> | % 5
  d8(\tenuto\staccato[ <d' f''>)] <e' cis''>([ <f' d''>)] <g' e''>4 <g' bes'> | % 6
  d8(\tenuto\staccato[ <d' f''>)] <g' e''>([ <f' d''>)] <e' cis''>4 <d' bes'> | % 7
  <cis' a'>8([ <a f'>)] <cis' f'>([ <g e'>)] <f d'>4 d | % 8
  d8(\tenuto\staccato <a f'>) \tuplet 3/2 4 { <g e'>( <a f'> <g e'>) } <a d'>4 <d a> | % 9
  d8(\tenuto\staccato <bes g'>) \tuplet 3/2 4 { <a f'>( <bes g'> <a f'>) } <g e'>4 <g bes> | % 10
  d8(\tenuto\staccato <g' bes'>) \tuplet 3/2 4 { <f' a'>( <a g'> <d' f'>) } <cis' e'>4 <g cis'> | % 11
  d8(\tenuto\staccato <cis'_4 g'^3>) \tuplet 3/2 4 { <a g'>( <a f'> <a e'>) } <f d'>4 d | % 12
  d8(\tenuto\staccato[ <a f'>)] <a f'>([ <g e'>)] <e cis'>4 <g' e''> | % 13
  d8(\tenuto\staccato[ <bes g'>)] <bes g'>([ <a f'>)] <f d'>4 <d' f''> | % 14
  d8(\tenuto\staccato[ <c' a'>)] <c' a'>([ <bes g'>)] <cis'_4 e'>4 <g' e''> | % 15
  d8(\tenuto\staccato[ <g' e''>)] <g' e''>([ <g' bes'>)] <f' d''>4 <d' a'> | % 16
  d8(\tenuto\staccato <a f'>) \tuplet 3/2 4 { <g e'>( <a f'> <bes g'>) } <cis' e'>4 <g' e''> | % 17
  d8(\tenuto\staccato <bes g'>) \tuplet 3/2 4 { <a f'>( <bes g'> <cis' a'>) } <d' f'>4 <d' f''> | % 18
  d8(\tenuto\staccato <f' a'>) \tuplet 3/2 4 { <bes g'>( <f' a'> <g' bes'>) } <e' cis''>4 <g' e''> | % 19
  d8(\tenuto\staccato <g' e''>) \tuplet 3/2 4 { <g' e''>( <d' f''> <e' cis''>) } <f' d''>4 <d' a'> | % 20
  d8(\tenuto\staccato <f' a'>) \tuplet 3/2 4 { <d' bes'>( <d' a'> <bes g'>) } <d' f'>4 <a d'> | % 21
  d8(\tenuto\staccato <d' f''>) \tuplet 3/2 4 { <a'_3 f''>(_"stay in 1st pos." <g'_3 e''^4> <f' d''>) } <e' cis''>4 <cis' a'> | % 22
  d8(\tenuto\staccato <f' a'>) \tuplet 3/2 4 { <bes g'>( <d' f'> <cis' e'>) } <g cis'>4 \voiceOne g^4 | % 23
  \oneVoice d8(\tenuto\staccato <e cis'>) \tuplet 3/2 4 { <bes g'>( <a f'> <g e'>) } <f d'>4 d | % 24
  d8(\tenuto\staccato\pp[ <a f'>)] <a f'>([ <g e'>)] <f d'>4 <f a> | % 25
  d8(\tenuto\staccato[ <bes g'>)] <bes g'>([ <a f'>)] <g e'>4 <g bes> | % 26
  d8(\tenuto\staccato[ <c' a'>)] <d' bes'>([ <bes g'>)] <a fis'>4 <fis' d''> | % 27
  d8(\tenuto\staccato[ <fis' d''>)\>] <d' bes'>([ <cis' a'>)] \voiceOne d'4^4\! \oneVoice d \bar "|." % 28
}

"viola-218-lower" = \absolute {
  \key f \major \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  s1 | % 3
  s2. g4_0 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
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
  s2. g4_0 | % 23
  s1 | % 24
  s1 | % 25
  s1 | % 26
  s1 | % 27
  s2 d'4_0 s \bar "|." % 28
}
