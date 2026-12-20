\version "2.24.4"

% Alan Bonds 中提琴改编版。行末数字对应参考 PDF 的小节编号。
% 表情、指法与把位参照 Schirmer Vol. 521 小提琴分谱（Leopold Lichtenberg 编订）。
% 速度文字出自小提琴分谱，四分音符每分钟 144 拍取自参考 MSCZ 的回放速度。
% 第 4 小节第 8 音在原谱错位至行首，按绘制顺序和再现部第 113 小节复位。
\header {
  title = "Moto Perpetuo"
  composer = "Nicolò Paganini, Op. 11"
  arranger = "Viola transcription by Alan Bonds  ·  Fingerings after L. Lichtenberg"
  tagline = ##f
}

#(set-global-staff-size 20)
global = {
  \key f \major
  \time 4/4
}

closingGrace = \appoggiatura { f'16[ c''] }

violaMusic = \absolute {
  \global
  \clef alto
  \tempo "Allegro vivace" 4 = 144
  \textSpannerDown
  \autoLineBreaksOff
  \autoPageBreaksOff
  r2 f'16\p_\markup \italic "dolce"^\markup \italic "spiccato"[ g' f' e'] f'16[ g' a' f'] |                  % 1
  % 第一结尾仅两拍，反复时在此恢复四拍。
  \repeat volta 2 {
    \time 4/4
    g'16[ f' e' d'] c'16[ d' e' f'] g'16[ a' bes' a'] c''16[ bes' a' g'] |                                   % 2
    a'16^4[ bes' a'^0 g'] f'16[ g' a' bes'] c''16[ bes' a' g'] fis'!16[ a' d'' c''] | \break                 % 3
    bes'16[ a' g' f'!] e'16[ g' c'' bes'] a'16[ g' f' e'] d'16[ g' a' g'] |                                  % 4
    f'16[ e' d' c'] b!16[ c' d' e'] f'16[ g' f' e'] f'16[ g' a' f'] |                                        % 5
    g'16[ f' e' d'] c'16[ d' e' f'] g'16[ a' bes' a'] c''16[ bes' a' g'] | \break                            % 6
    a'16^4[ bes' a'^0 g'] f'16[ g' a' bes'] c''16[ bes' a' g'] fis'!16[ a' d'' c''] |                        % 7
    bes'16[ a' g' f'!] e'16[ g' c'' bes'] a'16[ g' f' e'] d'16[ f' bes' a'] |                                % 8
    g'16[ f' e' d'] cis'!16[ e' a' g'] f'16[ e' d' c'!] b!16[ d' g' f'] | \break                             % 9
    e'16[ d' c' d'] e'16[ f' g' f'] e'16[ f' g' a'] bes'16[ c'' d'' c''] |                                   % 10
    d''16\cresc[ c'' b'! c''] d''16[ c'' bes'! a'] c''16[ bes' a' bes'] c''16[ bes' a'^0 g'^1] |             % 11
    bes'16[ a' gis'! a'] bes'16[ a'^0 g'!^3 f'] a'16[ g' fis'! g'] a'16[ g' f'! e'] | \break                 % 12
    f'16[ c' d' e'] f'16[ g' a' bes'] \clef treble c''16\f[ bes' a' bes'] c''16\decresc[ d''^1 e'' f''] |    % 13
    d''16[ e'' f'' e''] g''16[ f'' e'' d''] d''16^3[ c'' b'! c''] e''16[ d'' c'' bes'!] |                    % 14
    a'16^4\cresc[ c' d' e'] f'16[ g' a' bes'] c''16\f[ bes' a' bes'] c''16[ d''^1 e'' f''] | \break          % 15
    d''16\decresc[ e'' f'' e''] g''16[ f'' e'' d''] d''16^3[ c'' b'! c''] e''16[ d'' c'' bes'!\!] |          % 16
    a'16_\markup \italic "dolce"[ c'' bes' a'] bes'16[ c'' d''^1 e''] f''16[ e'' f'' e''] g''16[ f'' e'' d''] | % 17
    cis''!16^1[ d''^2 e'' d''] cis''16[ a'^0 b'!^1 cis''] d''16^1[ e'' f'' e''] f''16[ e'' d'' c''!^2] | \break % 18
    b'!16[ c'' d'' c''] b'16[ g' a' b'] c''16[ b' c'' d''] e''16[ d'' c'' b'] |                              % 19
    \clef alto c''16[ b'! a' gis'!] a'16[ b' c'' b'] d''16[ c'' b' a'] g'!16[ fis'! e' fis'] | \break        % 20
    g'16[ g a b!] c'16[ d'\< e' fis'!] \clef treble g'16^1[ a' b'! c''] d''16[ e'' f''! g''\!] |             % 21
    f''16[ e'' g'' e''] d''16^3[ c'' e'' c''] b'!16[ a' c'' a'] g'16[ fis'! a' fis'] | \break                % 22
    \clef alto g'16[ g a b!] c'16[ d'\< e' fis'!] g'16[ a' b'! c''] d''16[ b' g' f'!\!] |                    % 23
    f'16[ e' g' e'] d'16^2[ c' e' c'] b!16^2[ a c' a] g16^2[ fis! a fis] | \break                            % 24
    g16^0[ b! d' g'] fis'!16\accent[ a' d'' c''] b'!16[ d'' b' g'] fis'16\accent[ d' c' a] |                 % 25
    g16[ b! d' g'] fis'!16\accent[ a' d'' c''] b'!16[ d'' b' g'] fis'16\accent[ d' c' a] | \break            % 26
    g16\<[ b! d' g'^1] b'!16[ d'' fis''! g''\!] f''!16[ e'' d'' c''^2] b'16[ a' g' f'] |                     % 27
    e'16\<[ f' g' a'] b'!16[ c'' d'' e''\!] d''16[ c'' b' a'] gis'!16[ f'! e' d'] | \pageBreak               % 28
    c'16\<[ d' e' fis'!] gis'!16[ a' b'! c''\!] bes'!16[ a' g'! f'!] e'16[ d' c' bes] |                      % 29
    a16\<[ b! c' d'] e'16[ f' g' a'\!] a'16[ g' e' g'] g'16[ f' e' d'^0] |                                   % 30
    c'16^4[ g'' e'' d''] cis''!16^1[ e''^3 a'^0 cis''] d''16[ f'' d'' c''!] b'!16^1[ d''^3 g' b'] | \break   % 31
    c''16[ e'' c'' b'!] a'16[ c'' f' a'] b'16[ d'' b' a'] gis'!16[ b' e' gis'] |                             % 32
    a'16[ c'' a' g'!] fis'!16[ a' d' fis'] \clef treble g'16^1\<[ a' b'! c''] d''16[ e'' f''! g''\!] |       % 33
    f''16[ e'' g'' e''] e''16[ d'' f'' d''] d''16^2[ c'' e'' c''] c''16^2[ b'! d'' b'] | \break              % 34
    \clef alto c''16[ g' e' d'] cis'!16[ bes'!^4 a'^4 g'] f'16[ e' d' c'!] b!16[ a' g' f'] |                 % 35
    e'16[ d' c' b!] a16[ g' f' e'] d'16[ c' b a] gis!16[ f' e' d'] |                                         % 36
    c'16[ b! a g!^0] fis!16^1[ e' d' c'] b16^2\<[ g a b] c'16[ d' e' f'!\!] | \break                         % 37
    g'16[ a' g' e'] f'16[ g' f' d'] e'16[ f' e' c'] d'16[ e' d' b!] |                                        % 38
    c'16[ e' g' c''] b'!16\accent[ d'' c'' a'^0] g'16^1[ b' d'' g''] fis''!16\accent[ g'' f''! d''] |        % 39
    c''16^2[ e'' d'' c''] b'!16\accent[ d'' c'' a'] g'16[ fis'! a' g'] f'!16\accent[ e' f' d'] | \break      % 40
    c'16[ e' d' c'] b!16\accent[ d' c' a] g16[ fis! a g] f!16\accent[ e f d] |                               % 41
    c16[ e g c'] b!16\accent[ g f d] c16[ e g c'] b16\accent[ g f d] |                                       % 42
    c16[ e g c'] e'16[ g' b'! c''] b'16[ c'' b' c''] b'16[ c'' b' c''] | \break                              % 43
  }
  \alternative {
    {
      cis''!16\cresc[ d'' cis'' d''] cis''16[ d'' cis'' d''] c''!16[ bes'! a' bes'] c''16[ bes' a' g'] |     % 44
      f'16[ e' g' f'] e'16[ f' d' e'] c'16[ d' c' b!] c'16[ e' d' f'] | \break                               % 45
      e'16[ g' f' a'] g'16[ bes' a' c''] bes'16\decresc[ g' e' c'] des'!16[ c' b! c'] |                      % 46
      \time 2/4
      d'!16\![ c' b! c'] des'!16[ d'!^0 ees'! e'!] | \break                                                  % 47
    }
    {
      \time 4/4
      cis''!16\mf[ d'' cis''\cresc d''] cis''16[ d'' cis'' d''] c''!16[ bes' a' bes'] c''16[ bes' a' g'] |   % 48
      f'16[ e' g' f'] e'16[ f' g' a'] bes'16^4[ a'^4 g' f'] e'16[ g' e' d'] | \break                         % 49
      cis'!16[ d' e' d'] cis'16[ e' cis' bes!] a16^2[ bes^3 gis!^1 bes] a16\dim[ bes gis bes] |              % 50
      \time 2/4
      a16[ bes gis! a^1] bes16[ b! c' cis'!\!] | \bar "||" \break                                            % 51
    }
  }

  % 第二结尾之后仍有两拍，保留原谱的双小节线。
  d'16^4_\markup \italic "dolce"[ e' d'^0 cis'!] d'16^4[ e' f' d'^0] |                                       % 52
  \time 4/4
  e'16[ d' cis'! b!] a16[ b cis' d'] e'16[ f' g' f'] a'16[ g' f' e'] |                                       % 53
  f'16[ g' f' e'] d'16[ cis'! d' e'] f'16[ g' f' e'] f'16[ g' a' f'] | \break                                % 54
  g'16[ f' e' d'] c'16[ d' e' f'] g'16[ a' bes' a'] c''16[ bes' a' g'] |                                     % 55
  a'16^4[ bes' a'^0 g'] f'16[ e' f' g'] a'16^4\cresc[ b'! a'^0 gis'!] a'16^4[ b' c'' a'^0] |                 % 56
  b'!16[ a' gis'! f'] e'16[ fis'! gis' a'] \clef treble b'16[ c'' d'' c''] e''16[ d'' c'' b'] | \break       % 57
  c''16[ e''^2 dis''!\decresc e''] f''16[ e'' d''! c''^2] b'!16[ d'' cis''! d''] e''16[ d'' c''! b'] |       % 58
  a'16\!_\markup \italic "dolce"[ c'' b'! c''] d''16[ c'' b' a'] gis'!16[ a' b' c''] d''16[ b' a' gis'] | \pageBreak % 59
  \clef alto a'16^4[ cis''! e'' d''] cis''16[ bes'! a' g'!] fis'!16[ g' a' bes'] cis''16[ d'' ees''! fis'] | % 60
  f'!16[ b'! d'' c''] b'16[ a' g' f'] e'16[ f' g' a'] bes'!16[ c'' des''! e'] | \break                       % 61
  ees'!16[ a' c'' bes'] a'16[ g' f' ees'] d'16\cresc[ ees' f' g'] a'16[ bes' c'' bes'] |                     % 62
  \clef treble g'16[ a' bes' c''] d''16[ ees''! f'' g''] g''16[ f'' ees'' d''] f''16[ ees'' d'' c''\!] | \break % 63
  \clef alto bes'16\p[ f' e' f'] g'16[ f' e' f'] bes'16^4[ f' e' f'] d''16[ f' e' f'] |                      % 64
  ees''!16^2[ f'' ees'' d''] c''16^2[ d'' c'' bes'] a'16[ bes' c'' bes'] a'16[ g' f' ees'!] |                % 65
  d'16[ f' e'! f'] g'16[ f' e' f'] bes'16^4[ f' e' f'] d''16[ f' e' f'] | \break                             % 66
  ees''!16^2[ f'' ees'' d''] c''16^2[ d'' c'' bes'] a'16[ bes' c'' bes'] a'16[ g' f' ees'!] |                % 67
  d'16[ f' g' a'] bes'16[ a' bes' c''] d''16[ c'' bes' a'] g'16[ bes' a' g'] |                               % 68
  fis'!16\cresc[ g' a' fis'] d'16[ fis' g' a'] bes'16[ a' g' fis'] g'16[ f'! e' d'] | \break                 % 69
  cis'!16[ d' e' cis'] a16[ g' f' e'] d'16[ cis' d' f'] e'16[ dis'!^1 e'^1 g'] |                             % 70
  f'16[ e' f' a'] fis'!16[ d'' c'' a'] g'16[ d'' b'! a'] gis'!16[ f''!^4 e''^4 d''] | \break                 % 71
  cis''!16\!_\markup \italic "dolce"[ a'^0 gis'! a'^0] bes'!16[ a'^0 gis' a'^0] cis''!16[ a'^0 gis' a'^0] e''16[ a'^0 gis' a'] | % 72
  f''16^3[ g'' f'' e''] d''16[ e'' d'' cis''!^1] d''16^2[ a'^0 bes'^1 a'] g'16[ f' e' d'^0] | \break         % 73
  cis'!16^1[ a^2^\markup \small "4th str." gis! a] bes16[ a gis a] cis'16^4[ a gis a] e'16^2[ a gis a] |     % 74
  f'16^3[ g' f' e'] d'16[ e' d' cis'!^1] d'16^2[ a^1 bes a] g16^0[ f e d] | \break                           % 75
  a16[ a'^0 bes'^1 a'] cis''!16[ a' bes' a'] d''16[ a' bes' a'] e''16[ a' bes' a'] |                         % 76
  \clef treble f''16^3\cresc[ d'' e'' d''] fis''!16[ d'' ees''! d''] g''16[ d'' ees'' d''] a''16[ d'' ees'' d''] | % 77
  bes''16^4[ a'' g'' fis''!] g''16[ fis'' g''^1 a''] bes''16[ a'' c''' bes''] a''16[ g'' f''!^3 ees''!] | \break % 78
  d''16^1[ cis''!^1 d''^1\! -\tweak bound-details.left.text \markup \small "Pos. " \startTextSpan e''!] f''16^1[ g'' a'' bes''] a''16[ gis''! a'' bes''] a''16[ g''! f'' e''^4] | % 79
  d''16\decresc[ d'' ees''! d''] c''16[ bes' a'^0\stopTextSpan c''^2] \clef alto bes'16[ a' g' bes'] a'16[ g' fis'! a'] | % 80
  g'16[ a' bes' c''] bes'16[ a' g' bes'] a'16[ g' f'! a'] g'16[ f' e' g'] | \break                           % 81
  f'16[ g' a' bes'] a'16[ g' f' a'] g'16[ f' e' g'] f'16[ e' d' f'] |                                        % 82
  e'16[ gis'! a' bes'] a'16[ g'! f' a'] g'16[ f' e' g'] f'16[ e' d' f'] | \break                             % 83
  e'16[ a' bes' a'] cis''!16\cresc[ a' bes' a'] d''16[ a' bes' a'] e''16[ a' bes' a'] |                      % 84
  \clef treble f''16^3[ d'' e'' d''] fis''!16[ d'' ees''! d''] g''16[ d'' ees''! d''] a''16[ d'' ees'' d''] | \break % 85
  bes''16^4[ a'' g'' fis''!] g''16[ fis'' g''^1 a''] bes''16[ a'' c''' bes''] a''16[ g'' f''!^3 ees''!] |    % 86
  d''16[ e''! d'' cis''!^1] d''16^2[ cis'' d''^1 e''] f''16\decresc[ d'' b'!^1 gis'!^4] \clef alto f'16[ d'^0 b!^2 gis!^4\!] | \pageBreak % 87
  a16^1_\markup \italic "dolce"[ d'^4 cis'! e'] d'16^0[ f' e' g'] f'16[ a'^4 gis'! bes'] a'16[ d''^2 cis''! e''] | % 88
  \clef treble d''16[ f''^2 e'' g''] f''16[ a''^2 g'' bes''] a''16[ bes'' gis''! bes''] a''16[ bes'' gis'' bes''] | % 89
  a''16\cresc[ d'''^4 c'''^4 bes''] a''16[ g'' f''^3 e''] d''16[ c''^2 bes' a'] g'16[ f' e' d'] | \break     % 90
  \clef alto e'16[ g' bes'^4 a'^4] g'16[ f' e' d'] cis'!16[ bes a g] f16[ e d cis!] |                        % 91
  d16\! \clef treble a'^4_\markup \italic "dolce"[ gis'! a'^0] b'!16[ a'^0 gis' a'^0] d''16[ a'^0 gis'^1 a'^0] fis''!16^3[ a'^0 gis'^1 a'^0] | % 92
  g''!16^2[ a'' g'' fis''!] e''16^2[ fis'' e'' d''] cis''!16^2[ d'' e'' d''] cis''16[ b'! a' g'] | \break    % 93
  fis'!16[ a'^4 gis'! a'^0] b'!16[ a'^0 gis' a'^0] d''16[ a'^0 gis'^1 a'^0] f''!16^3[ a'^0 gis'^1 a'^0] |    % 94
  g''16^2[ a'' g'' f''!] e''16^2[ f'' e'' d''] cis''!16^2[ d'' e'' d''] cis''16[ bes' a' g'] | \break        % 95
  \clef alto f'16[ d'' cis''! d''] e''16[ d'' cis'' d''] ees''!16[ d'' c''! bes'] a'16[ f' g' a'] |          % 96
  bes'16[ a' bes' c''] d''16[ a' bes' d''] c''16[ bes' a' g'] fis'!16[ d' e' fis'] | \break                  % 97
  g'16\cresc[ fis'! g' a'] bes'16[ fis' g' c''] bes'16[ a' g' f'!] e'16[ c' d' e'] |                         % 98
  f'16[ e' f' a'] g'16[ fis'! g'^1 bes'] a'16[ gis'! a' c''] b'!16[ g''! f''! d''\!] | \break                % 99

  % 原谱第三页
  \clef treble c''16^2^\markup \italic "dolce"_\markup \small "5th Pos."[ c'' b'! c''] d''16[ c'' b' c''] e''16[ c'' b' c''] g''16[ c'' b' c''] | % 100
  aes''!16[ bes'' aes'' g''] f''16[ g'' f'' e''^1] f''16^2[ c''^3 des''! c''] bes'16[ aes'! g' f'] | \break  % 101
  \clef alto e'16[ c'^2 b! c'] des'!16[ c' b c'] e'16[ c' b c'] g'16[ c' b c'] |                             % 102
  aes'!16[ bes' aes' g'] f'16[ g' f' e'^1] f'16[ c' des'! c'] bes16[ aes! g f] | \break                      % 103
  c16[ e g c'^1] f'16\accent[ c' aes! f] c'16^2[ e' g' c''] \clef treble f''16\accent[ c'' aes'! f'] |       % 104
  c''16^1\cresc[ e'' g'' c'''] f''16^2\accent[ c'' aes'! f'] \clef alto c'16^1[ e' g' c''] f'16^2\accent[ c' aes! f\!] | \break % 105
  c16\f\<[ e g c'] e'16[ g' b'! c''\!] b'16[ c'' b' c''] b'16[ c'' b' c''] |                                 % 106
  cis''!16\cresc[ d'' cis'' d''] cis''16[ d'' e'' d''] c''!16[ bes' a' bes'] c''16[ bes' a' g'] |            % 107
  f'16[ e' g' f'] e'16[ f' d' e'] c'16[ d' c' b!] c'16[ e' d' f'] | \break                                   % 108
  e'16[ g' f' a'] g'16[ bes' a'\decresc c''] bes'16[ g' e' c'] des'!16[ c' b! c'] |                          % 109
  d'!16[ c' b! c'] des'!16[ d'!^0 ees'! e'!] f'16\p^\markup \italic "dolce"[ g' f' e'] f'16[ g' a' f'] |     % 110
  g'16[ f' e' d'] c'16[ d' e' f'] g'16[ a' bes' a'] c''16[ bes' a' g'] | \break                              % 111
  a'16[ bes' a' g'] f'16[ g' a' bes'] c''16[ bes' a' g'] fis'!16[ a' d'' c''] |                              % 112
  bes'16[ a' g' f'!] e'16[ g' c'' bes'] a'16[ g' f' e'] d'16[ g' a' g'] |                                    % 113
  f'16[ e' d' c'] b!16[ c' d' e'] f'16[ g' f' e'] f'16[ g' a' f'] | \break                                   % 114
  g'16[ f' e' d'] c'16[ d' e' f'] g'16[ a' bes' a'] c''16[ bes' a' g'] |                                     % 115
  a'16^4[ bes' a'^0 g'\<] f'16[ a' c'' d''] ees''!16\!^\markup \italic "cresc."[ d'' c'' bes'] a'16[ g' f' ees'!] | % 116
  d'16\p\<[ f' g' a'] bes'16[ c'' d'' e''!\!] f''16^4[ e''^4 d'' c''] b'!16[ a' g' f'] | \pageBreak          % 117
  \clef treble e'16\<[ g' c'' d''^1] e''16[ f''^1 g'' a''\!] bes''16[ a'' g'' f''] e''16[ d'' c'' bes'] |    % 118
  \clef alto a'16^0[ f''^4 c''^2 a'] g'16[ e'' cis''! g'] f'16[ d'' a' f'] ees'!16[ c''! a' ees'] |          % 119
  d'16[ bes d' f'] bes'16[ d' f' bes'] \clef treble d''16^1\cresc[ f'' d'' f''^1] aes''!16[ f'' d'' b'!] | \break % 120
  c''16[ a''! g'' f''] e''16^2[ g'' f'' d''] c''16^2[ b'! d'' c''] bes'!16[ a' bes' g'] |                    % 121
  \clef alto f'16\p[ aes'!^2 g' aes'] bes'16[ aes' g' aes'^2] des''!16^4[ aes' g'^1 aes'] f''16[ aes' g'^1 aes'^1] | \break % 122
  \clef treble ges''!16^3 -\tweak bound-details.left.text \markup \small "4th Pos. " \startTextSpan[ aes''! f'' ges''] ees''!16[ f'' des''! ees''] c''16[ des'' ees'' des''] c''16[ bes' aes'! ges'!] | % 123
  f'16\cresc[ des'! ees'! f'] ges'!16[ aes'! bes' c''] des''!16[ ees''! f'' g''!] aes''!16[ f'' des'' b'!] | \break % 124
  \clef alto c''16[ b'! d''! c''] bes'!16[ a'^0 g'^3 f'] e'16\f\stopTextSpan[ d' c' bes] a16[ g f e] |       % 125
  f16\p[ aes! g aes] bes16[ aes g aes] des'!16[ aes g aes] f'16[ aes g aes] | \break                         % 126
  ges'!16[ aes'! f' ges'] ees'!16[ f' des'! ees'] c'16[ des' ees' des'] c'16[ bes aes! ges!] |               % 127
  f16[ des! ees! f] ges!16[ aes! bes c'] des'!16\cresc[ ees'! f' g'!] aes'!16[ f' des' b!] | \break          % 128
  c'16[ f' a'! c''] b'!16[ c'' bes'! a'] g'16\fz[ f' e' d'] c'16[ bes a g] |                                 % 129
  f16 \clef treble a'^0[ a''^3 g''] fis''!16[ d'' e'' fis''] g''16[ bes'' g'' f''!] e''16^1[ c'' d'' e''] | \break % 130
  f''16[ a'' f'' e''] d''16^1[ bes' c'' d''] e''16[ g'' e'' d''] cis''!16^1[ a' b'! cis''] |                 % 131
  d''16[ f'' d'' c''!] b'!16^1[ g' a' b'] c''16\<[ d'' e'' f''] g''16[ a'' bes''! g''\!] | \break            % 132
  bes''16[ a'' g'' f''] \clef alto cis''!16^2_\markup \small "1st Pos."[ d'' bes' g'] d''16[ c''! a' f'] c''16[ bes' g' e'] | % 133
  f'16[ c'' a' g'] fis'!16[ ees''! d'' c''] bes'16[ a' g' f'!] e'!16[ d'' c'' bes'] |                        % 134
  a'16[ g' f' e'] d'16[ c'' bes' a'] g'16[ f' e' d'] cis'!16[ bes'^4 a'^4 g'] | \break                       % 135
  f'16[ e' d' c'!] b!16[ a' g' f'] e'16\<[ c' d' e'] f'16[ g' a' bes'!\!] |                                  % 136
  bes'16[ a' g' f'] cis'!16[ d' bes g] d'16[ c'! a f] c'16[ bes g e] |                                       % 137
  f16\p[ a c' f'] a'16[ f' e' d'] c'16[ e' g' b'!] c''16[ bes'! g' e'] | \break                              % 138
  \clef treble f'16[ a'^1 c'' f''] a''16[ f'' e''\cresc d''] c''16[ d'' e'' f''] g''16[ bes''^4 g''^3 e''^1] | % 139
  f''16\! -\tweak bound-details.left.text \markup \small "Pos. " \startTextSpan[ e'' f'' a''] g''16[ f'' e'' d''] c''16[ b'! d'' c''] bes'!16\stopTextSpan[ a'^0 bes'^1 g'] | % 140
  \clef alto f'16[ e' f' a'] g'16[ f' e' d'] c'16[ b! d' c'] bes!16[ a bes g^0] | \break                     % 141
  f16[ a c' f'] e'16\accent[ c' bes g] f16^4\accent[ a c' f'] c'16\accent[ e' g' c''] |                      % 142
  \clef treble f'16^1[ a' c'' f''] e''16\accent[ c'' bes' g'] f'16\accent[ a' c'' f''] c''16^1\accent[ e'' g'' c'''] | % 143
  \clef alto f16^2\fz[ f g a] bes16[ c' d' e'] f'16[ f' g' a'^1\cresc] bes'16[ c'' d'' e''] | \break         % 144
  \clef treble f''16[ f'' g''^1 a''] bes''16^1[ c''' d''' e'''^4] f'''16[ f''' e'''^4 d'''] c'''16[ bes'' a''^3 g''] | % 145
  f''16[ f'' e''^3 d''] c''16[ bes' a' g'] \clef alto f'16[ f' e' d'] c'16[ bes a g] |                       % 146
  f8 r8 r4 \closingGrace a''8\ff r8 r4 |                                                                     % 147
  f2\fermata r2\fermata | \bar "|."                                                                          % 148
}

\paper {
  #(set-paper-size "a4")
  top-margin = 10\mm
  bottom-margin = 10\mm
  two-sided = ##t
  binding-offset = 0\mm
  inner-margin = 17\mm
  outer-margin = 11\mm
  indent = 0\mm
  short-indent = 0\mm
  ragged-last = ##f
  ragged-bottom = ##f
  ragged-last-bottom = ##f
  system-system-spacing.basic-distance = #9
  system-system-spacing.minimum-distance = #7
  system-system-spacing.padding = #1.15
  bookTitleMarkup = \markup \column {
    \fill-line { \fontsize #5 \bold \fromproperty #'header:title }
    \vspace #0.6
    \fill-line {
      \italic \fromproperty #'header:arranger
      \fromproperty #'header:composer
    }
  }
  markup-system-spacing.padding = #2
  oddHeaderMarkup = ##f
  evenHeaderMarkup = ##f
  oddFooterMarkup = \markup \fill-line { \small \fromproperty #'page:page-number-string }
  evenFooterMarkup = \oddFooterMarkup
}

\score {
  \new Staff \with { midiInstrument = "viola" } \violaMusic
  \layout {
    \context {
      \Score
      \override BarNumber.font-size = #-2
      \override BarNumber.self-alignment-X = #LEFT
      \override BarNumber.padding = #0.5
      \override VoltaBracket.padding = #1.4
      \override VoltaBracket.shorten-pair = #'(-0.6 . 0)
      \override MetronomeMark.padding = #0.9
    }
    \context { \Staff \omit TimeSignature }
    \context {
      \Voice
      \override Fingering.font-size = #-2
      \override Fingering.font-encoding = #'latin1
      \override Fingering.font-series = #'bold
      \override Fingering.staff-padding = #1.15
      \override Fingering.padding = #0.65
      \override TextScript.font-size = #-0.5
      \override DynamicTextSpanner.font-size = #-0.5
      \override TextSpanner.style = #'line
      \override TextSpanner.bound-details.left-broken.text = ##f
      \override TextScript.padding = #0.65
    }
  }
}

\score {
  \unfoldRepeats \new Staff \with { midiInstrument = "viola" } \violaMusic
  \midi { }
}
