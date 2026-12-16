\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 5.1
    \clef treble \key b \major
    \textMark \markup \italic "1.  B   ·   Minor"
    b4^1_2 d' fis' b' d''_1 fis''^1 b'' \ottava #1 d'''_1 fis'''^1 \bar "|"
    b''' fis''' d'''^2 \ottava #0 b''_4 fis'' d''^2 b' fis' d' \bar "||"
    \break

    % 5.2
    \clef treble \key b \major
    \textMark \markup \italic "2.  B   ·   Flat submediant six"
    b4^1_2 d' g' b'^1 d''_1 g'' b''^1 \ottava #1 d'''_1 g'''_3 \bar "|"
    b''' g''' d''' \ottava #0 b''_4 g''^2 d'' b' g'^2 d' \bar "||"
    \break

    % 5.3
    \clef treble \key b \major
    \textMark \markup \italic "3.  B   ·   Augmented"
    b4^1_2 dis'_1 fisis'^2_3 b'^1 dis''^4_1 fisis''^2_4 b''^1 \ottava #1 dis'''^3_1 fisis'''^2_3 \bar "|"
    b'''^2_4 fisis''' dis''' \ottava #0 b''_\markup \fontsize #-3 \bold \center-column { "4" "E" } fisis''^2 dis''^4_1 b'^1_1 fisis'^2_3 dis'^4_1 \bar "||"
    \break

    % 5.4
    \clef treble \key b \major
    \textMark \markup \italic "4.  B   ·   Relative minor six"
    b4^1_2 dis'^3_\markup \fontsize #-3 \bold \center-column { "4" "(1)" } gis'_3 b'^1 dis''_1 gis'' b''^1 \ottava #1 dis'''_1 gis'''_3 \bar "|"
    b''' gis''' dis''' \ottava #0 b''_4 gis''^2 dis'' b' gis'^2 dis' \bar "||"
    \break

    % 5.5
    \clef treble \key b \major
    \textMark \markup \italic "5.  B   ·   Dominant seventh"
    b4^1_2 dis'_1 a'^2_0 b'^1 dis''_1 a''^2_4 b''^1 \ottava #1 dis'''_1 a'''^2_3 \bar "|"
    b'''^4 a''' dis''' \ottava #0 b''_\markup \fontsize #-3 \bold \center-column { "4" "E" } a''^2 dis''^3_4 b' a'^2 dis'^3 \bar "||"
    \break

    % 5.6
    \clef treble \key b \major
    \textMark \markup \italic "6.  B   ·   Subdominant six-four"
    b4^1_2 e' gis' b' e''_1 gis'' b'' \ottava #1 e'''^1_1 gis''' \bar "|"
    b''' gis''' e''' \ottava #0 b''^3_\markup \fontsize #-3 \bold \center-column { "4" "E" } gis'' e''_0 b' gis' e' \bar "||"
    \break

    % 5.7
    \clef treble \key b \major
    \textMark \markup \italic "7.  B   ·   Minor subdominant six-four"
    b4^1_2 e' g' b' e''_1 g'' b'' \ottava #1 e'''^1_1 g''' \bar "|"
    b''' g''' e''' \ottava #0 b''^3_4 g'' e''_0 b' g' e' \bar "||"
    \break

    % 5.8
    \clef treble \key b \major
    \textMark \markup \italic "8.  B   ·   4–3 suspension"
    b4^1_2 e' fis' b' e''_1 fis'' b'' \ottava #1 e'''^1_1 fis''' \bar "|"
    b''' fis''' e''' \ottava #0 b''^3_4 fis'' e'' b' fis' e' \bar "||"
    \break

    % 5.9
    \clef treble \key b \major
    \textMark \markup \italic "9.  B   ·   Major"
    b4^1_2 dis' fis' b' dis''_1 fis''^1 b'' \ottava #1 dis'''_1 fis'''^1 \bar "|"
    b'''_4 fis''' dis'''^2 \ottava #0 b''_4 fis'' dis''^2 b' fis' dis' \bar "||"
    \break

    % 5.10
    \clef treble \key c \major
    \textMark \markup \italic "10.  Diminished seventh of C"
    b4^1_2 d'^2_0 f'_1 b' d''_1 f'' b'' \ottava #1 d'''^1 f'''_1 \bar "|"
    b'''^4 f''' d'''_3 \ottava #0 b''^2 f'' d''_2 b' f' d' \bar "||"
  }
}
