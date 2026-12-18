\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch02-finger-lines.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % four-finger line 1
    \clef treble \key c \major \positionMark "G" a4 b c' d'^4 e'^1 f' g' a'^4 b'^1 c'' d'' e''
    \bar "|" f''^4 e''^4_\fg \markup \groupFinger "(3" d'' c'' b'_4 a'^4 g' f'
    e'_\fg \markup \groupFinger "4)" d'^4 c' b \bar "|"
    \break

    % four-finger line 2
    \clef treble \key c \major b4^1 c' d' e' f'^1 g' a' b' c''^1 d'' e'' f'' \bar "|" g''^4
    f''^4_\fg \markup \groupFinger "(3" e'' d'' c''_4 b'^4 a' g' f'_\fg \markup \groupFinger "4)"
    e'^4 d' c' \bar "|"
    \break

    % four-finger line 3
    \clef treble \key c \major c'4^1 d' e' f' g'^1 a' b' c'' d''^1 e'' f'' g'' \bar "|" a''^4
    g''^4_\fg \markup \groupFinger "(3" f'' e'' d''_4 c''^4 b' a' g'_\fg \markup \groupFinger "4)"
    f'^4 e' d' \bar "|"
    \break

    % four-finger line 4
    \clef treble \key c \major c'4^1 d' e' f' g'^1 a' b' c'' d''^1 e'' f'' g'' \bar "|" f''^4 e''
    d'' c'' b'^4 a' g' f' e'^4 d' c' b \bar "||"
    \break
  }
}
