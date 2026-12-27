\version "2.24.4"

"violin-212" = \absolute {
  \clef treble \key ees \major \time 4/4
  \tempo "Andante"
  <g ees'>4\p\downbow \voiceOne f'8( g') \oneVoice <g' bes'>4 <bes' g''> | % 1
  <bes' f''>8([ <g' ees''>)] \voiceOne bes'([ c'')] \oneVoice <g' ees''>4 <f' d''> | % 2
  <bes' aes''>4 \voiceOne bes' \oneVoice <d' bes'> <bes aes'> | % 3
  <aes' c''>4 <c'' f''>8( <aes' c''>) <fis'_3 c''^2>4 <g' bes'> | % 4
  <bes' g''>4 \voiceOne ees''8( bes') \oneVoice <bes g'>4 <g' bes'> | % 5
  <bes' g''>8(\<[ <d'' bes''>)] \voiceOne bes''([ a'')] \oneVoice <c'' aes''!>2\! | % 6
  <d'' bes''>4\> <c'' aes''> <bes' g''> <g' ees''>\! | % 7
  <g' bes'>8(_\markup \italic "rit." <bes g'>) <g ees'>4 <aes f'>2 | % 8
  <g ees'>2~ <g ees'>8 bes(\upbow^\markup \italic "a tempo" ees' g') | % 9
  <g' b'>4. <aes' b'>8\staccato <g' b'>\staccato <f' b'>\staccato <ees' c''>\staccato <f' d''>\staccato | % 10
  <c' g' ees''>4. d''8 <ees' c''>4 g'' | % 11
  <bes f' d'' f''>4. <d'' e''>8\staccato <d'' f''>\staccato <d'' g''>\staccato <bes' aes''>\staccato <d'' bes''>\staccato | % 12
  <ees' bes' g''>4. <bes' f''>8\staccato <g' ees''>4\tenuto bes\tenuto | % 13
  <g' b'>4. <b' aes''>8 <b' g''>4 <d' b'> | % 14
  <b' g''>8( <d'' f''>) <g' ees''>( <f' d''>) <ees' c''>4 <c'' g''> | % 15
  <d'' f''>4. <d'' fis''>8 <ees'' g''>4 <c'' a''>_\markup \italic "rit." | % 16
  <bes' bes''>2( <bes' aes''!>4)\fermata bes\upbow^\markup \italic "a tempo" | % 17
  <g ees'>4 \voiceOne f'8( g') \oneVoice <g' bes'>4 <bes' g''> | % 18
  <bes' f''>8([ <g' ees''>)] \voiceOne bes'([ c'')] \oneVoice <g' ees''>4 <f' d''> | % 19
  <bes' aes''>4 \voiceOne g''8( aes'') \oneVoice <d' bes'>4 <bes' bes''> | % 20
  <d''_4 aes''^3>4 \voiceOne f''8( fis'') \oneVoice <bes' g''>2 | % 21
  <bes' bes''>4 \voiceOne ees''8( bes') \oneVoice <bes g'>4 <g' bes'> | % 22
  <bes' g''>8(_\markup \italic "rit." <d'' bes''>) <d'' b''>( <f' d''>) <c''_2 c'''^4>2 | % 23
  <d'' bes''>4 <c'' aes''> <bes' g''> <g' ees''> | % 24
  <g' bes'>8\tenuto <bes g'>\tenuto <g ees'>4 <aes f'>2 | % 25
  <g ees'>2. r4 \bar "|." % 26
}

"violin-212-lower" = \absolute {
  \key ees \major \time 4/4
  \voiceTwo
  s4 bes4 s2 | % 1
  s4 g'4 s2 | % 2
  s4 f'8( g') s2 | % 3
  s1 | % 4
  s4 g'4 s2 | % 5
  s4 c''4 s2 | % 6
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
  s4 bes4 s2 | % 18
  s4 g'4 s2 | % 19
  s4 bes'4 s2 | % 20
  s4 d''4 s2 | % 21
  s4 g'4 s2 | % 22
  s1 | % 23
  s1 | % 24
  s1 | % 25
  s1 \bar "|." % 26
}
