\version "2.24.4"
\include "../shared/solo.ily"

\header {
  tagline = ##f
}

\include "ly/viola/11.ily"
\include "ly/viola/12.ily"
\include "ly/viola/13.ily"
\include "ly/viola/14.ily"
\include "ly/viola/15.ily"
\include "ly/viola/16.ily"
\include "ly/viola/17.ily"
\include "ly/viola/21.ily"
\include "ly/viola/22.ily"
\include "ly/viola/23.ily"
\include "ly/viola/24.ily"
\include "ly/viola/25.ily"
\include "ly/viola/26.ily"
\include "ly/viola/27.ily"
\include "ly/viola/31.ily"
\include "ly/viola/32.ily"
\include "ly/viola/33.ily"
\include "ly/viola/34.ily"
\include "ly/viola/35.ily"
\include "ly/viola/36.ily"
\include "ly/viola/37.ily"
\include "ly/viola/41.ily"
\include "ly/viola/42.ily"
\include "ly/viola/43.ily"
\include "ly/viola/44.ily"
\include "ly/viola/45.ily"
\include "ly/viola/46.ily"
\include "ly/viola/47.ily"
\include "ly/viola/51.ily"
\include "ly/viola/52.ily"
\include "ly/viola/53.ily"
\include "ly/viola/54.ily"
\include "ly/viola/55.ily"
\include "ly/viola/56.ily"
\include "ly/viola/57.ily"
\include "ly/viola/61.ily"
\include "ly/viola/62.ily"
\include "ly/viola/63.ily"
\include "ly/viola/64.ily"
\include "ly/viola/65.ily"
\include "ly/viola/66.ily"
\include "ly/viola/67.ily"

\score {
  \new Staff << \new Voice \"viola-11" \new Voice \"viola-11-lower" >>
  \header { suite = "第一组曲 · BWV 1007" movement = "前奏曲 (Preludio)" }
  \layout { \pagesAt #'(21) }
}

\score {
  \new Staff \"viola-12"
  \header { movement = "阿列曼德舞曲 (Allemanda)" breakbefore = ##t }
  \layout { \pagesAt #'(25) }
}

\score {
  \new Staff \"viola-13"
  \header { movement = "库朗特舞曲 (Corrente)" }
  \layout { \pagesAt #'(26) }
}

\score {
  \new Staff << \new Voice \"viola-14" \new Voice \"viola-14-lower" >>
  \header { movement = "萨拉班德舞曲 (Sarabanda)" }
}

\score {
  \new Staff \"viola-15"
  \header { movement = "小步舞曲之一 (Minuetto I)" breakbefore = ##t }
}

\score {
  \new Staff \"viola-16"
  \header { movement = "小步舞曲之二 (Minuetto II)" }
}

\score {
  \new Staff \"viola-17"
  \header { movement = "吉格舞曲 (Giga)" breakbefore = ##t }
}

\score {
  \new Staff \"viola-21"
  \header { suite = "第二组曲 · BWV 1008" movement = "前奏曲 (Preludio)" breakbefore = ##t }
  \layout { \pagesAt #'(29) }
}

\score {
  \new Staff << \new Voice \"viola-22" \new Voice \"viola-22-lower" >>
  \header { movement = "阿列曼德舞曲 (Allemanda)" breakbefore = ##t }
  \layout { \pagesAt #'(20) }
}

\score {
  \new Staff << \new Voice \"viola-23" \new Voice \"viola-23-lower" >>
  \header { movement = "库朗特舞曲 (Corrente)" }
  \layout { \pagesAt #'(23) }
}

\score {
  \new Staff << \new Voice \"viola-24" \new Voice \"viola-24-lower" >>
  \header { movement = "萨拉班德舞曲 (Sarabanda)" }
}

\score {
  \new Staff << \new Voice \"viola-25" \new Voice \"viola-25-lower" >>
  \header { movement = "小步舞曲之一 (Minuetto I)" breakbefore = ##t }
}

\score {
  \new Staff << \new Voice \"viola-26" \new Voice \"viola-26-lower" >>
  \header { movement = "小步舞曲之二 (Minuetto II)" }
}

\score {
  \new Staff << \new Voice \"viola-27" \new Voice \"viola-27-lower" >>
  \header { movement = "吉格舞曲 (Giga)" breakbefore = ##t }
  \layout { \pagesAt #'(60) }
}
% Keep the few lines of the last page together.
\markup \vspace #32

\score {
  \new Staff << \new Voice \"viola-31" \new Voice \"viola-31-lower" >>
  \header { suite = "第三组曲 · BWV 1009" movement = "前奏曲 (Preludio)" breakbefore = ##t }
  \layout { \pagesAt #'(31 61) }
}

\score {
  \new Staff \"viola-32"
  \header { movement = "阿列曼德舞曲 (Allemanda)" breakbefore = ##t }
  \layout { \pagesAt #'(18) }
}

\score {
  \new Staff \"viola-33"
  \header { movement = "库朗特舞曲 (Corrente)" }
  \layout { \pagesAt #'(25) }
}

\score {
  \new Staff << \new Voice \"viola-34" \new Voice \"viola-34-lower" >>
  \header { movement = "萨拉班德舞曲 (Sarabanda)" breakbefore = ##t }
}

\score {
  \new Staff << \new Voice \"viola-35" \new Voice \"viola-35-lower" >>
  \header { movement = "布列舞曲之一 (Bourrée I)" breakbefore = ##t }
}

\score {
  \new Staff \"viola-36"
  \header { movement = "布列舞曲之二 (Bourrée II)" }
}

\score {
  \new Staff << \new Voice \"viola-37" \new Voice \"viola-37-lower" >>
  \header { movement = "吉格舞曲 (Giga)" breakbefore = ##t }
  \layout { \pagesAt #'(63) }
}

\score {
  \new Staff << \new Voice \"viola-41" \new Voice \"viola-41-lower" >>
  \header { suite = "第四组曲 · BWV 1010" movement = "前奏曲 (Preludio)" breakbefore = ##t }
  \layout { \pagesAt #'(46 80) }
}

\score {
  \new Staff \"viola-42"
  \header { movement = "阿列曼德舞曲 (Allemanda)" }
  \layout { \pagesAt #'(22) }
}

\score {
  \new Staff << \new Voice \"viola-43" \new Voice \"viola-43-lower" >>
  \header { movement = "库朗特舞曲 (Corrente)" }
  \layout { \pagesAt #'(17) }
}

\score {
  \new Staff << \new Voice \"viola-44" \new Voice \"viola-44-lower" >>
  \header { movement = "萨拉班德舞曲 (Sarabanda)" breakbefore = ##t }
}

\score {
  \new Staff \"viola-45"
  \header { movement = "布列舞曲之一 (Bourrée I)" breakbefore = ##t }
  \layout { \pagesAt #'(29) }
}

\score {
  \new Staff << \new Voice \"viola-46" \new Voice \"viola-46-lower" >>
  \header { movement = "布列舞曲之二 (Bourrée II)" }
}

\score {
  \new Staff \"viola-47"
  \header { movement = "吉格舞曲 (Giga)" breakbefore = ##t }
  \layout { \pagesAt #'(32) }
}
% Keep the few lines of the last page together.
\markup \vspace #25

\score {
  \new Staff << \new Voice \"viola-51" \new Voice \"viola-51-lower" >>
  \header { suite = "第五组曲 · BWV 1011" movement = "前奏曲 (Preludio)" breakbefore = ##t }
  \layout { \pagesAt #'(28 96 162) }
}

\score {
  \new Staff << \new Voice \"viola-52" \new Voice \"viola-52-lower" >>
  \header { movement = "阿列曼德舞曲 (Allemanda)" breakbefore = ##t }
  \layout { \pagesAt #'(26) }
}

\score {
  \new Staff << \new Voice \"viola-53" \new Voice \"viola-53-lower" >>
  \header { movement = "库朗特舞曲 (Corrente)" }
  \layout { \pagesAt #'(18) }
}

\score {
  \new Staff \"viola-54"
  \header { movement = "萨拉班德舞曲 (Sarabanda)" }
}

\score {
  \new Staff << \new Voice \"viola-55" \new Voice \"viola-55-lower" >>
  \header { movement = "加沃特舞曲之一 (Gavotta I)" }
  \layout { \pagesAt #'(17) }
}

\score {
  \new Staff \"viola-56"
  \header { movement = "加沃特舞曲之二 (Gavotta II)" }
}

\score {
  \new Staff \"viola-57"
  \header { movement = "吉格舞曲 (Giga)" breakbefore = ##t }
}

\score {
  \new Staff \"viola-61"
  \header { suite = "第六组曲 · BWV 1012" movement = "前奏曲 (Preludio)" breakbefore = ##t }
  \layout { \pagesAt #'(31 64 91) }
}

\score {
  \new Staff << \new Voice \"viola-62" \new Voice \"viola-62-lower" >>
  \header { movement = "阿列曼德舞曲 (Allemanda)" }
  \layout { \pagesAt #'(5 16) }
}

\score {
  \new Staff \"viola-63"
  \header { movement = "库朗特舞曲 (Corrente)" }
  \layout { \pagesAt #'(16 58) }
}

\score {
  \new Staff << \new Voice \"viola-64" \new Voice \"viola-64-lower" \new Voice \"viola-64-middle" >>
  \header { movement = "萨拉班德舞曲 (Sarabanda)" }
  \layout { \pagesAt #'(18) }
}

\score {
  \new Staff << \new Voice \"viola-65" \new Voice \"viola-65-lower" >>
  \header { movement = "加沃特舞曲之一 (Gavotta I)" }
}

\score {
  \new Staff << \new Voice \"viola-66" \new Voice \"viola-66-lower" >>
  \header { movement = "加沃特舞曲之二 (Gavotta II)" breakbefore = ##t }
}

\score {
  \new Staff << \new Voice \"viola-67" \new Voice \"viola-67-lower" >>
  \header { movement = "吉格舞曲 (Giga)" }
  \layout { \pagesAt #'(18 56) }
}
