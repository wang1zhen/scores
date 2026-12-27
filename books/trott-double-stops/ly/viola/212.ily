\version "2.24.4"

"viola-212" = \absolute {
  \clef alto \key aes \major \time 4/4
  \tempo "Andante"
  <c aes>4\p\downbow \voiceOne bes8( c') \oneVoice <c' ees'>4 <ees' c''> | % 1
  <ees' bes'>8([ <c' aes'>)] \voiceOne ees'([ f')] \oneVoice <c' aes'>4 <bes g'> | % 2
  <ees' des''>4 \voiceOne ees' \oneVoice <g ees'> <ees des'> | % 3
  <des' f'>4 <f' bes'>8( <des' f'>) <b_3 f'^2>4 <c' ees'> | % 4
  <ees' c''>4 \voiceOne aes'8( ees') \oneVoice <ees c'>4 <c' ees'> | % 5
  <ees' c''>8(\<[ <g' ees''>)] \voiceOne ees''([ d'')] \oneVoice <f' des''!>2\! | % 6
  <g' ees''>4\> <f' des''> <ees' c''> <c' aes'>\! | % 7
  <c' ees'>8(_\markup \italic "rit." <ees c'>) <c aes>4 <des bes>2 | % 8
  <c aes>2~ <c aes>8 ees(\upbow^\markup \italic "a tempo" aes c') | % 9
  <c' e'>4. <des' e'>8\staccato <c' e'>\staccato <bes e'>\staccato <aes f'>\staccato <bes g'>\staccato | % 10
  <f c' aes'>4. g'8 <aes f'>4 c'' | % 11
  <ees bes g' bes'>4. <g' a'>8\staccato <g' bes'>\staccato <g' c''>\staccato <ees' des''>\staccato <g' ees''>\staccato | % 12
  <aes ees' c''>4. <ees' bes'>8\staccato <c' aes'>4\tenuto ees\tenuto | % 13
  <c' e'>4. <e' des''>8 <e' c''>4 <g e'> | % 14
  <e' c''>8( <g' bes'>) <c' aes'>( <bes g'>) <aes f'>4 <f' c''> | % 15
  <g' bes'>4. <g' b'>8 <aes' c''>4 <f' d''>_\markup \italic "rit." | % 16
  <ees' ees''>2( <ees' des''!>4)\fermata ees\upbow^\markup \italic "a tempo" | % 17
  <c aes>4 \voiceOne bes8( c') \oneVoice <c' ees'>4 <ees' c''> | % 18
  <ees' bes'>8([ <c' aes'>)] \voiceOne ees'([ f')] \oneVoice <c' aes'>4 <bes g'> | % 19
  <ees' des''>4 \voiceOne c''8( des'') \oneVoice <g ees'>4 <ees' ees''> | % 20
  <g'_4 des''^3>4 \voiceOne bes'8( b') \oneVoice <ees' c''>2 | % 21
  <ees' ees''>4 \voiceOne aes'8( ees') \oneVoice <ees c'>4 <c' ees'> | % 22
  <ees' c''>8(_\markup \italic "rit." <g' ees''>) <g' e''>( <bes g'>) <f'_2 f''^4>2 | % 23
  <g' ees''>4 <f' des''> <ees' c''> <c' aes'> | % 24
  <c' ees'>8\tenuto <ees c'>\tenuto <c aes>4 <des bes>2 | % 25
  <c aes>2. r4 \bar "|." % 26
}

"viola-212-lower" = \absolute {
  \key aes \major \time 4/4
  \voiceTwo
  s4 ees4 s2 | % 1
  s4 c'4 s2 | % 2
  s4 bes8( c') s2 | % 3
  s1 | % 4
  s4 c'4 s2 | % 5
  s4 f'4 s2 | % 6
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
  s4 ees4 s2 | % 18
  s4 c'4 s2 | % 19
  s4 ees'4 s2 | % 20
  s4 g'4 s2 | % 21
  s4 c'4 s2 | % 22
  s1 | % 23
  s1 | % 24
  s1 | % 25
  s1 \bar "|." % 26
}
