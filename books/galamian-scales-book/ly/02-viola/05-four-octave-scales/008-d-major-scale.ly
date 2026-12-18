\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef alto \key d \major
    d4 e fis g a b cis' d'
    \bar "|"
    e' fis' g'^1 a'_1 b' cis'' d'' e''
    \bar "|"
    \clef treble fis''^\markup \fontsize #-3 \bold \center-column { \groupFinger "(3" "1" } g''^\markup \fontsize #-3 \bold \center-column { "1" \transparent "1" } a''^1_1 b''^\markup \fontsize #-3 \bold \center-column { \groupFinger "3)" \transparent "1" } cis'''^1 d'''_1 e'''^1 fis'''
    \bar "|"
    g'''^1_1 a''' b''' cis'''' d''''^4_4 cis''''^4_4 b''' a'''
    \bar "|"
    \break

    \clef treble \key d \major
    g''' fis'''^3_3 e''' d''' cis'''^3_3 b'' a'' g''^\markup \fontsize #-3 \bold \center-column { "A" "4" }_3
    \bar "|"
    \clef alto fis'' e'' d'' cis''^2 b' a' g' fis'^2
    \bar "|"
    e' d' cis'_3 b a g fis e
    \bar "||"
  }
}
