\version "2.24.4"
\include "ly/shared/exercise.ily"

% Cello Chapter 10, source PDF p94: thirds on the A string
\score {
  \new Staff \absolute {
    \stemlessScales
    \cadenzaOff \time 12/4 \autoLineBreaksOff
    % line 1
    \clef treble \key c \major \positionMark "A-String" b4^1_1 d'^\markup \fontsize #-2 \bold \center-column { "(3)" "4" }_2 c'_1 e'^2 d'^1 f'_2
    e'_1 g'^2 f'^1 a'^3_2 g'^2_1 b'^2 \bar "|"
    a'^1 c''^3_2 b'^2 d''^2 c''^1 e''^3_2
    d''^2 f''^2 e''^1 g''^3_2 f''^2 a''^2 \bar "|"
    b''^3_4 g''_2 a''_3 f''^2_1 g'' e''_2
    f'' d''^2 e'' c''_2 d'' b'^2 \bar "|"
    c'' a'_2 b' g'^2 a' f'_2
    g' e'^2 f' d'_2 e' c'^2 \bar "||"
    \break
    % line 2
    \clef treble \key c \major \positionMark "A-String" b4^\thumbSign_\thumbSign d'^2_2 c'^1_\thumbSign e'^3_2 d'^\thumbSign_1 f'^2_3
    e'^1_\thumbSign g'^3_2 f'^\thumbSign_1 a'^2_3 g'^1_\thumbSign b'^3_2 \bar "|"
    a'^\thumbSign_1 c''^2_3 b'^1_\thumbSign d''^3_2 c''^\thumbSign_1 e''^2_3
    d''^1_\thumbSign f''^3_2 e''^\thumbSign_1 g''^2_3 f''^1_2 a''^3_3 \bar "|"
    b''^4_4 g''^2_2 a''^3_3 f''^1_1 g''^2_3 e''^\thumbSign_1
    f''^3_2 d''^1_\thumbSign e''^2_3 c''^\thumbSign_1 d''^3_2 b'^1_\thumbSign \bar "|"
    c''^2_3 a'^\thumbSign_1 b'^3_2 g'^1_\thumbSign a'^2_3 f'^\thumbSign_1
    g'^3_2 e'^1_\thumbSign f'^2_3 d'^\thumbSign_1 e'^3_2 c'^1_\thumbSign \bar "||"
    \break
    % line 3
    \clef treble \key c \major \positionMark "A-String" b4^1 d'^4 c'^1 e'^4 d'^1 f'^4
    e'^1 g'^4 f'^1 a'^3 g'^1 b'^3 \bar "|"
    a'^1 c''^3 b'^1 d''^3 c''^1 e''^3
    d''^1 f''^3 e''^1 g''^3 f''^1 a''^3 \bar "|"
    b''^3 g''^1 a''^3 f''^1 g''^3 e''^1
    f''^3 d''^1 e''^3 c''^1 d''^3 b'^1 \bar "|"
    c''^3 a'^1 b'^3 g'^1 a'^3 f'^1
    g'^4 e'^1 f'^4 d'^1 e'^4 c'^1 \bar "||"
    \break
    % line 4
    \clef treble \key c \major \positionMark "A-String" b4^\thumbSign_\thumbSign d'^2_3 c'^\thumbSign_\thumbSign e'^2_3 d'^\etcMark_\etcMark f'
    e' g' f' a' g' b' \bar "|"
    a' c'' b' d'' c'' e''
    d'' f'' e'' g'' f'' a'' \bar "|"
    b''^2_3 g''^\thumbSign_\thumbSign a''^2_3 f''^\thumbSign_\thumbSign g''^\etcMark_\etcMark e''
    f'' d'' e'' c'' d'' b' \bar "|"
    c'' a' b' g' a' f'
    g' e' f' d' e' c' \bar "||"
  }
}
