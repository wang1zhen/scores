\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % I
    \clef treble \key c \major \positionMark "I" a4 b c' d' e' f' g' a' \bar "|" b' c'' d'' e''
    f'' g'' a'' b'' \bar "|" a'' b'' a'' g'' f'' e'' d'' c'' \bar "|" b' a' g' f' e' d' c' b
    \bar "||"
    \break

    % II
    \clef treble \key c \major \positionMark "II" b4^1 c' d' e' f' g' a' b' \bar "|" c'' d'' e'' f''
    g'' a'' b'' c''' \bar "|" b'' c''' b'' a'' g'' f'' e'' d'' \bar "|" c'' b' a' g' f' e' d' c'
    \bar "||"
    \break

    % III
    \clef treble \key c \major \positionMark "III" c'4^1 d' e' f' g' a' b' c'' \bar "|" d'' e'' f''
    g'' a'' b'' c''' d''' \bar "|" c''' d''' c''' b'' a'' g'' f'' e'' \bar "|" d'' c'' b' a' g' f'
    e' d' \bar "||"
    \break

    % IV
    \clef treble \key c \major \positionMark "IV" d'4^1 e' f' g' a' b' c'' d'' \bar "|" e'' f'' g''
    a'' b'' c''' d''' e''' \bar "|" d''' e''' d''' c''' b'' a'' g'' f'' \bar "|" e'' d'' c'' b' a'
    g' f' e' \bar "||"
    \break

    % V
    \clef treble \key c \major \positionMark "V" e'4^1 f' g' a' b' c'' d'' e'' \bar "|" f'' g'' a''
    b'' c''' d''' e''' f''' \bar "|" e''' f''' e''' d''' c''' b'' a'' g'' \bar "|" f'' e'' d'' c''
    b' a' g' f' \bar "||"
    \break

    % VI
    \clef treble \key c \major \positionMark "VI" f'4^1 g' a' b' c'' d'' e'' f'' \bar "|" g'' a''
    b'' c''' d''' e''' f''' g''' \bar "|" f''' g''' f''' e''' d''' c''' b'' a'' \bar "|" g'' f'' e''
    d'' c'' b' a' g' \bar "||"
    \break

    % VII
    \clef treble \key c \major \positionMark "VII" g'4^1 a' b' c'' d'' e'' f'' g'' \bar "|" a'' b''
    c''' d''' e''' f''' g''' a''' \bar "|" g''' a''' g''' f''' e''' d''' c''' b'' \bar "|" a'' g''
    f'' e'' d'' c'' b' a' \bar "||"
    \break
  }
}
