\version "2.24.4"

\include "edition/global.ily"
\include "edition/chords.ily"
\include "edition/violin1.ily"
\include "edition/violin2.ily"
\include "edition/viola.ily"
\include "edition/cello.ily"

\header {
  title = "LOVE 2000"
  subtitle = "J-Pop String Quartet Arrangement"
  composer = "hitomi (Makeine ED)"
  arranger = "Arr. for String Quartet"
  tagline = ##f
}

\paper {
  #(set-paper-size "a4")
  top-margin = 14\mm
  bottom-margin = 14\mm
  left-margin = 14\mm
  right-margin = 14\mm
}

\score {
  <<
    \new ChordNames \with {
      \override ChordName.font-size = #0
    } {
      \chordSymbols
    }
    \new StaffGroup <<
      \new Staff \with {
        instrumentName = "Violin I"
        shortInstrumentName = "Vln. I"
        midiInstrument = "violin"
      } {
        \clef treble
        << \global \violinOne >>
      }
      \new Staff \with {
        instrumentName = "Violin II"
        shortInstrumentName = "Vln. II"
        midiInstrument = "violin"
      } {
        \clef treble
        << \global \violinTwo >>
      }
      \new Staff \with {
        instrumentName = "Viola"
        shortInstrumentName = "Vla."
        midiInstrument = "viola"
      } {
        \clef alto
        << \global \violaMusic >>
      }
      \new Staff \with {
        instrumentName = "Cello"
        shortInstrumentName = "Vc."
        midiInstrument = "cello"
      } {
        \clef bass
        << \global \celloMusic >>
      }
    >>
  >>
  \layout {
    \context {
      \Score
      \override BarNumber.font-size = #-1
    }
  }
  \midi {
    \tempo 4 = 170
  }
}
