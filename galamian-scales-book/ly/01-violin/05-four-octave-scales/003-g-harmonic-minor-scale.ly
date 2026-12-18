\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef treble \key g \minor
    g4 a bes c' d'^0 ees' fis' g'
    \bar "|"
    a'_0 bes' c'' d''_1 ees''^1 fis'' g'' a''
    \bar "|"
    bes'' c''' d'''_1 ees'''^1 fis''' \ottava #1 g'''^1_1 a''' bes'''^1
    \bar "|"
    c''''_1 d''''^1 ees'''' fis'''' g''''^3_4 fis''''^3_4 ees'''' d''''^3
    \bar "|"
    \break

    \clef treble \key g \minor
    c'''' bes'''_3 a'''^3 g''' \ottava #0 fis'''_3 ees'''^3 d''' c'''_3
    \bar "|"
    bes''^4 a'' g'' fis'' ees'' d'' c'' bes'
    \bar "|"
    a' g' fis'_2 ees' d' c' bes a
    \bar "||"
  }
}
