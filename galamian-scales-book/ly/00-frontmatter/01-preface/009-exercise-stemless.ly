\version "2.24.4"
\include "ly/shared/preface.ily"
\score {
  \new Staff \with {
    \remove "Time_signature_engraver"
  } \relative c' {
    \clef treble
    \key g \major
    \cadenzaOn
    \omit Stem
    \omit Flag
    g4 b a g a b c d e fis g a
    \bar "|"
  }
}
