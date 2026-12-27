\version "2.24.4"

% 小提琴版 王振山编订，人民音乐出版社。PDF 第 43–44 页。

"violin-20" = \absolute {
  \clef treble \key a \major \time 4/4 \partial 8
  \tempo "Allegro"
  a''16^\downbow_\markup \italic "dolce"\=1(_( gis'' | % 0
  fis''16^\accent^\trill e'' d'' cis'' b'_\accent_\trill a') gis'_( fis' e'_\accent_\trill d' cis' b a8)\=1) \onString "II" cis'''16^4\startTextSpan\=1(_( b'' | % 1
  a''16^\accent^\trill gis'' fis'' e'' d''^\accent^\trill cis'') b'_( a' gis'_\accent_\trill fis' e' d' cis'8)\=1)\stopTextSpan \onString "IV" e'''16^4\startTextSpan( d''' | % 2
  cis'''16^\accent^\trill b'' a'' gis'' fis''^\accent^\trill e'' d'' cis'' b'_\accent_\trill a' gis' fis' e'8) e'''16( d''' | % 3
  cis'''16^\accent^\trill b'' a'' gis'' fis''^\accent^\trill e'' d'' cis'' b'_\accent_\trill a' gis' fis' e'8)\stopTextSpan d'''16^4( cis''' | % 4
  b''16^\accent^\trill a'' gis'' fis'' e''^\accent^\trill d'' cis'' b' a'8) fis''16^4( e'' d''^\accent^\trill cis'' b' a') | % 5
  gis'8.( a'16)^2 \afterGrace a'4_\trill( { gis'16 a' } b'4) r8 \spanBelow "IV" e'''16^\downbow_4\startTextSpan( dis''' | % 6
  cis'''16^\accent^\trillSharp b'' a'' gis'' fis''^\accent^\trill e'' dis'' cis'' b'_\accent_\trill\stopTextSpan a' gis' fis' e'8) \spanBelow "VI" gis'''16^4\startTextSpan( fis''' | % 7
  e'''16^\accent^\trill dis''' cis''' b'' a''^\accent^\trill gis'' fis'' e'' dis''^\accent^\trill cis'' b' a'\stopTextSpan gis'8) b''16^4^"I"( a'' | % 8
  gis''16^\accent^\trill fis'' e'' dis'' cis''^\accent^\trillSharp b' a' gis' fis'_\accent_\trill e' dis' cis' b8) b''16( a'' | % 9
  gis''16^\accent^\trill fis'' e'' dis'' cis''^\accent^\trillSharp b' a' gis' fis'_\accent_\trill e' dis' cis' b8) b''16( a'' | % 10
  gis''16^\accent^\trill fis'' e'' dis'' cis''8) a''16( gis'' fis''^\accent^\trill e'' dis'' cis'' b'8) gis''16^4( fis'' | % 11
  e''16^\accent^\trill dis'' cis'' b' a'8) fis''16^4( e'' dis''^\accent^\trill cis'' b' a' gis'8) \onString "IV" e'''16_4\startTextSpan( dis''' | % 12
  cis'''16^\accent^\trillSharp b'' a'' gis'' fis''^\accent^\trill e'' dis'' cis'' b'_\accent_\trill a' gis' fis') e'4 | % 13
  a'8.( b'16) \afterGrace b'4^\accent^\trill( { a'16 b' } e''4)^4\stopTextSpan r8 a''16^\downbow( gis'' | % 14
  fis''16^\accent^\trill e'' d'' cis'' b'_\accent_\trill a' gis' fis' e'_\accent_\trill d' cis' b a8) b''16( a'' | % 15
  gis''16^\accent^\trill fis'' e'' d'' cis''^\accent^\trill b' a' gis' fis'_\accent_\trill e' d' cis' b8) cis'''16^4( b'' | % 16
  a''16^\accent^\trill gis'' fis'' e'' d''^\accent^\trill cis'' b' a' gis'_\accent_\trill fis' e' d' cis'8) d'''16^4( cis''' | % 17
  b''16^\accent^\trill a'' gis'' fis'' e''^\accent^\trill d'' cis'' b' a'_\accent_\trill gis' fis' e' d'8) f''16^4^"II"( e'' | % 18
  d''16^\accent^\trill c'' b' a' gis'!8) f''!16( e'' d''^\accent^\trill c'' b' a' gis'8) f''16( e'' | % 19
  d''16^\accent^\trill c'' b' a' g'_\accent_\trill f' e' d' c' b) d'''^4( c''' b''^\accent^\trillNatural a'' g'' f'') | % 20
  e''4 r8 g'''16^4_"VI"( f''' e'''^\accent^\trillNatural d''' c''' b'' a''^\accent^\trill g'' f'' e'') | % 21
  d''4 r8 f'''16^4_"V"( e''' d'''^\accent^\trill c''' b'' a'' g''^\accent^\trill f'' e'' d'') | % 22
  c''4 r8 e'''16^4_"IV"( d''' c'''^\accent^\trill b'' a'' g'' f''^\accent^\trillNatural e'' d'' c'') | % 23
  a''8.( b'16)_1^"I" \afterGrace b'4^\accent^\trillNatural( { a'16 b' } c''4) r8 c'''16^\downbow_4( b'' | % 24
  a''16^\accent^\trill g'' f'' e'' d''^\accent^\trill c'' b' a' g'_\accent_\trill f' e' d' c'8) e'''16^4( d''' | % 25
  c'''16^\accent^\trill b'' a'' g'' f''^\accent^\trillNatural e'' d'' c'' b'_\accent_\trillNatural a' g' f' e'8) bes''16^4^"I"( a'' | % 26
  g''16^\accent^\trill f'' e'' d'' cis''!8) bes''16( a'' g''^\accent^\trill f'' e'' d'' cis''8) g''16^4( f''! | % 27
  e''16^\accent^\trillNatural d'' cis''!^4 bes' a'_\accent_\trillFlat g' f' e') d'4 r8 d'''16^\downbow_4( cis'''! | % 28
  bes''16^\accent^\trillNatural a'' g'' f'' e''^\accent^\trillNatural d'' cis''! bes' a'_\accent_\trillFlat g' f' e' d'8) f'''16^4( e''' | % 29
  d'''16^\accent^\trill cis'''! bes'' a'' g''^\accent^\trill f'' e'' d'' cis''!_\accent_\trill bes' a' g' f'8) c'''16^4( b'' | % 30
  a''16^\accent^\trill g'' fis''! e'' dis''8) c'''16( b'' a''^\accent^\trill g'' fis'' e'' dis''8) a''16_3_"I"( g'' | % 31
  fis''16^\accent^\trillNatural e'' dis''_4 c''_2 b'_\accent_\trillNatural a' g' fis' e'4) r8 f''16^4( e'' | % 32
  d''!16^\accent^\trill c'' b' a' gis'!8) e''16^4( d'' c''^\accent^\trill b' a' gis' a'8) d''16( c'' | % 33
  b'16_\accent_\trillNatural a' gis'!_4 f'_2 e'8) e''16( d'' c''^\accent^\trill b' a' gis' a'8) c''16^4( b' | % 34
  a'16_\accent_\trill g' f' e' dis'8) c''16_( b' a'_\accent_\trill g' f' e' dis'4) | % 35
  a''8._4_\flageolet( dis''16)_2 \afterGrace dis''4^\accent^\trill( { cis''!16\=1( dis''\=1) } e''4) r8 a''16^\downbow_3( gis''! | % 36
  fis''!16^\accent^\trill e'' d''! cis''! b'_\accent_\trill a' gis' fis' e'_\accent_\trill d' cis' b a8) cis'''16^4( b'' | % 37
  a''16^\accent^\trill gis'' fis'' e'' d''^\accent^\trill cis'' b' a' gis'_\accent_\trill fis' e' d' cis'8) b''16^4( a'' | % 38
  gis''16^\accent^\trill fis'' e'' d'' cis''^\accent^\trill b' a' gis' fis'_\accent_\trill e' d' cis' b8) d'''16^4( cis''' | % 39
  b''16^\accent^\trill a'' gis'' fis'' e''^\accent^\trill d'' cis'' b' a'_\accent_\trill gis' fis' e' d'8) cis'''16^4( b'' | % 40
  a''16^\accent^\trill gis'' fis'' e'' d''^\accent^\trill cis'' b' a' gis'_\accent_\trill fis' e' d' cis'8) e'''16^4( d''' | % 41
  cis'''16^\accent^\trill b'' a'' gis'' fis''8) d'''16^4( cis''' b''^\accent^\trill a'' gis'' fis'' e''8) cis'''16^4( b'' | % 42
  a''16^\accent^\trill gis'' fis'' e'' d''8) b''16^4( a'' gis''^\accent^\trill fis'' e''_0 d''_2 cis''4) | % 43
  fis''8.^4( gis'16)^2 \afterGrace gis'4_\trill( { fis'16 gis' } a'4) r8 g''16^\downbow^4( fis'' | % 44
  e''16^\accent^\trill d'' cis'' b' a'_\accent_\trill g' fis' e' d'8) fis'''16^4( e''' d'''^\accent^\trill cis''' b'' a'') | % 45
  \afterGrace gis''!2^\trill( { fis''16 gis'' } a''4) r8 g''16^\downbow^4( fis'' | % 46
  e''16^\accent^\trill d'' cis'' b' a'_\accent_\trill g' fis' e' d'8) fis'''16^4( e''' d'''^\accent^\trill cis''' b'' a'') | % 47
  \afterGrace gis''!2^\trill( { fis''16 gis'' } a''8) fis''16^4( e'' d''^\accent^\trill cis'' b' a') | % 48
  \afterGrace gis'2_\trill_2( { fis'16 gis' } a'8) a'16^4( gis' fis'_\accent_\trill e' d' cis') | % 49
  b8.( e'16)^2^"G"_"D" \afterGrace e'4_\accent_\trill( { dis'16 e') } a4 r \bar "|." % 50
}
