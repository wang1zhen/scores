\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef alto \key cis \minor
    cis4 dis^2_2 e^3_3 fis gis^1 a^1_1 bis cis'
    \bar "|"
    dis' e' fis' gis'_1 a'^1 bis' cis'' dis''
    \bar "|"
    \clef treble e'' fis'' gis''_1 a''^1 bis'' cis'''^1_1 dis''' e'''^1
    \bar "|"
    fis'''_1 gis'''^1 a''' bis''' cis''''^4_4 bis'''^3_4 a''' gis'''^3
    \bar "|"
    \break

    \clef treble \key cis \minor
    fis''' e'''_3 dis'''^3 cis''' bis''_3 a''^3 gis'' fis''_3
    \bar "|"
    \clef alto e''^\markup \fontsize #-3 \bold \center-column { "A" "4" } dis'' cis'' bis' a' gis' fis' e'
    \bar "|"
    dis' cis' bis_3 a_2 gis^1 fis^4_4 e dis
    \bar "||"
  }
}
