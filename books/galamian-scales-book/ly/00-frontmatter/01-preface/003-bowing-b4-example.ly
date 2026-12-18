\version "2.24.4"
\include "ly/shared/preface.ily"
\score {
  \new Staff \with {
    \remove "Staff_symbol_engraver"
    \remove "Clef_engraver"
    \remove "Time_signature_engraver"
    \remove "Bar_engraver"
  } \relative e' {
    \cadenzaOn
    \slurUp
    \omit Stem
    \omit Flag
    e4( e e) e^\tenuto e( e e) e^\tenuto
  }
}
