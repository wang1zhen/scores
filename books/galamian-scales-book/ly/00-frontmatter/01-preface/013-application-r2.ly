\version "2.24.4"
\include "ly/shared/preface.ily"
\score {
  \new Staff \relative c' {
    \clef treble
    \key g \major
    \time 2/4
    \stemUp
    \slurDown
    g8.\downbow^\markup { \italic "a)" }_\markup { \italic "b)" }( b16\upbow
    a8.\downbow g16\upbow |
    a8. b16 c8. d16 |
    e8. fis16 g8. a16)
    \bar "|"
  }
}
