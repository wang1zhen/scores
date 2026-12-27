\version "2.24.4"

"violin-201" = \absolute {
  \clef treble \key g \major \time 4/4
  \tempo "Marziale"
  <g' b'>4\f\downbow <g' b'>8.( <g' b'>16)\staccato <b g'>4 <g' b'> | % 1
  <d' d''>4 <b' g''>8.( <b' g''>16)\staccato <d'' b''>2 | % 2
  <g' b'>4\upbow <g' b'>8.(\downbow <g' b'>16)\staccato <b g'>4 <g' b'> | % 3
  <d' d''>4 <b' g''>8.( <b' g''>16)\staccato <d'' b''>2 | % 4
  <a' c'''>4 <c'' a''>8.( <c'' a''>16)\staccato <a' fis''>4 <d' d''> | % 5
  <d'' b''>4 <b' g''>8.( <b' g''>16)\staccato <d' d''>4 <d' b'> | % 6
  <fis' a'>4 <fis' d''>8.( <fis' d''>16)\staccato <a' fis''>4 <a' b''> | % 7
  \voiceOne a''8( g'' fis'' e'') d''( c'' b' a') | % 8
  \oneVoice <b g'>4\downbow <g' b'>8.(\upbow <g' b'>16)\staccato <g' d''>4 <b' g''> | % 9
  <d'' b''>4 <b' g''>8.( <b' g''>16)\staccato <d' d''>2 | % 10
  <a fis'>4\upbow <fis' c''^1>8.(\downbow <fis' c''>16)\staccato <fis' d''>4 <a' fis''> | % 11
  <a' c'''>4 <c'' a''>8.( <c'' a''>16)\staccato <a' fis''>2 | % 12
  <b' g''>4 <d' d''>8.( <d' d''>16)\staccato <g' b'>4 <b g'> | % 13
  <c'' a''>4 <a' fis''>8.( <a' fis''>16)\staccato <fis' d''>4 <a fis'> | % 14
  <d'' b''>4 <b' g''>8.(_\markup \italic "rit." <b' g''>16)\staccato <a' c'''>4 <c' e'>\fermata | % 15
  <a fis'>4^\markup \italic "a tempo" <a d'>8. <a a'>16\staccato <b g'>2\upbow | % 16
  <a fis'>4\downbow <d' a'>8.( <d' a'>16)\staccato <fis'_3 c''^2>4 <c'' fis''> | % 17
  <c'' e''>4 <c'' a''>8.( <c'' fis''>16)\staccato <b' e''>4 <d' d''> | % 18
  <a fis'>4 <d' a'>8.( <d' a'>16)\staccato <fis'_3 c''^2>4 <c'' fis''> | % 19
  <c'' e''>4\downbow <fis'_3 c''>8.\upbow <e' c''>16\staccato\downbow <d' b'>2\upbow | % 20
  <d'' b''>4 <b' g''>8.( <b' g''>16)\staccato <d' d''>4 <d' b'> | % 21
  <c'' a''>4 <a' fis''>8.( <a' fis''>16)\staccato <fis' d''>4 <d' a'> | % 22
  <b' b''>4 <b' g''>8.(_\markup \italic "rit." <b' g''>16)\staccato <a' c'''>4 <e' c''>\fermata\tenuto | % 23
  <d' d''>4^\markup \italic "a tempo" <d'' c'''>8.( <a' fis''>16)\staccato <b' g''>4\fermata <g d'>\stopped_"pizz. l.h." \bar "|." % 24
}

"violin-201-lower" = \absolute {
  \key g \major \time 4/4
  \voiceTwo
  s1 | % 1
  s1 | % 2
  s1 | % 3
  s1 | % 4
  s1 | % 5
  s1 | % 6
  s1 | % 7
  a'2 d' | % 8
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
  s1 | % 23
  s1 \bar "|." % 24
}
