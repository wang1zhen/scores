\version "2.24.4"

% 中提琴版 王昌海改编、编订，人民音乐出版社。第 28–31 页

"viola-51" = \absolute {
  \clef alto \key c \minor \numericTimeSignature \time 4/4
  \voiceOne
  <c c'>4\f~ c'16 g( a b c'^1 d' ees' f' ees' d') ees'\downbow c'\upbow | % 1
  \voiceOne aes'4.^1^3 \stemDown aes'8 \oneVoice g'(^2 aes'16 f') ees'8(^1 f'16 d') | % 2
  \voiceOne ees'4\> \oneVoice c c'\p~ c'16 c'(\downbow d'^0 ees') | % 3
  \voiceOne d'4.(\tenuto^0_\markup \italic "cresc." d'8)\staccato e'4^1 r | % 4
  f'4 \oneVoice c \voiceOne c''4.\f c''8 | % 5
  c''4~ c''16 c''(^4 bes' aes') bes'8.(^3^2 g'16^1) aes'8.( bes'16) | % 6
  aes'4 \oneVoice c f'8^2\mf~( f'32 ees'! d' ees' f'8. c'16) | % 7
  \voiceOne f'4.( g'16 aes') \oneVoice g'8.( f'16) ees'8.( d'16) | % 8
  \voiceOne ees'4~( ees'16 f'32 ees' d'16 ees') ees'4.\trill\<( d'8) | % 9
  \voiceOne d'4\f~ d'16 d'( e' fis' \oneVoice g'^1 a' bes' c'' bes' a') bes'\downbow g'\upbow | % 10
  \voiceOne ees''4.^1^3 ees''8 \oneVoice d''8.(^3 c''32 bes') a'8.( bes'16) | % 11
  \voiceOne b'4.(^2^1 \oneVoice ees'16 d') ees'8.( g'16\staccato^1) c''8.( ees'16\staccato) | % 12
  \voiceOne c''4^2~( c''16 bes'! c'' a') \oneVoice bes'8.(^3_\markup \italic "dim." g'16\staccato) des''8.(^4 f'16\staccato^2) | % 13
  \voiceOne des''4^3~( des''16 c'' bes' aes'!) \oneVoice g'8.( aes'16\staccato^2) bes'8.( g'16\staccato) | % 14
  <f' aes'>4\p f8.(\mp g16\staccato) aes8.^1^"IV" bes16\staccato\downbow c'8.( ees!16\staccato^2) | % 15
  \voiceOne aes'4~ aes'16 bes'\tenuto^2 aes'( bes') bes'4.\trill( aes'8) | % 16
  g'4^3~ g'16_\markup \italic "cresc." f'( ees' d' \oneVoice ees' f' g' aes') bes'( c'' d'' bes') | % 17
  ees''4\mf c8.( d''16\staccato\flageolet) c''8.^4 bes'16 a'8.( g'16\staccato) | % 18
  \voiceTwo fis'4~ \oneVoice fis'16 c'(\mp bes a^1) bes8.( g'16\staccato) a8.( g16\staccato) | % 19
  fis8.(^1 a'16\staccato) bes'8.( c''16\staccato) d'8.(^0 c''16\staccato^2) bes'8.( a'16\staccato) | % 20
  \voiceOne bes'4~ bes'16 g'( f' ees' \oneVoice d'_\markup \italic "cresc." c' bes a bes g) a\downbow bes\upbow | % 21
  \voiceOne <ees'? bes'>4\mf\<~ ees'16\! d'(^4 c' bes) \oneVoice c'(\tenuto^1 bes' a' bes' c'' a' bes' c'') | % 22
  fis'16(^1 g' fis' g' a' fis' g' a') c'(_\markup \italic "cresc." d' c' d' ees' c' d' ees') | % 23
  a16(_1 bes a bes c' a bes c') d(\f\tenuto e fis g a bes c') a | % 24
  bes16 d'(_\markup \italic "rit." e' fis' g' a' bes' c'') d''4~ d''16 c''( bes' a') | % 25
  bes'8.(^3_\markup \italic "sostenuto" fis'16\staccato) g'8.(^1 c'16\staccato^2) \voiceOne g'4 fis'8.\trill^1( g'16) \bar "||" % 26
  \time 3/8 \tempo "(Allegeo moderato)" \oneVoice <g_0 d' g'^1>4^"//" g'8\pp | % 27
  aes'!8 c' d' | % 28
  ees'8^2 g'16 f' g' ees' | % 29
  f'8 a^1 b | % 30
  c'8^2 ees'16 d' ees' c' | % 31
  d'16( ees' f' g') aes'!8 | % 32
  b8\trill( g16) f'(^2 ees' d') | % 33
  ees'16( f') d'( ees' f' d') | % 34
  ees'16( d' ees') g' \clef treble c''^1\p d'' | % 35
  ees''8 g'^1 a'^2 | % 36
  bes'8^2 d''16 c'' d'' bes' | % 37
  c''8 e'^1 fis' | % 38
  g'8^2 bes'16 a' bes' g' | % 39
  a'16( bes' c'' d'' g') ees''!\upbow | % 40
  fis'16^2\downbow ees''(\upbow d'' c'' bes' a') | % 41
  \voiceOne bes'16(\accent c'') a'(\accent bes' c'' a') | % 42
  \oneVoice bes'16^3 g' d'(\pp ees' f'! d') | % 43
  e'16 c'' g'( aes'! bes' g') | % 44
  aes'16 f' c'( d' ees'! c') | % 45
  d'16(_0 ees' f' g' aes' f') | % 46
  \clef alto g'16( f' ees' d' c' bes | % 47
  aes8) c'^2\upbow\p d' | % 48
  ees'8 g16 f g ees | % 49
  f8 a^1 b | % 50
  c'8 ees16 d ees c | % 51
  d16( ees^1 f g) aes! f | % 52
  b16( c' d' ees') f' d'^0 | % 53
  \voiceOne ees'16(\accent f') d'(\accent ees' f' d') | % 54
  \oneVoice \stemUp ees'16(^4 d' c') d' ees' f' | % 55
  \stemNeutral g'16(\mp f') g'8 a' | % 56
  bes'8 d'16 c' d' bes | % 57
  c'16( d'^0) e'8^1 fis' | % 58
  g'8 bes16 a bes g | % 59
  a16( bes^1 c' d') ees' c' | % 60
  fis'16( g' a' bes') c'' a'^0 | % 61
  \voiceOne bes'16(\accent c'') a'(\accent bes' c'') a' | % 62
  \oneVoice <g d' bes'>16\mf \clef treble g'(^2 a' bes' c'' d'' | % 63
  ees''!16) c'( d' ees' f' g' | % 64
  aes'!16) f'( g' aes' bes' c'' | % 65
  d''16) \clef alto bes( c' d' ees' f' | % 66
  g'16)_\markup \italic "dim." ees'(^1 f' g' aes' bes') | % 67
  c''16( bes' aes' g' f' ees') | % 68
  aes'16( g' f' ees' d' c') | % 69
  f'16( ees' d' c' bes a) | % 70
  ees'16([^4\p d' c' bes)] bes'8^3\upbow\mp | % 71
  c''8 ees'16(^3 g'^1) ees'(^4 aes'!^2) | % 72
  g'16 c'' bes' aes' c'' aes' | % 73
  aes'8 c'16(^3 ees') d'(^4 f') | % 74
  ees'16 aes' g' f' g' ees' | % 75
  f'16( g' aes' bes') c''8 | % 76
  ees'16( d') c'( bes) c'( d') | % 77
  ees'16[ f'] \voiceOne f'8.^\trillParen( ees'16) | % 78
  \oneVoice <ees bes ees'>8 g'16\mf f' g' ees' | % 79
  bes'8^1 d'16([^0 bes') e'(^2 bes')] | % 80
  f'16(^2 bes') aes' g' aes' f' | % 81
  c''8 ees'!16( c'') f'( c'') | % 82
  g'16( c'') bes'^3_\markup \italic "cresc." aes' bes' g' | % 83
  ees''8 g'16( ees'') aes'( ees'') | % 84
  bes'16( d'') f'(^2 d'') g'( d'') | % 85
  aes'16( c'') ees'( c'') f'( c'') | % 86
  g'16( c'') b'\f a' b' g' | % 87
  aes'!16( bes'!) c''8 d'' | % 88
  ees''16( aes') g' f' g' ees' | % 89
  f'16( g') a'(^0 f') b'( f') | % 90
  c''16( f') ees' d' ees' c' | % 91
  d'16(\mf ees' f' d') b( c' | % 92
  d'16 b) g( a b) f\upbow | % 93
  ees16( g c') f_\markup \italic "cresc." g b | % 94
  a16( c' f') b^1 c' ees' | % 95
  d'16( f' bes'!) e'^3 f' aes' | % 96
  f'16(\f^4 g'^1) ees'!( g') d'( g') | % 97
  ees'16( g') ees'(_\markup \italic "poco dim." c'') ees'( bes') | % 98
  ees'16( a') f'( a') ees'( a') | % 99
  d'16(^2 aes'!^1) d'( bes') d'( aes') | % 100
  ees'16(^3 aes'^2) g'^2\f f' g'\accent bes'\accent | % 101
  ees''8 g^0\downbow a | % 102
  bes8 d''16 c'' d'' bes' | % 103
  c''8 e_2\downbow fis_1 | % 104
  g8 bes'16 a' bes' g' | % 105
  a'16( bes' c'' a') fis'(^1 g' | % 106
  a'16 fis') d'(^0 e' fis') c'\upbow | % 107
  bes16( d'^0 g') c' d' fis' | % 108
  g4 d'8^0\downbow\mp | % 109
  \voiceOne d'4. | % 110
  \oneVoice bes16( d' g') e' f'! d' | % 111
  e'16 c'( bes a bes g) | % 112
  aes!16( c' f') d' ees'! c' | % 113
  \voiceOne r8 \slurFromLower d'16^0_( ees' d' ees') | % 114
  \oneVoice f'16( g' f' g') aes' f' | % 115
  b'16 f' d'' aes'( g' f') | % 116
  ees'16 g' d'(\> ees' f' d' | % 117
  ees'16)\p c'(\upbow b c' d' b | % 118
  c'16) ees'(_\markup \italic "cresc." d' ees' f' d' | % 119
  e'16) bes( aes bes c' aes | % 120
  bes16) f'( e' f' g' e' | % 121
  f'16) aes( g aes bes g | % 122
  aes16) g'( f' g' aes' f' | % 123
  g'16) e(\upbow\mf d e f d) | % 124
  e16( f g aes bes) g | % 125
  aes16 g(_\markup \italic "cresc." aes bes c' d') | % 126
  e'16( f' g' aes' bes') g' | % 127
  aes'16 g' f' e' f' g' | % 128
  aes'16(^1 bes') c'' des'' bes'\f c'' | % 129
  des''16( bes') f'( aes') g'( bes') | % 130
  aes'16( des'') c'' bes' c'' aes' | % 131
  bes'16( g')\flageolet^4 d'!(^3 f') e'( g') | % 132
  f'16( bes') aes' g' aes' f' | % 133
  g'16( aes' bes' g') e'(^1 f' | % 134
  g'16 e') c'(^2 d' e') bes\upbow | % 135
  aes16(^1 c' f') bes c' e' | % 136
  f'8\staccato\> f\staccato aes'\staccato^1\upbow\! | % 137
  \voiceOne aes'8(\mp f'16^4 d'^2 f' d') | % 138
  \oneVoice bes16^2_\fing "(1)" aes' f'( d'^0 f' d') | % 139
  bes16 c''(^4 bes' aes' g'^3 f') | % 140
  g'16( f' ees') g' f' aes'^2 | % 141
  \voiceOne g'4. | % 142
  \oneVoice aes16 g'\flageolet^4 ees'(^3 c' ees' c') | % 143
  aes16 bes'( aes' g'^3 f' ees') | % 144
  f'16( ees' d') f' ees' g' | % 145
  \voiceOne f'4. | % 146
  \oneVoice g'16 f' d'(^4 b d' b) | % 147
  g16 aes'(_\markup \italic "cresc." g' f' ees' d') | % 148
  ees'16( d' ees' f' g') g | % 149
  aes8\mf c'' d''^3 | % 150
  ees''8^4 g16^3 f g ees | % 151
  f8 a'^0 b' | % 152
  c''8 ees16 d ees c | % 153
  d16 c'(\mp b a g) f'(^4_\markup \italic "dim." | % 154
  ees'16 d') c''( b' a' g') | % 155
  c''16\p g' aes'! f'^1 g' d' | % 156
  ees'16( d' c') ees' d'^0 f'^2 | % 157
  ees'16 c'' g' ees' f' d' | % 158
  ees'16 d' c' ees' g^0 bes^2 | % 159
  a16 c' f' d'^0 ees'^4 c' | % 160
  d'16( c' bes) d' c' ees' | % 161
  d'16 f'_\markup \italic "cresc." bes' g' aes'! f'^2 | % 162
  g'16( f' ees') g' f' aes' | % 163
  g'16 bes' ees'' c'' d'' b' | % 164
  c''16 bes'! aes' c'' g' c'' | % 165
  f'16\mf ees''( d'' b' c'' d'') | % 166
  g'16 ees''( d'' b' c'' d'') | % 167
  aes'16 ees''( d'' b' c'' d'')_\markup \italic "cresc." | % 168
  fis'16 ees''( d'' b' c'' d'') | % 169
  g'16 ees''( d'' b' c'' d'') | % 170
  \voiceOne r8_\=1( f'16^( ees' f' d')\=1) | % 171
  ees'16( g' c'') ees'\upbow f' ees' | % 172
  d'16( f' b') aes' g' f' | % 173
  ees'16( g' c'') ees' f' ees' | % 174
  \oneVoice d'16 c''( b') d'' g'8^1\f | % 175
  aes'8 c' d' | % 176
  ees'8^2 g'16 f' g' ees' | % 177
  f'8 a^1 b | % 178
  c'8^2 ees'16 d' ees' c' | % 179
  d'16( ees' f' g') aes' f' | % 180
  c''16(^2 b' a'^4 g') c''( b') | % 181
  c''16[^1 d''] \voiceOne d''8.\trill( c''16) | % 182
  \oneVoice c''16(\> bes'! aes'! g' aes') f'\! | % 183
  e'16^1 des''( c'' bes' aes' g') | % 184
  aes'16( g' f' d'_\markup \italic "dim." ees'!) c' | % 185
  b16 aes'( g' f' ees' d') | % 186
  ees'16(^3 d' c' a bes!) g | % 187
  fis16^1 ees'( d' c' b^2 a) | % 188
  b16(\mp a) g(\downbow b d' f'!) | % 189
  aes'!16( g') g'( f') f'( ees') | % 190
  ees'16 c' g(_\markup \italic "cresc." c'^1 ees' g') | % 191
  c''16( bes') bes'( a') a'( c'') | % 192
  fis'16^1 c' g( c' fis' a') | % 193
  c''16( d''32 ees'') d''16( c'') c''(^2 b') | % 194
  b'16 d''\flageolet^4 b'^3 g' d'^2 g^0 | % 195
  f8\f^1 c''16( b' a' g') | % 196
  c''8 ees^1\downbow f | % 197
  g8^2 bes'!16 aes'! bes' g' | % 198
  aes'8 c d | % 199
  ees8 g'16 f' g' ees' | % 200
  f'8 a b | % 201
  c'8^1 ees'16\downbow d' ees' c' | % 202
  f8^1 des''16(^3 c'' b' c'') | % 203
  aes'16( g' fis' g' ees' d') | % 204
  c'16(^1 ees' des' c' b^1 c'^2) | % 205
  fis16(_3 g_0 a_1 b c'_1 d') | % 206
  ees'16( d' c' d' ees') f'!\downbow | % 207
  g'16\flageolet\upbow d'(^2 ees') c' g^2 b | % 208
  \voiceOne r8_\=1( bes!16^(^2 aes bes g)\=1) | % 209
  aes16( c' f') aes\upbow bes aes | % 210
  g16( bes e') des' c' bes | % 211
  aes16( c' f') aes bes aes | % 212
  g16( bes e') des' c' bes | % 213
  aes16( c' f') d'!_\markup \italic "cresc." ees'! c' | % 214
  \oneVoice \stemUp <d_1 b^2>16 ees'(^1 d'^0 c'^3 b a) | % 215
  \stemNeutral <ees g>16 g'(_\markup \italic "rit." f' ees' d' c') | % 216
  <e c' g' bes'!>8 r r | % 217
  f16\downbow_\markup \italic "sosttenuto" a'( g' f' ees'! d') | % 218
  \stemUp <fis c' ees'>8 \stemNeutral r r | % 219
  g16^0\ff\accent\tenuto\downbow ees''(^2_\markup \italic "a tempo" d'') b'( c'') g'( | % 220
  aes'16) fis'(^1 g') d'( ees') b( | % 221
  c'16)[ fis\staccato_3\upbow] g8\noBeam\downbow <g f'! b'>\noBeam\upbow | % 222
  <c g e' c''>4.\downbow \bar "|." % 223
}

"viola-51-lower" = \absolute {
  \key c \minor \numericTimeSignature \time 4/4
  \voiceTwo
  s1 | % 1
  <c b>4 s2. | % 2
  c'4 s2. | % 3
  b2_2 bes4_2~\=1( bes16 aes^1^\upbow bes^2 g\=1) | % 4
  aes4 s <aes f'>4. r8 | % 5
  <c g f'>4 r e'8 s s4 | % 6
  f'4 s2. | % 7
  b4._3 r8 s2 | % 8
  <c g>4 s2. | % 9
  g4 s2. | % 10
  <g fis'>4. s8 s2 | % 11
  <g f'!>4. s8 s2 | % 12
  <g_0 d'>4 s2. | % 13
  <g e'>4 r s2 | % 14
  s1 | % 15
  <d bes>4 s2. | % 16
  <ees bes>4 s2. | % 17
  s1 | % 18
  \voiceOne d''4^1^2 \voiceTwo s2. | % 19
  s1 | % 20
  <g d'>4 s2. | % 21
  <c g>4 s2. | % 22
  s1 | % 23
  s1 | % 24
  s1 | % 25
  s2 d'4_2 s | % 26
  \time 3/8 s4. | % 27
  s4. | % 28
  s4. | % 29
  s4. | % 30
  s4. | % 31
  s4. | % 32
  s4. | % 33
  s4. | % 34
  s4. | % 35
  s4. | % 36
  s4. | % 37
  s4. | % 38
  s4. | % 39
  s4. | % 40
  s4. | % 41
  g'8 d'4 | % 42
  s4. | % 43
  s4. | % 44
  s4. | % 45
  s4. | % 46
  s4. | % 47
  s4. | % 48
  s4. | % 49
  s4. | % 50
  s4. | % 51
  s4. | % 52
  s4. | % 53
  c'8 g4 | % 54
  s4. | % 55
  s4. | % 56
  s4. | % 57
  s4. | % 58
  s4. | % 59
  s4. | % 60
  s4. | % 61
  g'8 d'4 | % 62
  s4. | % 63
  s4. | % 64
  s4. | % 65
  s4. | % 66
  s4. | % 67
  s4. | % 68
  s4. | % 69
  s4. | % 70
  s4. | % 71
  s4. | % 72
  s4. | % 73
  s4. | % 74
  s4. | % 75
  s4. | % 76
  s4. | % 77
  s8 bes s | % 78
  s4. | % 79
  s4. | % 80
  s4. | % 81
  s4. | % 82
  s4. | % 83
  s4. | % 84
  s4. | % 85
  s4. | % 86
  s4. | % 87
  s4. | % 88
  s4. | % 89
  s4. | % 90
  s4. | % 91
  s4. | % 92
  s4. | % 93
  s4. | % 94
  s4. | % 95
  s4. | % 96
  s4. | % 97
  s4. | % 98
  s4. | % 99
  s4. | % 100
  s4. | % 101
  s4. | % 102
  s4. | % 103
  s4. | % 104
  s4. | % 105
  s4. | % 106
  s4. | % 107
  s4. | % 108
  s4. | % 109
  r8^\=1( c'16( bes c' a)\=1) | % 110
  s4. | % 111
  s4. | % 112
  s4. | % 113
  b4. | % 114
  s4. | % 115
  s4. | % 116
  s4. | % 117
  s4. | % 118
  s4. | % 119
  s4. | % 120
  s4. | % 121
  s4. | % 122
  s4. | % 123
  s4. | % 124
  s4. | % 125
  s4. | % 126
  s4. | % 127
  s4. | % 128
  s4. | % 129
  s4. | % 130
  s4. | % 131
  s4. | % 132
  s4. | % 133
  s4. | % 134
  s4. | % 135
  s4. | % 136
  s4. | % 137
  aes'4. | % 138
  s4. | % 139
  s4. | % 140
  s4. | % 141
  \slurUp g'8( ees'16 c' ees' c') | % 142
  s4. | % 143
  s4. | % 144
  s4. | % 145
  f'8( d''16 b' d'' b') | % 146
  s4. | % 147
  s4. | % 148
  s4. | % 149
  s4. | % 150
  s4. | % 151
  s4. | % 152
  s4. | % 153
  s4. | % 154
  s4. | % 155
  s4. | % 156
  s4. | % 157
  s4. | % 158
  s4. | % 159
  s4. | % 160
  s4. | % 161
  s4. | % 162
  s4. | % 163
  s4. | % 164
  s4. | % 165
  s4. | % 166
  s4. | % 167
  s4. | % 168
  s4. | % 169
  s4. | % 170
  \slurNeutral g4. | % 171
  g8 s4 | % 172
  g8 s4 | % 173
  g8 s4 | % 174
  s4. | % 175
  s4. | % 176
  s4. | % 177
  s4. | % 178
  s4. | % 179
  s4. | % 180
  s4. | % 181
  s8 g' r | % 182
  s4. | % 183
  s4. | % 184
  s4. | % 185
  s4. | % 186
  s4. | % 187
  s4. | % 188
  s4. | % 189
  s4. | % 190
  s4. | % 191
  s4. | % 192
  s4. | % 193
  s4. | % 194
  s4. | % 195
  s4. | % 196
  s4. | % 197
  s4. | % 198
  s4. | % 199
  s4. | % 200
  s4. | % 201
  s4. | % 202
  s4. | % 203
  s4. | % 204
  s4. | % 205
  s4. | % 206
  s4. | % 207
  s4. | % 208
  c4.\accent | % 209
  c8 s4 | % 210
  c8 s4 | % 211
  c8 s4 | % 212
  c8 s4 | % 213
  c8 s4 | % 214
  s4. | % 215
  s4. | % 216
  s4. | % 217
  s4. | % 218
  s4. | % 219
  s4. | % 220
  s4. | % 221
  s4. | % 222
  s4. \bar "|." % 223
}
