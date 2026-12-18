\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-vn-arpeggios.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % Every line restates its key; only real key changes show at a line end.
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p30 line 1
    \clef treble \key f \major
    % F subdominant six-four
    f'4^2_1 bes' d'' f'' bes'' d''' f''' d''' bes'' f'' d'' bes' \bar "|" \newMeasure
    % F minor subdominant six-four
    f'4^2_1 bes' des'' f'' bes'' des''' f''' des''' bes'' f'' des'' bes' \bar "|" \newMeasure
    \break

    % p30 line 2
    \clef treble \key f \major
    % F suspended fourth
    f'4^2_1 bes' c'' f'' bes'' c''' f''' c''' bes'' f'' c'' bes' \bar "|" \newMeasure
    % F major
    f'4^2_1 a' c'' f'' a'' c''' f''' c''' a'' f'' c'' a' \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key fis \major
    \break

    % p30 line 3
    \clef treble \key fis \major
    % diminished triad of F-sharp
    eis'4^2_1 gis' b' eis'' gis'' b'' eis''' b'' gis'' eis'' b' gis' \bar "|" \newMeasure
    % F-sharp minor
    fis'4^2_1 a' cis'' fis'' a'' cis''' fis''' cis''' a'' fis'' cis'' a' \bar "|" \newMeasure
    \break

    % p30 line 4
    \clef treble \key fis \major
    % F-sharp flat submediant six
    fis'4^2_1 a' d'' fis'' a'' d''' fis''' d''' a'' fis'' d'' a' \bar "|" \newMeasure
    % F-sharp augmented
    fis'4^2_1 ais'!^1 d''^3_2 fis'' ais''!^4_2 d'''^2_1 fis'''_3 d''' ais''^4_2 fis''^1 d''^3_2
    ais'^1 \bar "|" \newMeasure
    \break

    % p30 line 5
    \clef treble \key fis \major
    % F-sharp relative minor six
    fis'4^2_1 ais'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } dis''!^3 fis''
    ais'' dis'''! fis''' dis''' ais'' fis'' dis''
    ais'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } \bar "|" \newMeasure
    % F-sharp dominant seventh
    fis'4^2_1 ais'^1 e''^4_2 fis''_4 ais'' e'''^2_1 fis'''^4_3 e'''^2 ais''_2 fis''_4 e''_2
    ais'^1_3 \bar "|" \newMeasure
    \break

    % p30 line 6
    \clef treble \key fis \major
    % F-sharp subdominant six-four
    fis'4^2_1 b' dis'' fis'' b'' dis''' fis''' dis''' b'' fis'' dis'' b' \bar "|" \newMeasure
    % F-sharp minor subdominant six-four
    fis'4^2_1 b' d'' fis'' b'' d''' fis''' d''' b'' fis'' d'' b' \bar "|" \newMeasure
    \break

    % p30 line 7
    \clef treble \key fis \major
    % F-sharp suspended fourth
    fis'4^2_1 b' cis'' fis'' b'' cis''' fis''' cis''' b'' fis'' cis'' b' \bar "|" \newMeasure
    % F-sharp major
    fis'4^2_1 ais' cis'' fis'' ais'' cis''' fis''' cis''' ais'' fis'' cis'' ais' \bar "||"
    \newMeasure \once \set Staff.explicitKeySignatureVisibility = #all-visible \key g \major
    \break

    % p30 line 8
    \clef treble \key g \major
    % diminished triad of G
    fis'4^2_\markup \fontsize #-3 \bold \center-column { "1" "G" } a' c'' fis'' a'' c''' fis'''
    c''' a'' fis'' c'' a' \bar "|" \newMeasure
    % G minor
    g'4^2_1 bes' d'' g'' bes'' d''' g''' d''' bes'' g'' d'' bes' \bar "|" \newMeasure
    \break

    % p30 line 9
    \clef treble \key g \major
    % G flat submediant six
    g'4^2_1 bes' ees'' g'' bes'' ees''' g''' ees''' bes'' g'' ees'' bes' \bar "|" \newMeasure
    % G augmented
    g'4^2_1 b'!^1 ees''^3_2 g'' b''!^4_2 ees'''_1 g'''_3 ees''' b''^4_2 g'' ees''^3 b'^1
    \bar "|" \newMeasure
  }
}
