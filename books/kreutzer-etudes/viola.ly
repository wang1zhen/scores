\version "2.24.4"
\include "../shared/solo.ily"

\header {
  tagline = ##f
}

\include "ly/viola/01.ily"
\include "ly/viola/02.ily"
\include "ly/viola/03.ily"
\include "ly/viola/04.ily"
\include "ly/viola/05.ily"
\include "ly/viola/06.ily"
\include "ly/viola/07.ily"
\include "ly/viola/08.ily"
\include "ly/viola/09.ily"
\include "ly/viola/10.ily"
\include "ly/viola/11.ily"
\include "ly/viola/12.ily"
\include "ly/viola/13.ily"
\include "ly/viola/14.ily"
\include "ly/viola/15.ily"
\include "ly/viola/16.ily"
\include "ly/viola/17.ily"
\include "ly/viola/18.ily"
\include "ly/viola/19.ily"
\include "ly/viola/20.ily"
\include "ly/viola/21.ily"
\include "ly/viola/22.ily"
\include "ly/viola/23.ily"
\include "ly/viola/24.ily"
\include "ly/viola/25.ily"
\include "ly/viola/26.ily"
\include "ly/viola/27.ily"
\include "ly/viola/28.ily"
\include "ly/viola/29.ily"
\include "ly/viola/30.ily"
\include "ly/viola/31.ily"
\include "ly/viola/32.ily"
\include "ly/viola/33.ily"
\include "ly/viola/34.ily"
\include "ly/viola/35.ily"
\include "ly/viola/36.ily"
\include "ly/viola/37.ily"
\include "ly/viola/38.ily"
\include "ly/viola/39.ily"
\include "ly/viola/40.ily"
\include "ly/viola/41.ily"
\include "ly/viola/42.ily"

\score {
  \new Staff \"viola-01"
  \header { number = "1" }
  \layout { \pagesAt #'(89) }
}

\score {
  \new Staff \"viola-02-bowings"
  \header { number = "2" }
  \bowingLayout
}
\score {
  \new Staff \"viola-02"
  \layout { \pagesAt #'(11) }
}

\score {
  \new Staff \"viola-03-bowings"
  \header { number = "3" }
  \bowingLayout
}
\score {
  \new Staff \"viola-03"
  \layout { \pagesAt #'(7) }
}

\score {
  \new Staff \"viola-04"
  \header { number = "4" }
  \layout { \pagesAt #'(21) }
}

\score {
  \new Staff \"viola-05-bowings"
  \header { number = "5" }
  \bowingLayout
}
\score {
  \new Staff \"viola-05"
  \layout { \pagesAt #'(7) }
}

\score {
  \new Staff \"viola-06-bowings"
  \header { number = "6" }
  \bowingLayout
}
\score {
  \new Staff \"viola-06"
  \layout { \pagesAt #'(10) }
}

\score {
  \new Staff \"viola-07-bowings"
  \header { number = "7" breakbefore = ##t }
  \bowingLayout
}
\score {
  \new Staff \"viola-07"
  \layout { \pagesAt #'(35) }
}

\score {
  \new Staff \"viola-08-bowings"
  \header { number = "8" }
  \bowingLayout
}
\score {
  \new Staff \"viola-08"
  \layout { \pagesAt #'(10 46) }
}

\score {
  \new Staff \"viola-09"
  \header { number = "9" }
  \layout { \pagesAt #'(23 64) }
}

\score {
  \new Staff << \new Voice \"viola-10" \new Voice \"viola-10-lower" >>
  \header { number = "10" breakbefore = ##t }
  \layout { \pagesAt #'(19) }
}

\score {
  \new Staff \"viola-11-bowings"
  \header { number = "11" breakbefore = ##t }
  \bowingLayout
}
\score {
  \new Staff \"viola-11"
  \layout { \pagesAt #'(25) }
}

\score {
  \new Staff \"viola-12"
  \header { number = "12" }
  \layout { \pagesAt #'(22) }
}

\score {
  \new Staff \"viola-13"
  \header { number = "13" }
  \layout { \pagesAt #'(13 35) }
}

\score {
  \new Staff \"viola-14-bowings"
  \header { number = "14" }
  \bowingLayout
}
\score {
  \new Staff << \new Voice \"viola-14" \new Voice \"viola-14-lower" \new Voice \"viola-14-middle" >>
  \layout { \pagesAt #'(7 35 61) }
}

\score {
  \new Staff \"viola-15-bowings"
  \header { number = "15" breakbefore = ##t }
  \bowingLayout
}
\score {
  \new Staff \"viola-15"
  \layout { \pagesAt #'(22) }
}

\score {
  \new Staff \"viola-16-bowings"
  \header { number = "16" }
  \bowingLayout
}
\score {
  \new Staff \"viola-16"
  \layout { \pagesAt #'(13 39) }
}

\score {
  \new Staff \"viola-17-bowings"
  \header { number = "17" }
  \bowingLayout
}
\score {
  \new Staff \"viola-17"
  \layout { \pagesAt #'(13 43) }
}

\score {
  \new Staff \"viola-18"
  \header { number = "18" }
  \layout { \pagesAt #'(4 23 46) }
}

\score {
  \new Staff << \new Voice \"viola-19" \new Voice \"viola-19-lower" >>
  \header { number = "19" }
  \layout { \pagesAt #'(16 41 61) }
}

\score {
  \new Staff \"viola-20"
  \header { number = "20" }
  \layout { \pagesAt #'(8 28) }
}

\score {
  \new Staff \"viola-21"
  \header { number = "21" breakbefore = ##t }
  \layout { \pagesAt #'(26) }
}

\score {
  \new Staff \"viola-22"
  \header { number = "22" }
  \layout { \pagesAt #'(9 27 45) }
}

\score {
  \new Staff \"viola-23"
  \header { number = "23" }
  \layout { \pagesAt #'(8 20 33) }
}

\score {
  \new Staff \"viola-24-bowings"
  \header { number = "24" }
  \bowingLayout
}
\score {
  \new Staff \"viola-24"
  \layout { \pagesAt #'(8) }
}

\score {
  \new Staff \"viola-25"
  \header { number = "25" breakbefore = ##t }
  \layout { \pagesAt #'(23) }
}

\score {
  \new Staff \"viola-26"
  \header { number = "26" breakbefore = ##t }
  \layout { \pagesAt #'(25 48) }
}

\score {
  \new Staff \"viola-27"
  \header { number = "27" }
  \layout { \pagesAt #'(17 40) }
}

\score {
  \new Staff << \new Voice \"viola-28" \new Voice \"viola-28-lower" >>
  \header { number = "28" breakbefore = ##t }
  \layout { \pagesAt #'(30 56) }
}

\score {
  \new Staff \"viola-29"
  \header { number = "29" }
  \layout { \pagesAt #'(15 37 59) }
}

\score {
  \new Staff \"viola-30"
  \header { number = "30" }
  \layout { \pagesAt #'(11 34 54 76) }
}

\score {
  \new Staff \"viola-31"
  \header { number = "31" }
  \layout { \pagesAt #'(11 29 49 71) }
}

\score {
  \new Staff << \new Voice \"viola-32" \new Voice \"viola-32-lower" >>
  \header { number = "32" breakbefore = ##t }
  \layout { \pagesAt #'(32) }
}

\score {
  \new Staff \"viola-33"
  \header { number = "33" }
  \layout { \pagesAt #'(29) }
}

\score {
  \new Staff << \new Voice \"viola-34" \new Voice \"viola-34-lower" >>
  \header { number = "34" }
  \layout { \pagesAt #'(7 26 47) }
}

\score {
  \new Staff << \new Voice \"viola-35" \new Voice \"viola-35-lower" >>
  \header { number = "35" }
  \layout { \pagesAt #'(18 55 89) }
}

\score {
  \new Staff \"viola-36"
  \header { number = "36" }
  \layout { \pagesAt #'(32) }
}

\score {
  \new Staff \"viola-37"
  \header { number = "37" breakbefore = ##t }
  \layout { \pagesAt #'(26) }
}

\score {
  \new Staff << \new Voice \"viola-38" \new Voice \"viola-38-lower" >>
  \header { number = "38" breakbefore = ##t }
  \layout { \pagesAt #'(25 52) }
}

\score {
  \new Staff << \new Voice \"viola-39" \new Voice \"viola-39-lower" >>
  \header { number = "39" breakbefore = ##t }
  \layout { \pagesAt #'(52 105 154) }
}

\score {
  \new Staff \"viola-40"
  \header { number = "40" }
  \layout { \pagesAt #'(28 93) }
}

\score {
  \new Staff << \new Voice \"viola-41" \new Voice \"viola-41-lower" \new Voice \"viola-41-middle" >>
  \header { number = "41" }
  \layout { \pagesAt #'(26 68) }
}

\score {
  \new Staff << \new Voice \"viola-42" \new Voice \"viola-42-lower" >>
  \header { number = "42" }
  \layout { \pagesAt #'(26 73) }
}
