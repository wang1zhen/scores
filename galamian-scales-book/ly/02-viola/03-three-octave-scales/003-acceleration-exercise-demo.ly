\version "2.24.4"
\include "ly/shared/three-octave-scales.ily"

\paper {
  system-system-spacing = #'((basic-distance . 11.0)
                             (minimum-distance . 8.0)
                             (padding . 1.0)
                             (stretchability . 1))
}

\layout {
  \context {
    \Score
    \override SpacingSpanner.uniform-stretching = ##t
    \override BarNumber.stencil = ##f
    \override TupletNumber.font-size = #-2.5
    \override TupletBracket.bracket-visibility = ##t
    \override TupletBracket.direction = #UP
    \override TupletBracket.padding = #0.9
    \override Fingering.avoid-slur = #'outside
    \override Fingering.padding = #0.65
    \override Fingering.font-size = #-2
    \override Slur.height-limit = #2.1
  }
  \context {
    \Staff
    \override Clef.full-size-change = ##t
    \override TimeSignature.font-size = #-0.45
  }
}

% Each system uses the four groups of twelve moving notes from the complete
% Galamian three-octave form. The extra final tonic is omitted here. The note
% value accelerates from quarters to thirty-seconds.

\score {
  \new Staff \transpose g c { \relative c'' {
    \clef alto
    \key g \major
    \numericTimeSignature

    \textMark \markup \small "1. Slower tempo warm-up / 2."
    % Quarter notes: slur each pair. Mark alternating bow directions on the
    % first six notes, then continue similarly.
    \time 2/4
    g,4^\downbow( b^\upbow) | a^\downbow( g^\upbow) |
    a^\downbow( b^\upbow) | c^\markup \italic "sim."( d) |
    e( fis) | g^1_3( a) | b( c) | d_1( e) |
    fis( g) | \clef treble a_1( b) |
    c^1( d_1) | e( fis) | \break
    g^4( fis^4_3) | e( d) |
    c_3( b^2) | \clef alto a( g) | fis( e) | d( c) |
    b( a) | g( fis^2_2) |
    e( d) | c( b) | a4( g) | b( a) \bar "||"
    \set Timing.measurePosition = #(ly:make-moment 0)
    \break

    \textMark \markup \small "3."
    % Quarter-note triplets: one three-note bow per measure.
    \tuplet 3/2 { g4( b a) } |
    \tuplet 3/2 { g( a b) } |
    \tuplet 3/2 { c( d e) } | \tuplet 3/2 { fis( g^1_3 a) } |
    \tuplet 3/2 { b( c d_1) } | \tuplet 3/2 { e( fis g) } |
    \tuplet 3/2 { \clef treble a_1( b c^1) } | \tuplet 3/2 { d_1( e fis) } | \break
    \tuplet 3/2 { g^4( fis^4_3 e) } | \tuplet 3/2 { d( c_3 b^2) } |
    \tuplet 3/2 { \clef alto a( g fis) } | \tuplet 3/2 { e( d c) } |
    \tuplet 3/2 { b( a g) } | \tuplet 3/2 { fis^2_2( e d) } |
    \tuplet 3/2 { c( b a) } | \tuplet 3/2 { g( b a) }
    \bar "||"
    \set Timing.measurePosition = #(ly:make-moment 0)
    \break

    \textMark \markup \small "4."
    % Eighth notes: four notes per bow.
    g8( b a g) | a( b c d) |
    e( fis g^1_3 a) | b( c d_1 e) |
    \clef treble fis( g a_1 b) |
    c^1( d_1 e fis) |
    g^4( fis^4_3 e d) |
    c_3( b^2 a g) | \clef alto fis( e d c) |
    b( a g fis^2_2) |
    e( d c b) | a8( [ g b a ]) \bar "||"
    \set Timing.measurePosition = #(ly:make-moment 0)
    \break

    \textMark \markup \small "5."
    % Eighth-note triplets: six notes per bow.
    \undo \omit TupletNumber
    \undo \omit TupletBracket
    \tuplet 3/2 { g8( b a } \tuplet 3/2 { g a b) } |
    \omit TupletNumber
    \omit TupletBracket
    \tuplet 3/2 { c( d e } \tuplet 3/2 { fis g^1_3 a) } |
    \tuplet 3/2 { b( c d_1 } \tuplet 3/2 { e fis g) } |
    \tuplet 3/2 { \clef treble a_1( b c^1 } \tuplet 3/2 { d_1 e fis) } |
    \tuplet 3/2 { g^4( fis^4_3 e }
    \tuplet 3/2 { d c_3 b^2) } |
    \tuplet 3/2 { \clef alto a( g fis } \tuplet 3/2 { e d c) } |
    \tuplet 3/2 { b( a g } \tuplet 3/2 { fis^2_2 e d) } |
    \tuplet 3/2 { c( b a } \tuplet 3/2 { g [ b a ]) }
    \bar "||"
    \set Timing.measurePosition = #(ly:make-moment 0)
    \break

    \textMark \markup \small "6."
    % Sixteenth notes: eight notes per bow.
    g16( [ b a \set stemRightBeamCount = #1 g
      \set stemLeftBeamCount = #1 a b c d ]) |
    e( [ fis g^1_3 \set stemRightBeamCount = #1 a
      \set stemLeftBeamCount = #1 b c d_1 e ]) |
    \clef treble fis( [ g a_1 \set stemRightBeamCount = #1 b
      \set stemLeftBeamCount = #1 c^1 d_1 e fis ]) |
    g^4( [ fis^4_3 e \set stemRightBeamCount = #1 d
      \set stemLeftBeamCount = #1 c_3 b^2 a g ]) |
    \clef alto fis( [ e d \set stemRightBeamCount = #1 c
      \set stemLeftBeamCount = #1 b a g fis^2_2 ]) |
    e( [ d c \set stemRightBeamCount = #1 b
      \set stemLeftBeamCount = #1 a g b a ]) \bar "||"
    \set Timing.measurePosition = #(ly:make-moment 0)
    \break

    \textMark \markup \small "7."
    % Sextuplet sixteenths: twelve notes per bow.
    \undo \omit TupletNumber
    \undo \omit TupletBracket
    \tuplet 6/4 { g16( [ b \set stemRightBeamCount = #1 a
      \set stemLeftBeamCount = #1 g a b ] }
    \tuplet 6/4 { c [ d \set stemRightBeamCount = #1 e
      \set stemLeftBeamCount = #1 fis g^1_3 a ]) } |
    \omit TupletNumber
    \omit TupletBracket
    \tuplet 6/4 { b( [ c \set stemRightBeamCount = #1 d_1
      \set stemLeftBeamCount = #1 e fis g ] }
    \tuplet 6/4 { \clef treble a_1 [ b \set stemRightBeamCount = #1 c^1
      \set stemLeftBeamCount = #1 d_1 e fis ]) } |
    \tuplet 6/4 { g^4( [ fis^4_3 \set stemRightBeamCount = #1 e
      \set stemLeftBeamCount = #1 d c_3 b^2 ] }
    \tuplet 6/4 { \clef alto a [ g \set stemRightBeamCount = #1 fis
      \set stemLeftBeamCount = #1 e d c ]) } |
    \tuplet 6/4 { b( [ a \set stemRightBeamCount = #1 g
      \set stemLeftBeamCount = #1 fis^2_2 e d ] }
    \tuplet 6/4 { c [ b \set stemRightBeamCount = #1 a
      \set stemLeftBeamCount = #1 g b a ]) }
    \bar "||"
    \set Timing.measurePosition = #(ly:make-moment 0)
    \break

    \textMark \markup \small "8."
    % Thirty-second notes: twenty-four notes per bow.
    \once \override Staff.TimeSignature.break-visibility = #end-of-line-invisible
    \time 3/4
    g32( [ b a \set stemRightBeamCount = #1 g
      \set stemLeftBeamCount = #1 a b c d ]
      e [ fis g^1_3 \set stemRightBeamCount = #1 a
      \set stemLeftBeamCount = #1 b c d_1 e ]
      \clef treble fis [ g a_1 \set stemRightBeamCount = #1 b
      \set stemLeftBeamCount = #1 c^1 d_1 e fis ]) |
    g32^4( [ fis^4_3 e \set stemRightBeamCount = #1 d
      \set stemLeftBeamCount = #1 c_3 b^2 a g ]
      \clef alto fis [ e d \set stemRightBeamCount = #1 c
      \set stemLeftBeamCount = #1 b a g fis^2_2 ]
      e [ d c \set stemRightBeamCount = #1 b
      \set stemLeftBeamCount = #1 a g b a ])
    \bar "|."
  }
  }
}
