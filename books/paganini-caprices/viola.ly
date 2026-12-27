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

\score {
  \new Staff << \new Voice \"viola-01" \new Voice \"viola-01-lower" >>
  \header { number = "1" }
  \layout { \pagesAt #'(15 35 52 69) }
}

\score {
  \new Staff \"viola-02"
  \header { number = "2" }
  \layout { \pagesAt #'(16 43 73) }
}

\score {
  \new Staff << \new Voice \"viola-03" \new Voice \"viola-03-lower" >>
  \header { number = "3" }
  \layout { \pagesAt #'(16 61) }
}

\score {
  \new Staff << \new Voice \"viola-04" \new Voice \"viola-04-lower" >>
  \header { number = "4" breakbefore = ##t }
  \layout { \pagesAt #'(31 52 87 110) }
}

\score {
  \new Staff \"viola-05"
  \header { number = "5" }
  \layout { \pagesAt #'(4 22 46 67) }
}

\score {
  \new Staff << \new Voice \"viola-06" \new Voice \"viola-06-lower" >>
  \header { number = "6" }
  \layout { \pagesAt #'(8 32) }
}

\score {
  \new Staff << \new Voice \"viola-07" \new Voice \"viola-07-lower" >>
  \header { number = "7" breakbefore = ##t }
  \layout { \pagesAt #'(22 43 58) }
}

\score {
  \new Staff << \new Voice \"viola-08" \new Voice \"viola-08-lower" >>
  \header { number = "8" breakbefore = ##t }
  \layout { \pagesAt #'(19 36 50) }
}

\score {
  \new Staff \"viola-09"
  \header { number = "9" breakbefore = ##t }
  \layout { \pagesAt #'(38 76) }
}

\score {
  \new Staff \"viola-10"
  \header { number = "10" breakbefore = ##t }
  \layout { \pagesAt #'(28 48) }
}

\score {
  \new Staff << \new Voice \"viola-11" \new Voice \"viola-11-lower" >>
  \header { number = "11" breakbefore = ##t }
  \layout { \pagesAt #'(25 53 80) }
}

\score {
  \new Staff \"viola-12"
  \header { number = "12" breakbefore = ##t }
  \layout { \pagesAt #'(21 40 60) }
}

\score {
  \new Staff \"viola-13"
  \header { number = "13" }
  \layout { \pagesAt #'(22 62) }
}

\score {
  \new Staff << \new Voice \"viola-14" \new Voice \"viola-14-lower" >>
  \header { number = "14" }
  \layout { \pagesAt #'(24) }
}

\score {
  \new Staff \"viola-15"
  \header { number = "15" }
  \layout { \pagesAt #'(11 28) }
}

\score {
  \new Staff \"viola-16"
  \header { number = "16" }
  \layout { \pagesAt #'(10 34) }
}

\score {
  \new Staff << \new Voice \"viola-17" \new Voice \"viola-17-lower" >>
  \header { number = "17" breakbefore = ##t }
  \layout { \pagesAt #'(18 36) }
}

\score {
  \new Staff \"viola-18"
  \header { number = "18" }
  \layout { \pagesAt #'(24 44) }
}

\score {
  \new Staff \"viola-19"
  \header { number = "19" }
  \layout { \pagesAt #'(18 43) }
}

\score {
  \new Staff << \new Voice \"viola-20" \new Voice \"viola-20-lower" >>
  \header { number = "20" breakbefore = ##t }
  \layout { \pagesAt #'(39) }
}

\score {
  \new Staff << \new Voice \"viola-21" \new Voice \"viola-21-lower" >>
  \header { number = "21" breakbefore = ##t }
  \layout { \pagesAt #'(26 45) }
}

\score {
  \new Staff \"viola-22"
  \header { number = "22" }
  \layout { \pagesAt #'(15 42) }
}

\score {
  \new Staff << \new Voice \"viola-23" \new Voice \"viola-23-lower" >>
  \header { number = "23" }
  \layout { \pagesAt #'(14 30) }
}

\score {
  \new Staff << \new Voice \"viola-24" \new Voice \"viola-24-lower" >>
  \header { number = "24" breakbefore = ##t }
  \layout { \pagesAt #'(50 98 137 172) }
}
