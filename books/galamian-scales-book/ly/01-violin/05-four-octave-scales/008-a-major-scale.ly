\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef treble \key a \major
    a4 b cis' d' e' fis' gis' a'
    \bar "|"
    b' cis'' d''^1 e''_1 fis'' gis'' a'' b''
    \bar "|"
    cis'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "1" } d'''^\markup \fontsize #-3 \bold \center-column { "1" \transparent "1" } e'''^1_1 fis'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" } \ottava #1 gis'''^1 a'''_1 b'''^1 cis''''
    \bar "|"
    d''''^1_1 e'''' fis'''' gis'''' a''''^4_4 gis''''^4_4 fis'''' e''''
    \bar "|"
    \break

    \clef treble \key a \major
    d'''' cis''''^3_3 b''' a''' gis'''^3_3 \ottava #0 fis''' e''' d'''^\markup \fontsize #-3 \bold \center-column { "E" "4" }_3
    \bar "|"
    cis''' b'' a'' gis''^2 fis'' e'' d'' cis''
    \bar "|"
    b' a' gis'_3 fis' e' d' cis' b
    \bar "||"
  }
}
