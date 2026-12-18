\version "2.24.4"
\include "ly/shared/exercise.ily"
\include "ly/shared/ch06-vn-arpeggios.ily"

\score {
  \new Staff \absolute {
    \stemlessScales
    % Every line restates its key; only real key changes show at a line end.
    \set Staff.explicitKeySignatureVisibility = #end-of-line-invisible
    % p29 line 1
    \clef treble \key ees \major
    % E-flat suspended fourth
    ees'4^2_1 aes' bes' ees'' aes'' bes'' ees''' bes'' aes'' ees'' bes' aes' \bar "|"
    \newMeasure
    % E-flat major
    ees'4^2_1 g' bes' ees'' g'' bes'' ees''' bes'' g'' ees'' bes' g' \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key e \major
    \break

    % p29 line 2
    \clef treble \key e \major
    % diminished triad of E
    dis'4^2_\markup \fontsize #-3 \bold \center-column { "1" "G" } fis' a' dis'' fis'' a''
    dis''' a'' fis'' dis'' a' fis' \bar "|" \newMeasure
    % E minor
    e'4^2_1 g' b' e'' g'' b'' e''' b'' g'' e'' b' g' \bar "|" \newMeasure
    \break

    % p29 line 3
    \clef treble \key e \major
    % E flat submediant six
    e'4^2_1 g' c'' e'' g'' c''' e''' c''' g'' e'' c'' g' \bar "|" \newMeasure
    % E augmented
    e'4^2_1 gis'!^1_4 c''^3_2 e'' gis''!^4_2 c'''^2_1 e''' c''' gis''^4_2 e''^1 c''^3_2
    gis'^1_4 \bar "|" \newMeasure
    \break

    % p29 line 4
    \clef treble \key e \major
    % E relative minor six
    e'4^2_1 gis'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } cis''!^3 e'' gis''
    cis'''! e''' cis''' gis'' e'' cis''
    gis'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } \bar "|" \newMeasure
    % E dominant seventh
    e'4^2_1 gis'^1 d''^4_2 e''_4 gis'' d'''^2_1 e'''^4_3 d''' gis'' e'' d''^4_2 gis'^1_3
    \bar "|" \newMeasure
    \break

    % p29 line 5
    \clef treble \key e \major
    % E subdominant six-four
    e'4^2_1 a' cis'' e'' a'' cis''' e''' cis''' a'' e'' cis'' a' \bar "|" \newMeasure
    % E minor subdominant six-four
    e'4^2_1 a' c'' e'' a'' c''' e''' c''' a'' e'' c'' a' \bar "|" \newMeasure
    \break

    % p29 line 6
    \clef treble \key e \major
    % E suspended fourth
    e'4^2_1 a' b' e'' a'' b'' e''' b'' a'' e'' b' a' \bar "|" \newMeasure
    % E major
    e'4^2_1 gis' b' e'' gis'' b'' e''' b'' gis'' e'' b' gis' \bar "||" \newMeasure
    \once \set Staff.explicitKeySignatureVisibility = #all-visible \key f \major
    \break

    % p29 line 7
    \clef treble \key f \major
    % diminished triad of F
    e'4^2_\markup \fontsize #-3 \bold \center-column { "1" "G" } g' bes' e'' g'' bes'' e'''
    bes'' g'' e'' bes' g' \bar "|" \newMeasure
    % F minor
    f'4^\markup \fontsize #-3 \bold \center-column { "G" "2" }_\markup \fontsize #-3 \bold \center-column { "1" "G" }
    aes' c'' f'' aes'' c''' f''' c''' aes'' f'' c'' aes' \bar "|" \newMeasure
    \break

    % p29 line 8
    \clef treble \key f \major
    % F flat submediant six
    f'4^2_1 aes' des'' f'' aes'' des''' f''' des''' aes'' f'' des'' aes' \bar "|" \newMeasure
    % F augmented
    f'4^2_1 a'!^1_4 des''^3_2 f'' a''!^4_2 des'''^2_1 f'''_3 des''' a''^4_2 f'' des''^3_2
    a'^1_4 \bar "|" \newMeasure
    \break

    % p29 line 9
    \clef treble \key f \major
    % F relative minor six
    f'4^2_1 a'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } d''!^3 f'' a'' d'''!
    f''' d''' a'' f'' d'' a'^\markup \fontsize #-3 \bold \center-column { "(4)" "1" } \bar "|"
    \newMeasure
    % F dominant seventh
    f'4^\markup \fontsize #-3 \bold \center-column { "G" "2" }_1 a'^1 ees''^4_2 f''_4 a''
    ees'''^2_1 f'''^4_3 ees'''^2_1 a''_2 f''_4 ees''_2 a'^1_3 \bar "|" \newMeasure
  }
}
