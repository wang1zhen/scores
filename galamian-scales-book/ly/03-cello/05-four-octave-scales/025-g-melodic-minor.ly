\version "2.24.4"
\include "ly/shared/exercise.ily"

% G Melodic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key g \minor g,4^0 a,^1 bes, c d^0 e^1 fis g \bar "|"
    a^0 bes^1 c' d' \clef treble e'^1 fis' g' a'^1 \bar "|"
    bes' c''^1 d'' e''^1 fis'' g'' a''^1 bes'' \bar "|"
    c'''^1 d''' e'''^1 fis''' g'''^3 f'''! ees'''! d'''^2
    \break
    % line 2
    \clef treble \key g \minor c'''4 bes''^2 a'' g''^3 f''! ees''! d''^2 c'' \bar "|"
    bes'^2 a' g'^4 f'! ees'! d'^4 c' bes \clef bass \bar "|"
    a^0 g^4 f! ees! d^0 c^4 bes, a,
    \bar "||"
  }
}
