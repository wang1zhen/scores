\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef treble \key gis \minor
    gis4 ais^2_2 b^3_3 cis' dis'^1 e'^1_1 fisis' gis'
    \bar "|"
    ais' b' cis'' dis''_1 e''^1 fisis'' gis'' ais''
    \bar "|"
    b'' cis''' dis'''_1 e'''^1 fisis''' \ottava #1 gis'''^1_1 ais''' b'''^1
    \bar "|"
    cis''''_1 dis''''^1 e'''' fisis'''' gis''''^3_4 fisis''''^3_4 e'''' dis''''^3
    \bar "|"
    \break

    \clef treble \key gis \minor
    cis'''' b'''_3 ais'''^3 gis''' \ottava #0 fisis'''_3 e'''^3 dis''' cis'''_3
    \bar "|"
    b''^\markup \fontsize #-3 \bold \center-column { "E" "4" } ais'' gis'' fisis'' e'' dis'' cis'' b'
    \bar "|"
    ais' gis' fisis'_3 e'_\markup \fingerRows "" "2" dis'^1 cis'^4_\markup \fingerRows "" "4" b ais
    \bar "||"
  }
}
