\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef treble \key a \minor
    a4 b c'^1_3 d' e' f' gis' a'
    \bar "|"
    b' c'' d'' e''_1 f''^1 gis'' a'' b''
    \bar "|"
    c''' d''' e'''_1 f'''^1 \ottava #1 gis''' a'''^1_1 b''' c''''^1
    \bar "|"
    d''''_1 e''''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "1" } f''''^\markup \fontsize #-3 \bold \center-column { \groupFinger "2)" \transparent "1" } gis'''' a''''^3_4 gis''''^3_4 f'''' e''''^3
    \bar "|"
    \break

    \clef treble \key a \minor
    d'''' c''''_3 b'''^3 a''' \ottava #0 gis'''_3 f'''^3 e''' d'''_3
    \bar "|"
    c'''^4 b'' a'' gis'' f'' e'' d'' c''
    \bar "|"
    b' a' gis'_\markup \fontsize #-3 \bold \center-column { "3" \groupFinger "(4" } f'_\markup \fontsize #-3 \bold \center-column { \transparent "1" \groupFinger "2)" } e'^1 d' c' b
    \bar "||"
  }
}
