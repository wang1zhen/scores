\version "2.24.4"
\include "ly/shared/exercise.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % line 8
    \clef tenor \key c \major d4^\thumbSign_\markup \cue "C-string" e f g
    a^\thumbSign_\markup \cue "G-string" b c' d' \clef treble \bar "|"
    e'^\thumbSign_\markup \cue "D-string" f' g' a' b'^\thumbSign_\markup \cue "A-string" c'' d'' e''
    \bar "|" d'' e'' d'' c'' b' a' g' f' \clef tenor \bar "|" e' d' c' b a g f e \bar "||"
    \break

    % line 9
    \clef tenor \key c \major e4^\thumbSign f g a b^\thumbSign c' d' e' \clef treble \bar "|"
    f'^\thumbSign g' a' b' c''^\thumbSign d'' e'' f'' \bar "|" e'' f'' e'' d'' c'' b' a' g'
    \clef tenor \bar "|" f' e' d' c' b a g f \bar "||"
    \break

    % line 10
    \clef tenor \key c \major f4^\thumbSign g a b c'^\thumbSign d' e' f' \clef treble \bar "|"
    g'^\thumbSign a' b' c'' d''^\thumbSign e'' f'' g'' \bar "|" f'' g'' f'' e'' d'' c'' b' a'
    \clef tenor \bar "|" g' f' e' d' c' b a g \bar "||"
    \break

    % line 11
    \clef treble \key c \major g4^\thumbSign a b c' d'^\thumbSign e' f' g' \bar "|" a'^\thumbSign b'
    c'' d'' e''^\thumbSign f'' g'' a'' \bar "|" g'' a'' g'' f'' e'' d'' c'' b' \bar "|" a' g' f' e'
    d' c' b a \bar "||"
    \break

    % line 12
    \clef treble \key c \major a4^\thumbSign b c' d' e'^\thumbSign f' g' a' \bar "|" b'^\thumbSign
    c'' d'' e'' f''^\thumbSign g'' a'' b'' \bar "|" a'' b'' a'' g'' f'' e'' d'' c'' \bar "|" b' a'
    g' f' e' d' c' b \bar "||"
    \break

    % line 13
    \clef treble \key c \major b4^\thumbSign c' d' e' f'^\thumbSign g' a' b' \bar "|" c''^\thumbSign
    d'' e'' f'' g''^\thumbSign a'' b'' c''' \bar "|" b'' c''' b'' a'' g'' f'' e'' d'' \bar "|" c''
    b' a' g' f' e' d' c' \bar "||"
    \break

    % line 14
    \clef treble \key c \major c'4^\thumbSign d' e' f' g'^\thumbSign a' b' c'' \bar "|"
    d''^\thumbSign e'' f'' g'' a''^\thumbSign b'' c''' d''' \bar "|" c''' d''' c''' b'' a'' g'' f''
    e'' \bar "|" d'' c'' b' a' g' f' e' d' \bar "||"
    \break
  }
}
