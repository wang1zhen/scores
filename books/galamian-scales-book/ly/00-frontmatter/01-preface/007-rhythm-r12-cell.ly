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
    e'4
    e'8[ e'8]
    \tuplet 3/2 { e'8[ e'8 e'8] }
    \tuplet 6/4 { e'16[ e'16 e'16 e'16 e'16 e'16] }
  }
}
