\version "2.24.4"

global = {
  \key des \major
  \time 4/4
  \tempo "Moderately" 4 = 170
  \override Score.RehearsalMark.self-alignment-X = #LEFT

  \mark \markup { \box \bold "Intro" }
  s1*16 \bar "||"
  \mark \markup { \box \bold "Pre-Chorus" }
  s1*16 \bar "||"
  \mark \markup { \box \bold "Link" }
  s1*8  \bar "||"
  \mark \markup { \box \bold "Verse 1" }
  s1*16 \bar "||"
  \mark \markup { \box \bold "Bridge" }
  s1*8  \bar "||"
  \mark \markup { \box \bold "Chorus 1" }
  s1*16 \bar "||"
  \mark \markup { \box \bold "Verse 2" }
  s1*16 \bar "||"
  \mark \markup { \box \bold "Bridge" }
  s1*8  \bar "||"
  \mark \markup { \box \bold "Final Chorus" }
  s1*37 \bar "|."
}
