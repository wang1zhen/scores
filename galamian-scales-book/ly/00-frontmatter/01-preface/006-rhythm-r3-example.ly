\version "2.24.4"
\include "ly/shared/preface.ily"
\score {
  \new RhythmicStaff \with {
    \remove "Staff_symbol_engraver"
    \remove "Clef_engraver"
    \remove "Time_signature_engraver"
    \remove "Bar_engraver"
  } {
    \cadenzaOn
    \stemUp
    e'8.[ e'16 e'8] e'8.[ e'16 e'8]
  }
}
