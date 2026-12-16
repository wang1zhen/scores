\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 2.1
    \clef treble \key aes \major
    \textMark \markup \italic "1.  A♭   ·   Minor"
    aes4 ces'_1 ees' aes'^1 ces''_1 ees'' aes''^1 ces''' ees''' \bar "|"
    aes''' ees''' ces''' aes'' ees''^4_3 ces'' aes' ees' ces' \bar "||"
    \break

    % 2.2
    \clef treble \key aes \major
    \textMark \markup \italic "2.  A♭   ·   Flat submediant six"
    aes4 ces'_1 fes'_1 aes'^1 ces'' fes''_1 aes''^1 ces''' fes'''_3 \bar "|"
    aes'''_4 fes''' ces''' aes''_\markup \fontsize #-3 \bold \center-column { "2" "E" } fes''^2 ces'' aes' fes'^2 ces' \bar "||"
    \break

    % 2.3
    \clef treble \key aes \major
    \textMark \markup \italic "3.  A♭   ·   Augmented"
    aes4 c'^4_3 e'^2_1 aes'^1_4 c''^4_2 e''^2_0 aes''^1 c'''^3_1 e'''^2_3 \bar "|"
    aes''' e''' c''' aes''_\markup \fontsize #-3 \bold \center-column { "3" "E" } e''^2_0 c''^4_2 aes'^1 e'^2_1 c'^4_3 \bar "||"
    \break

    % 2.4
    \clef treble \key aes \major
    \textMark \markup \italic "4.  A♭   ·   Relative minor six"
    aes4^1 c'^3 f' aes'^1 c''_\markup \fontsize #-3 \bold \center-column { "1" "A" } f''_2 aes''^1 c'''_\markup \fontsize #-3 \bold \center-column { "1" "E" } f'''_3 \bar "|"
    aes''' f''' c''' aes''_\markup \fontsize #-3 \bold \center-column { "2" "A" } f''^2_1 c''_2 aes' f'^2 c' \bar "||"
    \break

    % 2.5
    \clef treble \key aes \major
    \textMark \markup \italic "5.  A♭   ·   Dominant seventh"
    aes4 c'^3_1 ges'^2_4 aes'^1_\markup \fontsize #-3 \bold \center-column { "2" "D" } c''_1 ges''^2_4 aes''^1_\markup \fontsize #-3 \bold \center-column { "2" "A" } c'''_\markup \fontsize #-3 \bold \center-column { "1" "E" } ges'''^2_3 \bar "|"
    aes'''^4 ges'''^2 c'''^\markup \fontsize #-3 \bold \center-column { "A" "3" }_1 aes''_\markup \fontsize #-3 \bold \center-column { "2" "A" } ges''^2_\markup \fontsize #-3 \bold \center-column { "4" "D" } c''^3_1 aes'_2 ges'^2_4 c'_1 \bar "||"
    \break

    % 2.6
    \clef treble \key aes \major
    \textMark \markup \italic "6.  A♭   ·   Subdominant six-four"
    aes4 des' f' aes'^1_\markup \fontsize #-3 \bold \center-column { "2" "(4)" } des'' f'' aes''^1 des'''_1 f''' \bar "|"
    aes''' f''' des''' aes''_\markup \fontsize #-3 \bold \center-column { "3" "E" } f''^2 des'' aes' f'^2 des' \bar "||"
    \break

    % 2.7
    \clef treble \key aes \major
    \textMark \markup \italic "7.  A♭   ·   Minor subdominant six-four"
    aes4 des' fes' aes'^1_\markup \fontsize #-3 \bold \center-column { "2" "(4)" } des'' fes'' aes''^1 des'''_1 fes''' \bar "|"
    aes''' fes''' des''' aes''_3 fes''^2_0 des'' aes' fes'^2 des' \bar "||"
    \break

    % 2.8
    \clef treble \key aes \major
    \textMark \markup \italic "8.  A♭   ·   4–3 suspension"
    aes4 des' ees' aes'^1_4 des'' ees'' aes''^1 des'''_1 ees''' \bar "|"
    aes''' ees''' des''' aes''_3 ees''^4 des'' aes' ees' des' \bar "||"
    \break

    % 2.9
    \clef treble \key aes \major
    \textMark \markup \italic "9.  A♭   ·   Major"
    aes4 c' ees' aes'^1 c'' ees''_\markup \fontsize #-3 \bold \center-column { "2" "(4)" } aes''^1 c'''_1 ees''' \bar "|"
    aes''' ees''' c''' aes''_3 ees''^4 c'' aes' ees' c' \bar "||"
    \break

    % 2.10
    \clef treble \key a \major
    \textMark \markup \italic "10.  Diminished seventh of A"
    gis4 b d'^0_0 gis'^3_4 b' d''^1 gis''_\markup \fontsize #-3 \bold "E" b'' d'''^1_1 \bar "|"
    gis''' d''' b''^2_4 gis'' d'' b' gis'_4 d'^0 b \bar "||"
  }
}
