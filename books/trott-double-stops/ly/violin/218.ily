\version "2.24.4"

"violin-218" = \absolute {
  \clef treble \key c \major \time 4/4
  \tempo "Lamentoso"
  a8(\tenuto\staccato\p[ <e' c''>)] <e' c''>([ <d' b'>)] <c' a'>4 <c' e'> | % 1
  a8(\tenuto\staccato[ <f' d''>)] <f' d''>([ <e' c''>)] <d' b'>4 <d' f'> | % 2
  a8(\tenuto\staccato[ <g' e''>)] <g' e''>([ <f' d''>)] <e' cis''>4 <a g'> | % 3
  a8(\tenuto\staccato[ <a g'>)] <d' f'>([ <cis' e'>)] <d' f'>4 \voiceOne d'^4 | % 4
  \oneVoice a8(\tenuto\staccato\f[ <a' c'''>)] <a' c'''>([ <d'' b''>)] <c'' a''>4 <c'' e''> | % 5
  a8(\tenuto\staccato[ <a' c'''>)] <b' gis''>([ <c'' a''>)] <d'' b''>4 <d'' f''> | % 6
  a8(\tenuto\staccato[ <a' c'''>)] <d'' b''>([ <c'' a''>)] <b' gis''>4 <a' f''> | % 7
  <gis' e''>8([ <e' c''>)] <gis' c''>([ <d' b'>)] <c' a'>4 a | % 8
  a8(\tenuto\staccato <e' c''>) \tuplet 3/2 4 { <d' b'>( <e' c''> <d' b'>) } <e' a'>4 <a e'> | % 9
  a8(\tenuto\staccato <f' d''>) \tuplet 3/2 4 { <e' c''>( <f' d''> <e' c''>) } <d' b'>4 <d' f'> | % 10
  a8(\tenuto\staccato <d'' f''>) \tuplet 3/2 4 { <c'' e''>( <e' d''> <a' c''>) } <gis' b'>4 <d' gis'> | % 11
  a8(\tenuto\staccato <gis'_4 d''^3>) \tuplet 3/2 4 { <e' d''>( <e' c''> <e' b'>) } <c' a'>4 a | % 12
  a8(\tenuto\staccato[ <e' c''>)] <e' c''>([ <d' b'>)] <b gis'>4 <d'' b''> | % 13
  a8(\tenuto\staccato[ <f' d''>)] <f' d''>([ <e' c''>)] <c' a'>4 <a' c'''> | % 14
  a8(\tenuto\staccato[ <g' e''>)] <g' e''>([ <f' d''>)] <gis'_4 b'>4 <d'' b''> | % 15
  a8(\tenuto\staccato[ <d'' b''>)] <d'' b''>([ <d'' f''>)] <c'' a''>4 <a' e''> | % 16
  a8(\tenuto\staccato <e' c''>) \tuplet 3/2 4 { <d' b'>( <e' c''> <f' d''>) } <gis' b'>4 <d'' b''> | % 17
  a8(\tenuto\staccato <f' d''>) \tuplet 3/2 4 { <e' c''>( <f' d''> <gis' e''>) } <a' c''>4 <a' c'''> | % 18
  a8(\tenuto\staccato <c'' e''>) \tuplet 3/2 4 { <f' d''>( <c'' e''> <d'' f''>) } <b' gis''>4 <d'' b''> | % 19
  a8(\tenuto\staccato <d'' b''>) \tuplet 3/2 4 { <d'' b''>( <a' c'''> <b' gis''>) } <c'' a''>4 <a' e''> | % 20
  a8(\tenuto\staccato <c'' e''>) \tuplet 3/2 4 { <a' f''>( <a' e''> <f' d''>) } <a' c''>4 <e' a'> | % 21
  a8(\tenuto\staccato <a' c'''>) \tuplet 3/2 4 { <e''_3 c'''>(_"stay in 1st pos." <d''_3 b''^4> <c'' a''>) } <b' gis''>4 <gis' e''> | % 22
  a8(\tenuto\staccato <c'' e''>) \tuplet 3/2 4 { <f' d''>( <a' c''> <gis' b'>) } <d' gis'>4 \voiceOne d'^4 | % 23
  \oneVoice a8(\tenuto\staccato <b gis'>) \tuplet 3/2 4 { <f' d''>( <e' c''> <d' b'>) } <c' a'>4 a | % 24
  a8(\tenuto\staccato\pp[ <e' c''>)] <e' c''>([ <d' b'>)] <c' a'>4 <c' e'> | % 25
  a8(\tenuto\staccato[ <f' d''>)] <f' d''>([ <e' c''>)] <d' b'>4 <d' f'> | % 26
  a8(\tenuto\staccato[ <g' e''>)] <a' f''>([ <f' d''>)] <e' cis''>4 <cis'' a''> | % 27
  a8(\tenuto\staccato[ <cis'' a''>)\>] <a' f''>([ <gis' e''>)] \voiceOne a'4^4\! \oneVoice a \bar "|." % 28
}

"violin-218-lower" = \absolute {
  \key c \major \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  s1 | % 3
  s2. d'4_0 | % 4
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
  s2. d'4_0 | % 23
  s1 | % 24
  s1 | % 25
  s1 | % 26
  s1 | % 27
  s2 a'4_0 s \bar "|." % 28
}
