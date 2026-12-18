\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    \set Staff.extraNatural = ##f
    \override Staff.OttavaBracket.outside-staff-priority = #500
    \clef treble \key aes \major
    aes4 bes c' des' ees' f' g' aes'
    \bar "|"
    bes' c'' des''^1 ees''_1 f'' g'' aes'' bes''
    \bar "|"
    c'''^1 des''' ees'''^1_1 f''' \ottava #1 g'''^1 aes'''_1 bes'''^1 c''''
    \bar "|"
    des''''^1_1 ees'''' f'''' g'''' aes''''^4_4 g''''^4_4 f'''' ees''''
    \bar "|"
    \break

    \clef treble \key aes \major
    des'''' c''''^3_3 bes''' aes''' g'''^3_3 \ottava #0 f''' ees''' des'''^4_3
    \bar "|"
    c''' bes'' aes'' g''^2 f'' ees'' des'' c''
    \bar "|"
    bes' aes' g'_3 f' ees' des' c' bes
    \bar "||"
  }
}
