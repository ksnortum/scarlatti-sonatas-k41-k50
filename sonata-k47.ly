%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in B♭ major"
  opus = "K.47"
  source = "https://s9.imslp.org/files/imglnks/usimg/1/1d/IMSLP626454-PMLP332578-Sonata_K._47_(as_L._46).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . -1) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'((0 . 0) (0 . -2) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'((0 . 0) (0 . 1) (0 . -1) (0 . 0)) \etc
slurShapeE = \shape #'(
                        ((0 . -2) (0 . -1) (0 . 2) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -2) (0 . 1) (0 . 1) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0 . -0.5) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'((0.5 . 0) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeM = \shape #'((0 . -1) (0 . 0.5) (0 . 0) (0 . 0)) \etc
slurShapeN = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . -1))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeO = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeP = \shape #'(
                        ((0 . -1.5) (0 . 1) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeQ = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeR = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 2) (0.5 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeS = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 2) (0.5 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeT = \shape #'((0 . 0.25) (0 . 0.5) (0 . 0) (0 . 0)) \etc

rotateHairpinA = \once \override Hairpin.rotation = #'(10 1 0)

%
% Music
%

global = {
  \time 4/4
  \key bf \major
}

rightHandUpper = \relative {
  \repeat volta 2 {
    r8 bf''-. f4(~ f8 ef) d-. c-. |
    bf8(\prall a) bf4->~ bf8\noBeam c16-. d32( ef  d8 c) |
    d8-. bf'-. bf,4->~ bf8\noBeam c16-. d32( ef  d8 c) |
    d8-. bf'-. bf,4->~ bf8\noBeam c16-. d32( ef  d8 c) |
    d2(~ d8 c) bf-. a-. |
    d2(~ d8 c) bf-. a-. |
    \tuplet 3/2 { bf8[ f( g } a32 bf c d ef f g a]  <d, bf'>8 <c a'>) <bf g'>-.
      <d f>-. |
    <c ef>8( <bf g'>) <a f'>-. <c ef>-.  <bf d>-. <d f>-. <c ef>-. <bf d>-. |
    
    \barNumberCheck 9
    \voiceOne c4.( bf8)  c4.( bf8) |
    c4.( bf8)  c4.( bf8) |
    ef4.( f8)  ef4.( f8) |
    \oneVoice <c ef>8( <bf! g'>) <af f'>-. <g ef'>-.  <af f'>( <c af'>)
      <bf g'>-. <af f'>-. |
    <g ef'>8( <bf df>) <af c>-. <g bf>-.  <af c>( <c af'>) <bf g'>-.
      <af f'>-. |
    <g ef'>8( <bf df>) <af c>-. <g bf>-.  <af c>( <f af>) <ef g>-. <df f>-. |
    \voiceOne e4.-\slurShapeS ( f8
    << 
      { g8 af bf af | } 
      \new Voice { 
        \voiceOne \startParenthesis \parenthesize e4*1/2 f g \endParenthesis
          \parenthesize f |
      } 
    >>
    <e g>4.) f8(  <e g> <f af> <g bf> <f af> |
    
    \barNumberCheck 17
    <e g>4.) <ef gf>8-\slurShapeR (  <df f> <ef gf> <df f> <c ef> |
    <df f>8 <ef gf> <df f> <c ef>  <df f> <c ef> <df f> <ef gf> |
    <df f>4) \voiceOne <e g>8( <f af>  <g bf> <f af> <e g> <d f> |
    e8 f <e g> <f af>  <g bf> <f af> <e g> <d f> |
    e8 f g4)~ \oneVoice \parenthesize g16 c,-\slurShapeK ( d e f g a! bf |
    c8 bf) bf8.(\trill a32 g  a8 a')  g16\( f e d |
    c8. \tuplet 3/2 { d32 e f } \grace { e32( } e8.)\trill d32 e  f8\) a-.
      e[( f]) |
    cs8[( d]) b( c)  a[( bf]) gs( a) |
    
    \barNumberCheck 25
    fs8[( g]) e( f)  e8(\prall d16 c c'4~ |
    c8 <g bf>) <f a>-. <e g>-. 
    << 
      { \voiceFour a8^. } 
      \new Voice { \voiceFour \omit Stem \parenthesize f4*1/2 } 
    >>
    \oneVoice a'8-. e[( f]~ |
    f16 cs d8~  d16 b c8~  c16 a bf8~  bf16 gs a8~ |
    a16 fs g8~  g16 e f8)  e8(\prall d16 c) \voiceOne c'8( bf) |
    \oneVoice <f a>4-- <e g> a-. a'-\slurShapeA (~_\sf |
    \tag layout { a8 } \tag midi { a8\mf } <bf, g'> <a f'> <g e'> \voiceOne
      f'4-.) \oneVoice c'-\slurShapeB (~_\sf |
    \tag layout { <a c>8 } \tag midi { <a c>8\mf } <g bf> <f a> <e g>
      <f a>4-.) a-\slurShapeA (~_\p |
    a8 <bf, g'> <a f'> <g e'> \voiceOne f'4-.) \oneVoice c'-\slurShapeT (~_\p |
    
    \barNumberCheck 33
    <a c>8 <g bf> <f a> <e g>) \voiceOne a4.( bf8) |
    \oneVoice a16( g f4 e8)  f16-\slurShapeC ( e d c bf a32 g f16 d' |
    c8-.) f,4( e8)  f16( e d c bf a32 g f16 d' |
    c8-.) \clef bass f,4( e8) f4 r |
  }
  \repeat volta 2 {
    r8 \clef treble f''8-. c4(~ c8 bf) a-. g-. |
    f8(\prall e) f4->~ f8\noBeam  g16-. a32( bf  a8 g) |
    a8-. a'-. f,4->~ f8\noBeam  g16-. a32( bf  a8 g) |
    a8-. c'-. f,,4->~ f8\noBeam  g16-. a32( bf  a8 g) |
    
    \barNumberCheck 41
    a8-. c'-. f,,4->~ f8\noBeam  g16-. a32( bf  a8 g) |
    a4 <ef'! c'>(~  q8 <d bf'> <c a'> <bf g'> |
    <a fs'>4) <g ef'>(~  q8 <bf d> <a c> <g bf> |
    \voiceOne <fs a>4.) g8-\slurShapeQ (  <fs a> <g bf> <a c> <g bf> |
    <fs a>4.) g8(  <fs a> <g bf> <a c> <g bf> |
    <fs a>4.) g8(  <fs a> <g bf> <a c> <g bf> |
    <fs a>4.) \oneVoice c'8-\slurShapeN ( \voiceOne bf g <fs a> c' |
    <g bf>4.) \oneVoice \offsetPositions #'(0 . 2) bf8( \voiceOne a f! 
    << 
      { bf4 | } 
      \new Voice { \voiceThree g8 e | } 
    >>
    
    \barNumberCheck 49
    <f a>4.) \offsetPositions #'(2 . 2) a8(  g e f d |
    g4.) g8(  f d e g) |
    \oneVoice <a, f'>32( d e \sdb2 f  g a bf c  d8-.) c-.  bf32( g a \sdb2 bf
      c d e f  g8-.) f-. |
    ef!32( c d \sdb2 ef  f g a bf  <ef, c'>8-.) <d bf'>-.  <c a'>( <bf g'>
      <a f'>) <c ef>-\slurShapeP ( |
    <bf d>8 <a c> <g bf> <f a>  <ef g> <d f> <c ef> <bf d> |
    <a c>4.) \voiceOne bf8(  <a c> <bf df> <c ef> <bf df> |
    <a c>4.) bf8(  <a c> <bf df> <c ef> <bf df> |
    <a c>4.) bf8-\slurShapeO (  <a c> <bf df> <c ef> <bf df> |
    
    \barNumberCheck 57
    \oneVoice <f a c>4.) <af cf>8^(  <gf bf> <af cf> <gf bf> <f af> |
    <gf bf> <af cf> <gf bf> <f af>  <gf bf> <f af> <gf bf> <af cf> |
    \voiceOne bf4) c!8( df  <c ef> df c bf |
    <a c>8 bf c df  <c ef> df c bf |
    a8 bf c4)~  \oneVoice c16 f,( g a  bf c d ef |
    f8 ef) ef8.-\slurShapeD _(\trill d32 c  d8 d')  c16-\slurShapeF \( bf a g |
    f8. \tuplet 3/2 { g32 a bf }  \grace { a32( } a8.)\trill g32 a  bf8-.\)
      bf'-. fs[( g]) |
    e8[( f]) d( ef)  cs[( d]) b( c) |
    
    \barNumberCheck 65
    a8[( bf]) g( c)  a8(\prall g16 f f'4~ |
    f16 d ef c  d bf c a  bf8-.)[ bf'-.] fs( g~ |
    g16 e f8~  f16 d ef8~  ef16 cs d8~  d16 b c8~ |
    c16 a bf8~  bf16 g c8)  a8(\prall g16 f) \voiceOne f'8( ef) |
    \oneVoice <bf d>4-- <a c>-- bf-. f'(~ |
    f8 <c ef> <bf d> <a c>  <bf d>4-.) bf'4-\slurShapeG (~ |
    bf8 <ef, c'> <d bf'> <c a'>  <d bf'>4-.) f-\slurShapeH (~ |
    f8 <c ef> <bf d> <a c>  <bf d>4-.) bf'4(~ |
    
    \barNumberCheck 73
    bf8 <ef, c'> <d bf'> <c a'>  <d bf'>16)-\slurShapeI ( a' g f  ef d32 c
      bf16 g' |
    f8-.) bf,4( a8)  bf16( a g f  ef d32 c bf16 g' |
    f8-.) bf,4( a8) bf4 r |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s1 * 8 |
    
    \barNumberCheck 9
    \voiceFour a'8( f e4)  a8( f e4) |
    c'8( a f4)  c'8( a f4) |
    ef'8( c b4)  ef8( c b4) |
    s1 * 3 |
    c,2 c |
    c2 c |
    
    \barNumberCheck 17
    s1 * 2 |
    s2 c |
    c2 c |
    c2 s |
    s1 * 3 |
    
    \barNumberCheck 25
    s1 * 3 |
    s2. f4 |
    s1 |
    s2 a8-. s4. |
    s1 |
    s2 a8-. s4. |
    
    \barNumberCheck 33
    s2 f'16( e d c d4) |
    s1 * 3 |
  }
  \repeat volta 2 {
    s1 * 4 |
    
    \barNumberCheck 41
    s1 * 3 |
    d,2 d |
    d2 d |
    d2 d |
    d4. s8 d4 d |
    d4. s8 c4 c |
    
    \barNumberCheck 49
    c4. s8 cs4 a |
    <a cs e>4. s8 a4 <a cs> |
    s1 * 3 |
    s2 f |
    f2 f |
    f2 f |
    
    \barNumberCheck 57
    s1 * 2 |
    gf2 f |
    f2 f |
    f2 s |
    s1 * 3 |
    
    \barNumberCheck 65
    s1 * 3 |
    s2. bf'4 |
    s1 * 4 |
    
    \barNumberCheck 73
    s1 * 3 |
  }
}

rightHand = {
  \global
  \mergeDifferentlyDottedOn
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s1 |
    s2. \voiceThree \clef treble bf'8( a) |
    s2. bf8( a) |
    s2. bf8( a) |
    s1 * 4 |
    
    \barNumberCheck 9
    s1 * 24 |
    
    \barNumberCheck 33
    s1 * 4 |
  }
  \repeat volta 2 {
    s1 |
    s2. f8( e) |
    s2. f8( e) |
    s2. f8( e) |
    
    \barNumberCheck 41
    s2. f8( e) |
    s1 * 7 |
    
    \barNumberCheck 49
    s1 * 8 |
    
    \barNumberCheck 57
    s1 * 5 |
    s4 \clef bass \hideNoteHead a,( bf4. c8 |
    \hideNoteHead d4) s2. |
    s1 |
    
    \barNumberCheck 65
    s1 * 8 |
    
    \barNumberCheck 73
    s1 * 3 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    bf,4. \clef treble <bf'' d>8-.  \stemUp <a c>4-.( <f a>-.) |
    g4.-> <d f>8-. <ef g>4-- \voiceTwo f |
    \oneVoice bf,4.-> <d f>8-. <ef g>4-- \voiceTwo f |
    \oneVoice bf,4.-> <d f>8-. <ef g>4-- \voiceTwo f |
    % third beat, source: slur only goes to the f
    \oneVoice bf16[ \clef bass bf,,( c d  ef32 f g a bf c d ef]  f8 ef) d-.
      c-. |
    \clef treble bf'16[ \clef bass bf,,( c d  ef32 f g a bf c d ef]  f8 ef)
      d-. c-. |
    d4.( c8 bf2) |
    c4( f,-.) bf-. ef,-. |
    
    \barNumberCheck 9
    \stemDown f,16( f' e f g4)  f,16( f' e f g4) |
    a,16( a' g a bf4)  a,16( a' g a bf4) |
    c,16( c' b c d4)  c,16( c' b c d4) |
    \stemNeutral c,2 c |
    c2 c |
    c2 c |
    r8 \clef treble c'''-\slurShapeJ (_\sf bf_\p af  g f e f |
    c8) c'(_\sf \tag layout { bf } \tag midi { bf\p } af  g f e f |
    
    \barNumberCheck 17
    c8) c'( bf a!  bf4.) a8( |
    bf4.) a8(  bf c bf a |
    bf8 af g f  e f g af |
    bf8 af g f  e f g af |
    bf8 af g16 f e d  c16) r r8 r4 |
    c,4 e( f) bf,( |
    <c f a>4) <c g' bf>( 
    << 
      { \voiceOne f4) } 
      \new Voice { \voiceOne \parenthesize a4 } 
    >>
    \oneVoice a4-- |
    bf4-- a-- g-- f-- |
    
    \barNumberCheck 25
    bf,4-- d-- c-- \clef bass a8( bf |
    c4) c,-. f-- \clef treble <a' c>-- |
    bf4_( a g f |
    bf,4 d) c-- \clef bass a8( bf) |
    c4-- c,-- \clef treble f'16( g a bf  c d e f) |
    \clef bass c,,,2 \clef treble f''16( g a bf  c d e f) |
    \clef bass c,,,2 \clef treble f''16( g a bf  c d e f) |
    \clef bass c,,,2 \clef treble f''16( g a bf  c d e f) |
    
    \barNumberCheck 33
    \clef bass c,,,2 f'4( bf) |
    \clef treble <c f a>4 <c g' bf> \clef bass f4( bf, |
    c4 c,) f( bf, |
    c4) c, f r |
  }
  \repeat volta 2 {
    f4.-> \clef treble <f'' a>8  <e g>4-.( <c e>-.) |
    d4.-> <a c>8-.  <bf d>4-- \voiceTwo c4 |
    \oneVoice f4. <a, c>8-.  <bf d>4-- \voiceTwo c4 |
    \oneVoice <f, f'>4.-> <a c>8-.  <bf d>4-- \voiceTwo c4 |
    
    \barNumberCheck 41
    \oneVoice <f, f'>4.-> <a c>8-.  <bf d>4-- \voiceTwo c4 |
    \oneVoice <f, f'>4 r c'2( |
    d2 c) |
    r8 a''-\slurShapeL ( c bf  a g fs g |
    d) a'-\slurShapeM ( c bf  a g fs g |
    d) a'-\slurShapeM ( c bf  a g fs g |
    d) c'( bf a) \clef bass g,,,4( d |
    g8)\noBeam \clef treble bf'''8( a g) \clef bass f,,,4( c |
    
    \barNumberCheck 49
    f8)\noBeam \clef treble a'''8->( g f) \clef bass e,,,4( d |
    e8)\noBeam \clef treble g'''8( f e) \clef bass d,,,4( a' |
    d,4) r <g g'> r |
    <c c'>4 r <f, f'> r |
    <bf bf'>4 r <ef, ef'> r |
    f'8\noBeam \clef treble f''(^\sf \tag layout { ef } \tag midi { ef\p } df
      c bf a bf |
    f8) f'(^\sf \tag layout { ef } \tag midi { ef\p } df  c bf a bf |
    f8) f'(^\sf \tag layout { ef } \tag midi { ef\p } df  c bf a bf |
    
    \barNumberCheck 57
    f8) f'( ef d!  ef4.) d8( |
    ef4.) d8(  ef f ef d |
    ef8 df c bf  a! bf c df |
    ef8 df c bf  a bf c df |
    ef8 df  c16 bf a g  f) r r8 r4 |
    \clef bass f,,4 a' \voiceTwo bf-\slurShapeE ( ef, |
    \oneVoice <f bf d>4) <f c' ef>( <bf d>) \clef treble <bf' d>4-- |
    <a c>4-- <f a>-- bf-- <d, f>-- |
    
    \barNumberCheck 65
    <ef g>4-- e-- f--  <d f>8( <ef g>) |
    f4_( \clef bass f, bf,) \clef treble <bf'' d>( |
    <a c>4 <f a> bf <d, f> |
    <ef g> e f) <d f>8( <ef g>) |
    f4-- f,--  bf16( c d ef  f g a bf) |
    \clef bass f,,2 \clef treble bf'16( c d ef  f g a bf) |
    \clef bass f,,2 \clef treble bf'16( c d ef  f g a bf) |
    \clef bass f,,2 \clef treble bf'16( c d ef  f g a bf) |
    
    \barNumberCheck 73
    \clef bass f,,2 bf'4( ef, |
    f4 f,) \offsetPositions #'(2 . 0) bf( ef |
    f4) f, bf r |
  }
}

leftHand = {
  \global
  \clef bass
  \mergeDifferentlyDottedOn
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2\f s8 s4.\mf |
    s2. s8\> s\! |
    s4 s2\f s8\> s\! |
    s4 s2-\tweak Y-offset -2 \f s8-\tweak Y-offset -1.5 \> s\! |
    s16-\tweak Y-offset -2 \f \rotateHairpinA s4..-\tweak Y-offset -4 \p\<
      s4\f\> s\p |
    s16-\tweak Y-offset -2 \f \rotateHairpinA s4..-\tweak Y-offset -4 \p\<
      s4\f\> s\p |
    s4 s\< s\f\> s\mf |
    s1 |
    
    \barNumberCheck 9
    s4-\tweak Y-offset -1 \< s\! s-\tweak Y-offset -1 \< s\! |
    s1\cresc |
    s1 |
    s1\f |
    s1 * 2 |
    s4.. s16\p s2 |
    s1 |
    
    \barNumberCheck 17
    s4. s8\mf s s4.\p |
    s1 |
    s4..\< s16\! s s4.\> s16\! |
    s16 s4.\< s16\! s s4.\> s16\! |
    s2 s16 s4.\< s16\! |
    s1\mf |
    s2 s8 s4.\f |
    s1\mf |
    
    \barNumberCheck 25
    s2 s-\tweak Y-offset -1.5 \f |
    s4.\> s8\! s s4.\p |
    s1 |
    s2 s-\tweak Y-offset -1.5 \mf |
    s1 * 4 |
    
    \barNumberCheck 33
    s2 s\f |
    s1 |
    s2 s\mf |
    s1 |
  }
  \repeat volta 2 {
    s2\f s\mf |
    s2. s8\> s\! |
    s2.\f s8\> s\! |
    s2.\f s8\> s\! |
    
    \barNumberCheck 41
    s2.\f s8\> s\! |
    s4 s\f\> s8 s4.\p |
    s1 |
    s4 s8.-\tweak Y-offset 2 \< s16\! s s8.-\tweak Y-offset 2 \> s4\! |
    s4 s8.\< s16\! s s8.\> s4\! |
    s4 s8.\< s16\! s s8.\> s4\! |
    s4 s2.\mf |
    s1 |
    
    \barNumberCheck 49
    s1 * 2 |
    s4\< s8\f s\p  s4\< s8\f s\p |
    s4\< s8\f s\p s2\mf |
    s1 |
    s4. s8\p s2 |
    s1 * 2 |
    
    \barNumberCheck 57
    s4. s8\mf s s4.\p |
    s1 |
    s16 s4.\< s16\! s s4.\> s16\! |
    s16 s4.\< s16\! s s4.\> s16\! |
    s2 s4..-\tweak Y-offset -1 \< s16\! |
    s1\mf |
    s2 s8 s4.\f |
    s1\mf |
    
    \barNumberCheck 65
    s2 s\f |
    s2 s8 s4.\p |
    s1 |
    s2 s\mf |
    s2. \tag layout { s4\sf } \tag midi { s16\sf s8.\mf } |
    s2. \tag layout { s4\sf } \tag midi { s16\sf s8.\mf } |
    s2. s4\p |
    s2. s4\p |
    
    \barNumberCheck 73
    s2 s\f |
    s2 s\mf |
    s1 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 132
    s1 * 32 |
    
    \barNumberCheck 33
    s1 * 3 |
    \set Score.tempoHideNote = ##t
    \tempo 4 = 116 s4 \tempo 4 = 104 s \tempo 4 = 80 s2 |
  }
  \repeat volta 2 {
    \tempo 4 = 132
    s1 * 4 |
    
    \barNumberCheck 41
    s1 * 32 |
    
    \barNumberCheck 73
    s1 * 2 |
    \tag layout { s1 }
    \tag midi {
      \alternative {
        { \tempo 4 = 116 s4 \tempo 4 = 104 s \tempo 4 = 80 s2 | }
        { \tempo 4 = 112 s4 \tempo 4 = 92 s \tempo 4 = 40 s2 | }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \pageBreak
  
  % page 2
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \pageBreak
  
  % page 3
  s1 * 4 \break
  s1 * 4 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \pageBreak
  
  % page 4
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
