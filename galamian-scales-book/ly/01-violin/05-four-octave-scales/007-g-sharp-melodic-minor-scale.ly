\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef treble \key gis \minor
    gis4 ais^2_\markup \fingerRows "" "2" b^3_\markup \fingerRows "" "3" cis' dis' eis'^2_\markup \fingerRows "" "2" fisis'^3_\markup \fingerRows "" "3" gis'
    \bar "|"
    ais'^1_\markup \fingerRows "" "1" b'^2 cis''^1_\markup \fingerRows "" "3" dis''_1 eis'' fisis'' gis'' ais''
    \bar "|"
    b''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "1" } cis'''^\markup \fontsize #-3 \bold \center-column { "1" \transparent "1" } dis'''^1_1 eis'''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" } fisis'''^1 \ottava #1 gis'''_1 ais'''^1 b'''
    \bar "|"
    cis''''^1_1 dis'''' eis'''' fisis'''' gis''''^4_4 fis''''^3_3 e''''^2 dis''''^3_3
    \bar "|"
    \break

    \clef treble \key gis \minor
    cis'''' b''' ais'''^3_3 gis''' \ottava #0 fis''' e'''^4_4 dis''' cis'''
    \bar "|"
    b'' ais''^2_3 gis'' fis'' e'' dis'' cis'' b'
    \bar "|"
    ais'_1 gis'_4 fis' e' dis' cis' b ais^2
    \bar "||"
  }
}
