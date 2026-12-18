\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % I
    \clef alto \key c \major \positionMark "I" d4^1 e f g a b c' d' \bar "|" e' f' g' a' b' c'' d''
    e'' \bar "|" d'' e'' d'' c'' b' a' g' f' \bar "|" e' d' c' b a g f e \bar "||"
    \break

    % II
    \clef alto \key c \major \positionMark "II" e4^1 f g a b c' d' e' \bar "|" f' g' a' b' c'' d''
    e'' f'' \bar "|" e'' f'' e'' d'' c'' b' a' g' \bar "|" f' e' d' c' b a g f \bar "||"
    \break

    % III
    \clef alto \key c \major \positionMark "III" f4^1 g a b c' d' e' f' \bar "|" g' a' b' c'' d''
    \clef treble e'' f'' g'' \bar "|" f'' g'' f'' \clef alto e'' d'' c'' b' a' \bar "|" g' f' e' d'
    c' b a g \bar "||"
    \break

    % IV
    \clef alto \key c \major \positionMark "IV" g4^1 a b c' d' e' f' g' \bar "|" a' b' c'' d'' e''
    \clef treble f'' g'' a'' \bar "|" g'' a'' g'' f'' \clef alto e'' d'' c'' b' \bar "|" a' g' f' e'
    d' c' b a \bar "||"
    \break

    % V
    \clef alto \key c \major \positionMark "V" a4^1 b c' d' e' f' g' a' \bar "|" b' c'' d'' e''
    \clef treble f'' g'' a'' b'' \bar "|" a'' b'' a'' g'' f'' e'' \clef alto d'' c'' \bar "|" b' a'
    g' f' e' d' c' b \bar "||"
    \break

    % VI
    \clef alto \key c \major \positionMark "VI" b4^1 c' d' e' f' g' a' b' \bar "|" c'' d'' e''
    \clef treble f'' g'' a'' b'' c''' \bar "|" b'' c''' b'' a'' g'' f'' \clef alto e'' d'' \bar "|"
    c'' b' a' g' f' e' d' c' \bar "||"
    \break

    % VII
    \clef alto \key c \major \positionMark "VII" c'4^1 d' e' f' g' a' b' c'' \bar "|" d'' e''
    \clef treble f'' g'' a'' b'' c''' d''' \bar "|" c''' d''' c''' b'' a'' g'' f'' e'' \clef alto
    \bar "|" d'' c'' b' a' g' f' e' d' \bar "||"
    \break
  }
}
