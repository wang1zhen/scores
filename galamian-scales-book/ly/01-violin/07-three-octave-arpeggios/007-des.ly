\version "2.24.4"
\include "ly/shared/three-octave-arpeggios.ily"

\score {
  \arpeggioLayout
  \new Staff \absolute {
    \stemlessScales
    % 7.1
    \clef treble \key des \major
    \textMark \markup \italic "1.  D♭   ·   Minor"
    des'4^1_2 fes' aes' des'' fes''_1 aes''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } \ottava #1 des''' fes'''^1_1 aes''' \bar "|"
    des''''^4 aes''' fes''' des'''^3_4 \ottava #0 aes'' fes'' des'' aes' fes' \bar "||"
    \break

    % 7.2
    \clef treble \key des \major
    \textMark \markup \italic "2.  D♭   ·   Flat submediant six"
    des'4^1_2 fes' beses' des''^1 fes''_\markup \fontsize #-3 \bold \center-column { "1" "(3)" } beses'' \ottava #1 des'''^1 fes'''_1 beses'''_3 \bar "|"
    des''''_4 beses''' fes''' des''' \ottava #0 beses''^2 fes'' des'' beses'^2 fes' \bar "||"
    \break

    % 7.3
    \clef treble \key des \major
    \textMark \markup \italic "3.  D♭   ·   Augmented"
    des'4^1_2 f'^4_1 a'^2_3 des''^\markup \fontsize #-3 \bold \center-column { "D" "1" }_1 f''^4_1 a''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_4 \ottava #1 des'''^1_2 f'''^3_1 a'''^\markup \fontsize #-3 \bold \center-column { "E" "2" }_3 \bar "|"
    des''''_4 a''' f''' des'''^2_\markup \fontsize #-3 \bold \center-column { "4" "E" } \ottava #0 a''^2_\markup \fontsize #-3 \bold \center-column { "2" "A" } f''^4_4 des''^1_1 a'^2_3 f'^4_1 \bar "||"
    \break

    % 7.4
    \clef treble \key des \major
    \textMark \markup \italic "4.  D♭   ·   Relative minor six"
    des'4^1_2 f'^3 bes' des'' f''_1 bes'' \ottava #1 des'''^1 f'''_1 bes'''_3 \bar "|"
    des'''' bes''' f''' des'''_4 \ottava #0 bes''^2 f'' des'' bes' f' \bar "||"
    \break

    % 7.5
    \clef treble \key des \major
    \textMark \markup \italic "5.  D♭   ·   Dominant seventh"
    des'4^1_2 f'_1 ces''^2_4 des''^\markup \fontsize #-3 \bold \center-column { "D" "1" }_1 f''_1 ces'''^\markup \fontsize #-3 \bold \center-column { "A" "2" }_4 \ottava #1 des'''^1_2 f'''_1 ces''''^\markup \fontsize #-3 \bold \center-column { "E" "2" }_3 \bar "|"
    des''''^\markup \fontsize #-3 \bold \center-column { "(4)" "4" } ces'''' f'''^\markup \fontsize #-3 \bold \center-column { "A" "3" }_1 des'''_2 \ottava #0 ces'''^2_\markup \fontsize #-3 \bold \center-column { "4" "A" } f''^\markup \fontsize #-3 \bold \center-column { "D" "3" }_1 des''_2 ces''^2_4 f'^3_1 \bar "||"
    \break

    % 7.6
    \clef treble \key des \major
    \textMark \markup \italic "6.  D♭   ·   Subdominant six-four"
    des'4^1_2 ges' bes' des''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } ges''_1 bes'' \ottava #1 des''' ges'''^1_1 bes''' \bar "|"
    des'''' bes''' ges''' des'''^3_4 \ottava #0 bes'' ges'' des'' bes' ges' \bar "||"
    \break

    % 7.7
    \clef treble \key des \major
    \textMark \markup \italic "7.  D♭   ·   Minor subdominant six-four"
    des'4^1_2 ges' beses' des''^\markup \fontsize #-3 \bold \center-column { "(4)" "2" } ges''_1 beses'' \ottava #1 des''' ges'''^1_1 beses''' \bar "|"
    des'''' beses''' ges''' des'''^3_4 \ottava #0 beses'' ges'' des'' beses' ges' \bar "||"
    \break

    % 7.8
    \clef treble \key des \major
    \textMark \markup \italic "8.  D♭   ·   4–3 suspension"
    des'4^\markup \fontsize #-3 \bold \center-column { "1" \circle "R" }_2 ges' aes' des'' ges''_1 aes'' \ottava #1 des''' ges'''^1_1 aes''' \bar "|"
    des'''' aes''' ges''' des'''^3_4 \ottava #0 aes'' ges'' des'' aes' ges' \bar "||"
    \break

    % 7.9
    \clef treble \key des \major
    \textMark \markup \italic "9.  D♭   ·   Major"
    des'4^1_2 f' aes' des'' f''_\markup \fontsize #-3 \bold \center-column { "1" "(3)" } aes''^2 \ottava #1 des''' f'''^1_1 aes''' \bar "|"
    des'''' aes''' f''' des'''^3_4 \ottava #0 aes'' f'' des'' aes' f' \bar "||"
    \break

    % 7.10
    \clef treble \key d \major
    \textMark \markup \italic "10.  Diminished seventh of D"
    cis'4_2 e'^2 g' cis'' e'' g''_\markup \fontsize #-3 \bold "E" \ottava #1 cis''' e'''^1_1 g'''_2 \bar "|"
    cis'''' g''' e''' cis'''^2_4 \ottava #0 g'' e'' cis'' g' e' \bar "||"
  }
}
