\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    \clef treble \key b \major ais4 b cis' dis' e' fis' gis' ais' \bar "|" b' cis'' dis'' e'' fis''
    gis'' ais'' b'' s4^\etcMark \bar "||" \key c \minor aes b c' d' ees' f' g' aes' \bar "|" b' c''
    d'' ees'' f'' g'' aes'' b'' s4^\etcMark \bar "||"
  }
}
