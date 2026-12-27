\version "2.24.4"

"viola-105" = \absolute {
  \clef alto \key g \major \time 4/4
  \tempo "Allegretto"
  <b d'>4\mf <g d'> \voiceOne e'8( fis') g'( e') | % 1
  \oneVoice <b d'>4 <g d'> \voiceOne d' d' | % 2
  \holdAbove "3" \oneVoice <c' d'>4\startTextSpan <d' a'^0> \voiceOne d'\stopTextSpan d' | % 3
  \oneVoice <c' d'>4 <d' a'^0> \voiceOne b'8( a') b'( a') | % 4
  \oneVoice <g g'>4 <b d'> \voiceOne e'8( fis') g'( e') | % 5
  \oneVoice <b d'>4 <g g'> \voiceOne b'8( c'') d''( b') | % 6
  \oneVoice <d' a'>4 <d' d''> \voiceOne a'8( d'') cis''( e'') | % 7
  \oneVoice <d' d''>4_\markup \italic "rit." <d' c''!> \voiceOne <d' b'>8(^\markup \italic "a tempo" <g g'>) a'(^4 fis') | % 8
  \oneVoice <g g'>4 <g d'> \voiceOne e'8( fis') g'( e') | % 9
  \oneVoice <g d'>4 \voiceOne d'^4 d' d' | % 10
  \holdAbove "3" \oneVoice <c' d'>4\startTextSpan <d' a'^0> \voiceOne c'8(\stopTextSpan a')^0 b'( a') | % 11
  \oneVoice <g g'>4 <g d'> \voiceOne <g g'>8( <d' b'>) a'( c'') | % 12
  \oneVoice <d' b'>4 <d' d''> \voiceOne g'8( fis') e'( d') | % 13
  \oneVoice <g e'>4 <e' a'> \voiceOne c''8( b') a'( b') | % 14
  \oneVoice <d' c''>4 <d' d''> <g g'> <g g'>8.( <g g'>16)\staccato | % 15
  <g g'>2. r4 \bar "|." % 16
}

"viola-105-lower" = \absolute {
  \key g \major \time 4/4
  \voiceTwo
  s2 g4 g | % 1
  s2 b8(_2 ais)_1 b(_2 g) | % 2
  s2 c'8( b) c'( a) | % 3
  s2 d'4 d' | % 4
  s2 g4 g | % 5
  s2 d'4 d' | % 6
  s2 d'4 d' | % 7
  s2. g4 | % 8
  s2 g4 g | % 9
  s4 d'4_0 c'8( b) c'( a) | % 10
  s2 d'4 d' | % 11
  s2. d'4 | % 12
  s2 g4 g | % 13
  s2 d'4 d' | % 14
  s1 | % 15
  s1 \bar "|." % 16
}
