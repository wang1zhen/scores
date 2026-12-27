\version "2.24.4"

"violin-104" = \absolute {
  \clef treble \key d \major \time 4/4
  \tempo "Moderato"
  <d' d''>4\f\tenuto <a' fis''>\tenuto <d' d''>\tenuto <d' a'>\tenuto | % 1
  \voiceOne e''4^4 \oneVoice <a' g''> \voiceOne e'' \oneVoice <e' a'> | % 2
  <a' fis''>4 <a' a''> <a' fis''> <d' d''> | % 3
  <a' b''>4( <a' a''>) <cis'' e''>2 | % 4
  <a' fis''>4 <a' a''> <a' fis''> <d' d''> | % 5
  <a' g''>4 <a' a''> <a' g''> \voiceOne e'' | % 6
  \oneVoice <cis'' e''>4 <d'' e''> <cis'' e''> <a' b''> | % 7
  <a' a''>4( <cis'' e''>) <a' fis''>2 | % 8
  <a' g''>4 <a' fis''> <a' e''> <e' a'> | % 9
  <a' b''>4 <a' a''> <a' fis''> <d' a'> | % 10
  <a' g''>4 <a' fis''> <a' e''> <d' d''> | % 11
  <d' cis''>4( <d' b'>) <d' a'>2 | % 12
  <d' d''>4 <a' fis''> <d' d''> <d' a'> | % 13
  \voiceOne e''4^4 \oneVoice <a' g''> \voiceOne e'' \oneVoice <e' a'> | % 14
  <a' fis''>4 <a' a''> <a' fis''> <d' d''> | % 15
  <a' b''>4\tenuto <cis'' e''>\tenuto <d' d''>2 \bar "|." % 16
}

"violin-104-lower" = \absolute {
  \key d \major \time 4/4
  \voiceTwo
  s1 | % 1
  e''4_0 s4 e''4 s4 | % 2
  s1 | % 3
  s1 | % 4
  s1 | % 5
  s2. e''4 | % 6
  s1 | % 7
  s1 | % 8
  s1 | % 9
  s1 | % 10
  s1 | % 11
  s1 | % 12
  s1 | % 13
  e''4_0 s4 e''4 s4 | % 14
  s1 | % 15
  s1 \bar "|." % 16
}
