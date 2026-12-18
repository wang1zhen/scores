\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef alto \key cis \minor
    cis4 dis^2_2 e^3_3 fis gis ais^2_2 bis^3_3 cis'
    \bar "|"
    dis'^1_1 e'^2 fis'^1_3 gis'_1 ais' bis' cis'' dis''
    \bar "|"
    \clef treble e''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "1" } fis''^\markup \fontsize #-3 \bold \center-column { "1" \transparent "1" } gis''^1_1 ais''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" } bis''^1 cis'''_1 dis'''^1 e'''
    \bar "|"
    fis'''^1_1 gis''' ais''' bis''' cis''''^4_4 b'''^3_3 a'''^2 gis'''^3_3
    \bar "|"
    \break

    \clef treble \key cis \minor
    fis''' e''' dis'''^3_3 cis''' b'' a''^4_4 gis'' fis''
    \bar "|"
    \clef alto e'' dis''^2_3 cis'' b' a' gis' fis' e'
    \bar "|"
    dis'_1 cis'_4 b a gis fis e dis^2
    \bar "||"
  }
}
