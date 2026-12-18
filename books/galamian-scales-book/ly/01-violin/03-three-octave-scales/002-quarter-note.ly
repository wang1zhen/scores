\version "2.24.4"
\include "ly/shared/violin-three-octave-scales.ily"

\layout {
  \context {
    \RhythmicStaff
    \remove "Staff_symbol_engraver"
    \remove "Clef_engraver"
    \remove "Time_signature_engraver"
  }
}

\score {
  \new RhythmicStaff { e'4 }
}
