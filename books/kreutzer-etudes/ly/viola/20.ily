\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。PDF 第 35–36 页。

"viola-20" = \absolute {
  \clef alto \key d \major \numericTimeSignature \time 4/4 \partial 8
  \tempo "Moderato"
  d''16^\upbow( cis'' | % 0
  b'16^\accent^\trill a' g' fis' e'^\accent^\trill d' cis' b a_\accent^\trill g fis e) d8\staccato fis''16^4( e'' | % 1
  d''16^\accent^\trill cis'' b' a' g'^\accent^\trill fis' e' d' cis'_\accent^\trill b a g) fis8\staccato a''16^4( g''^3 | % 2
  fis''16^\accent^\trill e'' d'' cis'' b'^\accent^\trill a' g' fis' e'^\accent^\trill d' cis' b) a8\staccato a''16^4( g''^3 | % 3
  fis''16^\accent^\trill e'' d'' cis'' b'^\accent^\trill a' g' fis' e'^\accent^\trill d' cis' b) a8\staccato g''16^4( fis'' | % 4
  e''16^\accent^\trill d'' cis'' b' a'^\accent^\trill g' fis' e') d'8\staccato b'16^4( a' g'^\accent^\trill fis' e' d') | % 5
  cis'8.( d'16\staccato)^2 \afterGrace d'4^\trill( { cis'16 d') } e'4^\downbow r8 a''16^\upbow^4( gis'' | % 6
  fis''16^\accent^\trillSharp e'' d'' cis'' b'^\accent^\trill a' gis' fis' e'^\accent^\trill d' cis' b) a8\staccato cis'''16^4( b'' | % 7
  a''16^\accent^\trill gis'' fis'' e'' d''^\accent^\trill cis'' b' a' gis'^\accent^\trill fis' e' d') cis'8\staccato e''16^4^"A"( d'' | % 8
  cis''16^\accent^\trill b' a'^4 gis' fis'^\accent^\trillSharp e' d'^4 cis' b_\accent^\trill a gis fis) e8\staccato e''16( d'' | % 9
  cis''16^\accent^\trill b' a' gis' fis'^\accent^\trillSharp e' d' cis' b_\accent^\trill a gis fis) e8\staccato e''16( d'' | % 10
  cis''16^\accent^\trill b' a' gis' fis'8) d''16( cis'' b'^\accent^\trill a' gis' fis' e'8) cis''16^4( b' | % 11
  a'16^\accent^\trill gis' fis' e' d'8) b'16_\fing "(4)"( a' gis'^\accent^\trill fis' e' d' cis'8) a''16^4( gis'' | % 12
  fis''16^\accent^\trillSharp e'' d'' cis'' b'^\accent^\trill a' gis' fis' e'^\accent^\trill d' cis' b) a4 | % 13
  d'8.^0( e'16\staccato) \afterGrace e'4^\trill( { d'16 e' } a'4)^4 r8 d''16^\upbow( cis'' | % 14
  b'16^\accent^\trill a' g' fis' e'^\accent^\trill d' cis' b a_\accent^\trill g fis e) d8\staccato e''16( d'' | % 15
  cis''16^\accent^\trill b' a' g' fis'^\accent^\trill e' d' cis' b_\accent^\trill a g fis) e8\staccato fis''16^4( e''^3 | % 16
  d''16^\accent^\trill cis'' b' a' g'^\accent^\trill fis' e' d' cis'_\accent^\trill b a g) fis8\staccato g''16^4( fis'' | % 17
  e''16^\accent^\trill d'' cis'' b' a'^\accent^\trill g' fis' e' d'^\accent^\trill cis' b a) g8\staccato bes'16^4( a' | % 18
  g'16^\accent^\trill f' e' d' cis'!8) bes'16( a' g'^\accent^\trill f' e' d' cis'8) bes'16( a' | % 19
  g'16^\accent^\trill f' e' d' c'_\accent^\trill bes a g) f^\trill( e) g''^4( f'' e''^\trillNatural d'' c'' bes') | % 20
  a'4 r8 c'''16^\upbow^4( bes'' a''^\accent^\trill g'' f'' e'' d''^\accent^\trill c'' bes' a') | % 21
  g'4 r8 bes''16^4( a'' g''^\accent^\trill f'' e'' d'' c''^\accent^\trill bes' a' g') | % 22
  f'4 r8 a''16^4( g'' f''^\accent^\trill e'' d'' c'' bes'^\accent^\trill a' g' f'!) | % 23
  d''8.( e'16\staccato)^1 \afterGrace e'4^\trillNatural( { d'16 e') } f'4^\downbow r8 f''16^\upbow^4( e'' | % 24
  d''16^\accent^\trill c'' bes' a' g'^\accent^\trill f' e' d' c'_\accent^\trill bes a g) f8\staccato a''16^4( g''^3 | % 25
  f''16^\accent^\trill e'' d'' c'' bes'^\accent^\trill a' g' f' e'^\accent^\trill d' c' bes) a8\staccato ees''16^4^"A"( d'' | % 26
  c''16^\accent^\trill bes' a' g' fis'!8) ees''16( d'' c''^\accent^\trill bes' a' g' fis'8) c''16^4( bes' | % 27
  a'16^\accent^\trillFlat g' fis'! ees' d'^\accent^\trillFlat c' bes a) g4 r8 g''16^\upbow^4( fis''! | % 28
  ees''16^\accent^\trillNatural d'' c'' bes' a'^\accent^\trillFlat g' fis'! ees' d'^\accent^\trillFlat c' bes a) g8\staccato bes''16^4^"A"( a'' | % 29
  g''16^\accent^\trill fis'' ees'' d'' c''^\accent^\trill bes' a' g' fis'^\accent^\trill ees' d' c') bes8\staccato f''16^4^"A"( e''^3 | % 30
  d''16^\accent^\trill c'' b' a' gis'8) f''16( e'' d''^\accent^\trill c'' b' a' gis'8) d''16^4( c'' | % 31
  b'16^\accent^\trillNatural a' gis' f' e'^\accent^\trillNatural d' c' b) a4 r8 bes'16^4( a' | % 32
  g'16^\accent^\trill f' e' d' cis'!8) a'16^4( g' f'^\accent^\trill e' d'^0 cis' d'8)^4 g'16( f' | % 33
  e'16^\accent^\trillNatural d' cis'! bes a8) a'16( g' f'^\accent^\trill e' d'^0 cis' d'8)^4 f'16^4( e' | % 34
  d'16^\accent^\trill c' bes a gis8) f'16( e' d'^\accent^\trill c' bes a gis4) | % 35
  d''8.^\flageolet^4( gis'16\staccato)^2 \afterGrace gis'4^\trill( { fis'16 gis' } a'4) r8 d''16^\upbow^3( cis'' | % 36
  b'!16^\accent^\trill a' g'! fis'! e'^\accent^\trill d' cis' b a_\accent^\trill g fis e) d8\staccato fis''16^4( e'' | % 37
  d''16^\accent^\trill cis'' b' a' g'^\accent^\trill fis' e' d' cis'_\accent^\trill b a g) fis8\staccato e''16^4( d'' | % 38
  cis''16^\accent^\trill b' a' g' fis'^\accent^\trill e' d' cis' b_\accent^\trill a g fis) e8\staccato g''16^4( fis'' | % 39
  e''16^\accent^\trill d'' cis'' b' a'^\accent^\trill g' fis' e' d'^\accent^\trill cis' b a) g8\staccato fis''16^4( e'' | % 40
  d''16^\accent^\trill cis'' b' a' g'^\accent^\trill fis' e' d' cis'_\accent^\trill b a g) fis8\staccato a''16^4( g'' | % 41
  fis''16^\accent^\trill e'' d'' cis'' b'8) g''16^4( fis'' e''^\accent^\trill d'' cis'' b' a'8) fis''16^4( e'' | % 42
  d''16^\accent^\trill cis'' b' a' g'8) e''16^4( d'' cis''^\accent^\trill b' a' g' fis'4) | % 43
  b'8.^4( cis'16\staccato)^2 \afterGrace cis'4^\trill( { b16 cis' } d'4) r8 c''16^\upbow^4( b' | % 44
  a'16^\accent^\trill g' fis' e' d'^\accent^\trill c' b a) g8\staccato b''16^4( a'' g''^\accent^\trill fis'' e'' d'') | % 45
  \afterGrace cis''!2^\trill( { b'16 cis'' } d''4) r8 c''16^4( b' | % 46
  a'16^\accent^\trill g' fis' e' d'^\accent^\trill c' b a) g8\staccato b''16^4( a'' g''^\accent^\trill fis'' e'' d'') | % 47
  \afterGrace cis''!2^\trill( { b'16 cis'' } d''8) b'16^4( a' g'^\accent^\trill fis' e' d') | % 48
  \afterGrace cis'!2^\trill( { b16 cis' } d'8) d'16^4( cis' b_\accent^\trill a g fis) | % 49
  e8.( a16\staccato)^"C"_2 \afterGrace a4^\trill( { gis16 a) } d4 r \bar "|." % 50
}
