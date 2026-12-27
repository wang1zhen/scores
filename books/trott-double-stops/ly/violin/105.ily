\version "2.24.4"

"violin-105" = \absolute {
  \clef treble \key d \major \time 4/4
  \tempo "Allegretto"
  <fis' a'>4\mf <d' a'> \voiceOne b'8( cis'') d''( b') | % 1
  \oneVoice <fis' a'>4 <d' a'> \voiceOne a' a' | % 2
  \holdAbove "3" \oneVoice <g' a'>4\startTextSpan <a' e''^0> \voiceOne a'\stopTextSpan a' | % 3
  \oneVoice <g' a'>4 <a' e''^0> \voiceOne fis''8( e'') fis''( e'') | % 4
  \oneVoice <d' d''>4 <fis' a'> \voiceOne b'8( cis'') d''( b') | % 5
  \oneVoice <fis' a'>4 <d' d''> \voiceOne fis''8( g'') a''( fis'') | % 6
  \oneVoice <a' e''>4 <a' a''> \voiceOne e''8( a'') gis''( b'') | % 7
  \oneVoice <a' a''>4_\markup \italic "rit." <a' g''!> \voiceOne <a' fis''>8(^\markup \italic "a tempo" <d' d''>) e''(^4 cis'') | % 8
  \oneVoice <d' d''>4 <d' a'> \voiceOne b'8( cis'') d''( b') | % 9
  \oneVoice <d' a'>4 \voiceOne a'^4 a' a' | % 10
  \holdAbove "3" \oneVoice <g' a'>4\startTextSpan <a' e''^0> \voiceOne g'8(\stopTextSpan e'')^0 fis''( e'') | % 11
  \oneVoice <d' d''>4 <d' a'> \voiceOne <d' d''>8( <a' fis''>) e''( g'') | % 12
  \oneVoice <a' fis''>4 <a' a''> \voiceOne d''8( cis'') b'( a') | % 13
  \oneVoice <d' b'>4 <b' e''> \voiceOne g''8( fis'') e''( fis'') | % 14
  \oneVoice <a' g''>4 <a' a''> <d' d''> <d' d''>8.( <d' d''>16)\staccato | % 15
  <d' d''>2. r4 \bar "|." % 16
}

"violin-105-lower" = \absolute {
  \key d \major \time 4/4
  \voiceTwo
  s2 d'4 d' | % 1
  s2 fis'8(_2 eis')_1 fis'(_2 d') | % 2
  s2 g'8( fis') g'( e') | % 3
  s2 a'4 a' | % 4
  s2 d'4 d' | % 5
  s2 a'4 a' | % 6
  s2 a'4 a' | % 7
  s2. d'4 | % 8
  s2 d'4 d' | % 9
  s4 a'4_0 g'8( fis') g'( e') | % 10
  s2 a'4 a' | % 11
  s2. a'4 | % 12
  s2 d'4 d' | % 13
  s2 a'4 a' | % 14
  s1 | % 15
  s1 \bar "|." % 16
}
