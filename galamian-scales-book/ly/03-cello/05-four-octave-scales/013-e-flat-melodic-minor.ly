\version "2.24.4"
\include "ly/shared/exercise.ily"

% E-Flat Melodic Minor
\score {
  \new Staff \absolute {
    \stemlessScales
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % line 1
    \clef bass \key ees \minor ees,4^1 f, ges, aes,^1 bes, c d^1_0 ees^2_1 \bar "|"
    f^4_2 ges^1 aes bes c'^1 d' ees' f'^1 \clef treble \bar "|"
    ges' aes'^1 bes' c''^1 d'' ees'' f''^1 ges'' \bar "|"
    aes''^1 bes'' c'''^1 d''' ees'''^3 des'''! ces'''! bes''^2
    \break
    % line 2
    \clef treble \key ees \minor aes''4 ges''^2 f'' ees''^3 des''! ces''! bes'^2 aes' \clef bass \bar "|"
    ges'^2 f' ees'^4 des'! ces'! bes^4 aes ges \bar "|"
    f^4 ees des! ces!^4 bes, aes, ges,^4 f,
    \bar "||"
  }
}
