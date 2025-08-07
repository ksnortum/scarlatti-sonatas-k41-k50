%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in C major"
  opus = "K.49"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/4/4d/IMSLP626457-PMLP332836-Sonata_K._49_(as_L._301).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 2) (0 . 1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 1) (0 . 2))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeC = \shape #'((0 . 0) (0 . 2) (6.5 . -2) (6.5 . 4)) \etc
slurShapeD = \shape #'((0 . 0) (0 . 2) (5.5 . -1) (5.5 . 2)) \etc
slurShapeE = \shape #'((0 . 0) (0 . 2) (7 . -2) (7 . 2)) \etc
slurShapeF = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc
slurShapeG = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc
slurShapeH = \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.5 . 0)) Slur
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((-0.2 . 0) (-0.2 . -1) (0 . -1) (0 . 0.1))
                      ) \etc
slurShapeJ = \shape #'((0 . 0) (0 . 1) (9 . -1) (9 . 4.5)) \etc
slurShapeK = \shape #'((0 . 0) (0 . 1) (5 . -1) (5 . 4)) \etc
slurShapeL = \shape #'((0 . 0) (0 . 2) (11 . -2) (11 . 6)) \etc
slurShapeM = \shape #'((0 . 0.25) (0 . 0.25) (0 . 0) (0 . 0)) \etc

tieShapeA = \shape #'(
                       ((0 . 0) (0 . -0.2) (0 . -0.2) (0 . 0))
                       ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                     ) \etc

%
% Music
%

global = {
  \time 2/2
  \key c \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    r4 g''8( e c4) g8( e |
    c4) e8( g  c g e' c |
    b8 a gs' a  c,4-.) b-.\prall |
    b4( c~ c8) f( e c |
    b8 a gs' a  c,4-.) b-.\prall |
    b4( c2) e4-. |
    \acciaccatura { g8 } \tuplet 3/2 4 { f8[( e d]  c b a } g4-.) g'-. |
    d4( ds e) c-. |
    
    \barNumberCheck 9
    a4( d g,-.) b-. |
    b4( c2) e4-. |
    \tupletOff \acciaccatura { g8 } \tuplet 3/2 4 { f8[( e d]  c b a } g4-.) f-. |
    d4( ds e) e'-. |
    \acciaccatura { a8 } \tuplet 3/2 { g8[( f e] } d c  cs4 d) |
    \tuplet 3/2 { g8[( fs e]  d c b) } b4( c) |
    g'8( fs16 e  d[ c b a]  as4 b) |
    ds4( e~  e16 d c b  a8[ g]) |
    
    \barNumberCheck 17
    \appoggiatura { g8 } fs4.(\prall e8 d4) g-. |
    fs8( g a b  c4-.) a-. |
    \tuplet 3/2 { d8([ c b]  c b a } g4-.) g-. |
    fs8( g a b  c4-.) a-. |
    \tuplet 3/2 { d8[( c b]  c b a  b[ a g]  a g fs } |
    \tuplet 3/2 { g8[ fs e]) } ds'( e  g,4-.) fs-.\prall |
    fs4( g d) g4-. |
    fs8( g a bf  c4-.) a-. |
    
    \barNumberCheck 25
    \tuplet 3/2 { d8[( c bf]  c bf a } g4-.) g-. |
    fs8( g a bf  c4-.) a-. |
    \tuplet 3/2 { d8[( c bf]  c bf a  bf[ a g]  a g f } |
    \tuplet 3/2 { ef8[ d c]  c' bf a } g4-.) fs-.\prall |
    g4.-. b!16( a  g4)~ g16 c( b a |
    g4)~ g16 d'( b a  g4)~ g16 e'-\slurShapeB ( b a |
    g4)~ g16 \offsetPositions #'(0 . 2) fs'( b, a  g4)~ g16 \offsetPositions #'(0 . 2) g'( b, a |
    g4-.) g'-. \tuplet 3/2 { fs8[( e d]  c b a } |
    
    \barNumberCheck 33
    \tuplet 3/2 { b8[ c d]  c b a  d[ c b]  a g fs) } |
    g4.(\prall b8) g4.(\prall c8) |
    g4.(\prall d'8) g,4.(\prall e'8) |
    \offsetPositions #'(2 . 0) g,4.(\prall fs'8) g,4.(\prall g'8 |
    g,4-.)\prall b'-. \tuplet 3/2 { a8[( g fs]  e d c } |
    \tuplet 3/2 { b8[ c d]  c b a  d[ c b]  a g fs } |
    g16) r r8 r4 b16 d g8-. r4\fermata |
    r4 \acciaccatura { fs8 } e4 \tuplet 3/2 { d8[( c b]  a g fs } |
    
    \barNumberCheck 41
    g16) r r8 r4 bf16 d g8-. r4\fermata |
    r4 \acciaccatura { f8 } ef4-. \tuplet 3/2 { d8[( c bf]  a g fs } |
    g16) r r8 r4 b16 d32 g b8-. r4\fermata |
    r4 <e, c'>-.
    << 
      { \voiceOne \tuplet 3/2 { b'8[( a g]  a g fs } | } 
      \new Voice { \voiceFour d4 c | } 
    >>
    \tuplet 3/2 { 
      \oneVoice g'8[ d b])  e( c a  d[ b g]  c a fs |
      b8[ g d]  c' g e  b'[ g d]  a' g fs |
      g8[ d b])  e( c a  d[ b g]  c a fs |
      \clef bass b8[ g d]  c' g e  b'[ g d]  a' g fs |
    }
      
    \barNumberCheck 49
    \alternative {
      {
        \tuplet 3/2 {
          g8[)-\slurShapeF ( d g]  b g b  \clef treble d[ b d]  g d g |
          b8[ g b]  d b d
        }
        g8 f! e d) |
      }
      {
        \set Score.voltaSpannerDuration = #(ly:make-moment 4/4)
        \repeat volta 2 {
          r4 \clef treble d8( b g4) d8( b |
          g4) b8( d  g d b' g |
          fs8 e ds' e  g,4-.) fs-.\prall |
          fs4( g~  g8) c( b g |
          fs8 e ds' e  g,4-.) fs-.\prall |
          g4-. d'8( b) \tag layout { f!2(~\prallprall }
            \tag midi { f2(~\prall } |
          
          \barNumberCheck 57
          f8 e d' b) \tag layout { f2(~\prallprall } \tag midi { f2(~\prall } |
          f8 e f' e)  e( d c b) |
          b8( c4) c'8-.  a( fs ds c |
          as8 b4) b'8-.  g( e c b |
          gs8 a4) a'8-.  fs( ds c a |
          fs8 g4.)~  g8 b( e b) |
          c4.(\prall b8  a g fs e) |
          \appoggiatura { e16 } ds4.(\prall cs8 b4) e-. |
          
          \barNumberCheck 65
          ds8( e fs g  a4-.) fs-. |
          \tuplet 3/2 { b8[( a g]  a g fs } g4-.) e-. |
          ds8( e fs g  a4-.) fs-. |
          \tuplet 3/2 { b8[( a g]  a g fs } g4-.) a-. |
          gs8( a b c  d4-.) b-. |
          \tuplet 3/2 { e8[( d c]  d c b } c4-.) a-. |
          gs8( a b c  d4-.) b-. |
          \tuplet 3/2 { e8[( d c]  d c b } gs'4-.) a->(~ |
          
          \barNumberCheck 73
          a16 g f e  d[ c b a]  a'4-.) a,-. |
          g4.\prall g8( fs'4 g)~ |
          g16( f! e d  c[ b a g]  g'4-.) g,-. |
          f4.\prall f8( e'4 f)~ |
          f16( e d c  b[ a g f]  f'4-.) f,-. |
          e4.\prall e8( ds'4 e)~ |
          e8 d16( c  b[ a g f]  e f g a  b[ c d32 e f g] |
          \tuplet 3/2 { 
            a8)-\slurShapeG ( g f   g[ f e]  f e d  e[ d c] |
            
            \barNumberCheck 81
            a'8 g f   g[ f e]  f e d  e[ d c]) |
          }
          b4.(\prall g8) c4.(\prall g8) |
          d'4.(\prall g,8) e'4.(\prall g,8) |
          g'4.(\prall g,8) c4.(\prall g8) |
          d'4.(\prall g,8) e'4.(\prall g8) |
          \grace { \slurShapeH g,16( } g1)-\slurShapeI (-\tieShapeA ~\trill\fermata |
          \magnifyMusic #2/3 { \tuplet 31/32 {
            \stemUp g32 fs g a  b c d c  b a g fs  e d c \staffDown b  a g fs e  d c b a  g fs e d  c b a |
          } }
          << 
            { g4->)-\tweak X-offset 1 ^\ms_\fermata r } 
            \new Voice { \staffUp \oneVoice r2 } 
          >>
          \staffUp \stemNeutral r4 c'''4-.
          
          \barNumberCheck 89
          b8( c d e  f4-.) d-. |
          \tuplet 3/2 { g8[( f e]  f e d } e4-.) c-. |
          b8( c d e  f4-.) d-. |
          \tuplet 3/2 { g8[( f e]  f e d  e[ d c]  d c b }
          \tuplet 3/2 { c8[ b a]) } gs'( a  c,4-.) b-.\prall |
          b4( c g-.) c-. |
          b8( c d ef  f4-.) d-. |
          \tuplet 3/2 { g8[( f ef]  f ef d } c4-.) c-. |
          
          \barNumberCheck 97
          b8( c d ef  f4-.) d-. |
          \tuplet 3/2 { g8[( f ef]  f ef d  ef[ d c]  d c bf } |
          \tuplet 3/2 { af8[ g f]  f' ef d } c4-.) b!-.\prall |
          c4.( e!16 d  c4)~ c16 f( e d |
          c4)~ c16 g'( e d  c4)~ c16 a'( e d |
          c4)~ c16 b'( e, d  c4)~ c 16 c'( e, d |
          c4-.) c'-. \tuplet 3/2 { b8[( a g]  f e d } |
          \tuplet 3/2 { e[ f g]  f e d  g[ f e]  d c b) } |
          
          \barNumberCheck 105
          c4.(\prall e8) c4.(\prall f8) |
          c4.(\prall g'8) c,4.(\prall a'8) |
          c,4.(\prall b'8) c,4.(\prall c'8 |
          c,4-.\prall) c'-. \tuplet 3/2 { b8[( a g]  f e d } |
          \tuplet 3/2 { e8[ f g]  f e d  g[ f e]  d c b } |
          c16) r r8 r4  e,16 g c e r4\fermata |
          r4 \grace { f16[( g] } a4-.) \tuplet 3/2 { g8[( f e]  d c b } |
          c16) r r8 r4  ef16 g c8-. r4\fermata |
          
          \barNumberCheck 113
          r4 \acciaccatura { bf8 } af4-. \tuplet 3/2 { g8[( f ef]  d c b } |
          c16) r r8 r4  e,16 g c32 e g16-. r4\fermata |
          r4 \grace { f16[( g] } a4-.) \tuplet 3/2 { g8[( f e] f e d } |
          \tuplet 3/2 { 
            e8[ f g]  a f d  g[ e c]  f d b |
            e8[ c g]  f' c a  e'[ c g]  d' c b |
            c8[ g e])  a^( f d  g[ e c]  f d b |
            e8[ c g]  f' c a  e'[ c g]  d' c b |
          }
          \alternative {
            { \tuplet 3/2 { c8)-\slurShapeM ( g c  e[ c e]  g e g  c[ b a]) } | }
            { c,4->\repeatTie r r2 \bar "|." }
          }
        }
      }
    }
  }
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s1 * 8 |
    
    \barNumberCheck 9
    s1 |
    \voiceThree r2 c'(~ |
    c2 b) |
    s1 |
    r2 g'(~ |
    g2 fs |
    \hideNoteHead g2) s |
    s1 |
    
    \barNumberCheck 17
    s1 * 8 |
    
    \barNumberCheck 25
    s1 * 5 |
    d2 e |
    d2 e |
    s1 |
    
    \barNumberCheck 33
    s1 * 2 |
    d2 e |
    d2 e |
    s1 * 4 |
    
    \barNumberCheck 41
    s1 * 8 |
    
    \barNumberCheck 49
    \alternative {
      { s1 * 2 | }
      { 
        \repeat volta 2 {
          s1 * 6 |
          
          \barNumberCheck 57
          s1 * 40 |
          
          \barNumberCheck 97
          s1 * 2 |
          c4( f ef-.) d-. |
          s1 * 4 |
          s2 e4( d) |
          
          \barNumberCheck 105
          s1 * 4 |
          s2 e4( d) |
          s1 |
          s2 e4( d) |
          s1 |
          
          \barNumberCheck 113
          s2 ef4( d) |
          s1 |
          s2 e4( d) |
          s1 |
          s2 e4( d) |
          s1 * 2 |
          \alternative {
            { s1 }
            { s1 }
          }
        }
      }
    }
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    c1 |
    c2. \offsetPositions #'(0 . -2) c4_( |
    f,4 f' g-.) g,-. |
    c2-\slurShapeA ( e4 c |
    f,4 f' g-.) g,-. |
    \offsetPositions #'(2 . 0) c2( e4-.) c-. |
    d2. g,4-. |
    c2. e'4-. |
    
    \barNumberCheck 9
    \tupletOff \tuplet 3/2 4 { f8[( e d]  c b a } g4-.) f-. |
    \voiceTwo \offsetPositions #'(0 . -2) e1( |
    d2 g |
    \oneVoice c,2 c') |
    \voiceTwo b1( |
    a1 |
    \oneVoice <g g'>2) g,( |
    c2) c_( |
    
    \barNumberCheck 17
    d2.) \clef treble b'''4-. |
    a8( g fs e  d4-.) \clef bass <d,,, d'> |
    <g g'>2. \clef treble b'''4-. |
    a8( g fs e  d4-.) \clef bass <d,,, d'> |
    <g g'>2.( b4 |
    c4) c'( d-.) d,-. |
    g,2. \clef treble  bf'''4-. |
    a8( g fs e  d4-.) \clef bass <d,,, d'>-. |
    
    \barNumberCheck 25
    <g g'>2. \clef treble  bf'''4-. |
    a8( g fs e  d4-.) \clef bass <d,,, d'>-. |
    <g g'>2. bf'4( |
    c,4 c' d-.) d,-. |
    g,4 g''(  e c) |
    \voiceTwo b4( g c g |
    b4 g c g |
    \oneVoice <b d>2.) <a c>4( |
    
    \barNumberCheck 33
    <g d'>4) c,( d-.) d,-. |
    g4 g''(  e c) |
    \voiceTwo b4( g c g |
    b4 g c g |
    \oneVoice <b d>2.) <a c>4( |
    <g d'>4) c,( d-.) d,-. |
    r16 g-\slurShapeC ( b d  g[ b d g]) r4 r\fermata |
    r4 c,( d d,) |
    
    \barNumberCheck 41
    r16 g,-\slurShapeD ( bf d  g[ bf d g]) r4 r\fermata |
    r4 c,( d d,) |
    r16 g,-\slurShapeE ( b! d  g[ b d g]) r4 r\fermata |
    r4 <c, e> d( d, |
    g4) <c e>( <b d> <a c> |
    <g b>4) c,( d-.) d,-. |
    g'4 c,( b a |
    g4) c( d-.) d,-. |
    
    \barNumberCheck 49
    \alternative {
      {
        g4-> r r2 |
        R1 |
      }
      {
        \repeat volta 2 {
          g4-> r r2 |
          g2. b'4( |
          c,4 c' d-.) d,-. |
          g,2 b' |
          c,4( c' d-.) d,-. |
          g,2. <a' d>4_( |
          
          \barNumberCheck 57
          <gs d'>2.) <a d>4_( |
          <gs d'>2.) <gs d' e>4-. |
          a4( a') a a |
          a4( g) g g |
          g4( fs) fs fs |
          e4 e e e( |
          a,4) a, a( a' |
          b4) b, r \clef treble g'''-. |
          
          \barNumberCheck 65
          fs8( e ds cs  b4-.) \clef bass <b,,, b'>4-. |
          <e e'>2 e''4-. \clef treble g'-. |
          fs8( e ds cs  b4-.) \clef bass <b,,, b'>4-. |
          <e e'>2 e''4-. \clef treble c''-. |
          b8( a gs fs  e4-.) \clef bass <e,,, e'>4-. |
          <a a'>2 \clef treble e'''4-. c'-. |
          b8( a gs fs  e4-.) \clef bass <e,,, e'>4-. |
          <a a'>2. a'4( |
          
          \barNumberCheck 73
          f'4) f f f |
          <g, f'>4 q <g f'!> q |
          <g e'>4 q q q |
          <f e'>4 q q q |
          <f d'>4 q q q |
          <e d'>4 q q q |
          <e c'>4 q q q |
          <f f'>4 <f e'> <f d'> <f c'> |
          
          \barNumberCheck 81
          <f f'>4 <f e'> <f d'> <f c'> |
          <g d'>4 q <g c e> q |
          <g b d>4 q <g c e> q |
          <g b d>4 q <g c e> q |
          <g b d>4 q <g c e> q |
          g,1_\fermata |
          s1 |
          s2 r4 \clef treble e'''8( f |
          
          \barNumberCheck 89
          g8 a g a  g4-.) \clef bass <g,,, g'>-. |
          <c, c'>2 \clef treble g''''4-. e8( f |
          g8 a g a  g4-.) \clef bass <g,,, g'>-. |
          <c, c'>2. e'4( |
          f4) f( g-.) g,-. |
          c2 r4 \clef treble ef''8( f |
          g8 af g af  g4-.) \clef bass <g,,, g'>-. |
          <c, c'>2 \clef treble ef'''4-. ef8( f |
          
          \barNumberCheck 97
          g8 af g af  g4-.) \clef bass <g,,, g'>-. |
          <c, c'>2. <ef' c'>4-. |
          \voiceTwo f2 g |
          \oneVoice \offsetPositions #'(2 . 0) c,4( c') \clef treble <f a>_( c |
          <e g>4 c <f a> c |
          <e g>4 c <f a> c |
          <e g>2. <d f>4 |
          <c e>4) \clef bass <f, f'>-. \voiceTwo g2 |
          
          \barNumberCheck 105
          \oneVoice \offsetPositions #'(2 . 0) c,4( c') \clef treble <f a>_( c |
          <e g>4 c <f a> c |
          <e g>4 c <f a> c |
          <e g>2. <d f>4 |
          <c e>4) \clef bass <f, f'>-. \voiceTwo g2 |
          \oneVoice r16 c,,-\slurShapeJ ( e g  c[ e g c]) r4 r\fermata |
          r4 <f, f'>-. \voiceTwo g2 |
          \oneVoice r16 c,-\slurShapeK ( ef g \clef treble c[ ef g c]) r4 r\fermata |
          
          \barNumberCheck 113
          \clef bass r4 <f,, f'>-. \voiceTwo g2 |
          \oneVoice r16 c,,-\slurShapeL ( e! g  c[ e g c]) r4 r\fermata |
          \clef bass r4 <f, f'>-. \voiceTwo g2 |
          \oneVoice c,4-. <f' a>( <e g> <d f> |
          <c e>4) <f, f'>-. \voiceTwo g2 |
          \oneVoice c,4-. <f a>( <e g> <d f> |
          <c g'>4) <f, f'>-. <g e'>( <g d'>) |
          \alternative {
            { 
              << 
                { \voiceThree \parenthesize c4 } 
                \new Voice { \voiceThree c,4_> } 
              >>
              \oneVoice r4 r2 |
            }
            { 
              << 
                { \voiceThree \parenthesize c'4 } 
                \new Voice { \voiceThree c,4_> } 
              >>
              \oneVoice r4 r2 |
            }
          }
        }
      }
    }
  }
}

leftHand = {
  \global
  \clef bass
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s1\f |
    s1 * 2 |
    s2\> s\p |
    s1 * 2 |
    s2.\mf s4\p |
    s2. s4-\tweak Y-offset 1 \mf |
    
    \barNumberCheck 9
    s1 * 3 |
    s2.\> s4\p |
    s1\cresc |
    s1 * 3 |
    
    \barNumberCheck 17
    s2.\f s4-\tweak Y-offset 1 \mf |
    s1 |
    s2. s4\p |
    s1 |
    s1\cresc |
    s1\f |
    s2.\> s4\mf |
    s1 |
    
    \barNumberCheck 25
    s2. s4\p |
    s1 |
    s1\cresc |
    s1\f |
    s8 s2..\p  |
    s1\cresc |
    s1 |
    s1\f |
    
    \barNumberCheck 33
    s1 |
    s8 s2..\p |
    s1\cresc |
    s1 |
    s1\f |
    s1 * 2 |
    s4 s2.-\tweak Y-offset -2 \mf |
    
    \barNumberCheck 41
    s2-\tweak Y-offset -1 \cresc s8 s4.-\tweak Y-offset 0 \sf |
    s4 s2.-\tweak Y-offset -2 \mf |
    s2\cresc s8 s4.-\tweak Y-offset 1 \f |
    s4 s2.\f |
    s4 s2.\mf |
    s4 s2.\dim |
    s4 s\p s2\cresc |
    s1 |
    
    \barNumberCheck 49
    \alternative {
      {
        s1\mf |
        s1\cresc |
      }
      {
        \repeat volta 2 {
          s1\f |
          s1 * 2 |
          s2 s8 s4.\p |
          s1 |
          s4 s2\< s4\mf |
          
          \barNumberCheck 57
          s1 |
          s8 s\< s4\! s4.\> s8\! |
          s8\> s4\! s8\mf s2 |
          s8\> s2..\! |
          s8\> s2..\! |
          s8\> s2..\! |
          s1 |
          s2. s4\p |
          
          \barNumberCheck 65
          s2 s\mf |
          s2. s4\p |
          s1 * 2 |
          s2\< s\mf |
          s2. s4\p |
          s1 |
          s4..\< s16\! s4 s\mf |
          
          \barNumberCheck 73
          s1\p |
          s4. s8\< s4.\> s8\! |
          s1\p |
          s4. s8\< s4.\> s8\! |
          s1\p |
          s4. s8\< s4.\> s8\! |
          s4\p s2.\cresc |
          s4\mf s2.\cresc |
          
          \barNumberCheck 81
          s4\f s2.\dim |
          s2\p s\cresc |
          s1 |
          s2\f s4.\mf s8^\crescWO |
          s1 |
          s1\f\> |
          s4\p\< s\cresc s2 |
          s2.\f s4\mf |
          
          \barNumberCheck 89
          s1 |
          s2. s4\p |
          s1 |
          s1\cresc |
          s1\f |
          s2. s4\mf |
          s1 |
          s2. s4\p |
          
          \barNumberCheck 97
          s1 |
          s1\cresc |
          s1\f |
          s4 s2.\p |
          s1\cresc |
          s1 |
          s1\f |
          s1 |
          
          \barNumberCheck 105
          s4 s2.\p |
          s1\cresc |
          s1 |
          s1\f |
          s1 * 2 |
          s4 s2.-\tweak Y-offset 1 \mf |
          s2\cresc s8 s4.\sf |
          
          \barNumberCheck 113
          s4 s2.-\tweak Y-offset 1 \mf |
          s2\cresc s-\tweak Y-offset -2 \f |
          s4 s2.\f |
          s2 s\dim |
          s4 s2.\p |
          s1\cresc |
          s1 |
          \alternative {
            { s4\mf s2.\cresc }
            { s1\f }
          }
        }
      }
    }
  }
}

pedal = {
  \repeat volta 2 {
    s1 * 24 |
    
    \barNumberCheck 25
    s1 * 4 |
    s2\sustainOn s\sustainOff |
    s1 * 3 |
    
    \barNumberCheck 33
    s1 |
    s2\sustainOn s\sustainOff |
    s1 * 4 |
    s2\sustainOn s8 s4.\sustainOff |
    s1 |
    
    \barNumberCheck 41
    s2\sustainOn s8 s4.\sustainOff |
    s1 |
    s2\sustainOn s8 s4.\sustainOff |
    s1 * 5 |
    
    \barNumberCheck 49
    \alternative {
      { s1 * 2 | }
      { 
        \repeat volta 2 {
          s1 * 6 |
          
          \barNumberCheck 57
          s1 * 8 |
          
          \barNumberCheck 65
          s1 |
          s2\sustainOn s\sustainOff |
          s1 |
          s2\sustainOn s\sustainOff |
          s1 |
          s2\sustainOn s\sustainOff |
          s1 * 2 |
          
          \barNumberCheck 73
          s1 * 16 |
          
          \barNumberCheck 89
          s1 |
          s2\sustainOn s\sustainOff |
          s1 * 5 |
          s2\sustainOn s\sustainOff |
          
          \barNumberCheck 97
          s1 * 8 |
          
          \barNumberCheck 105
          s1 * 5 |
          s2.\sustainOn s4\sustainOff |
          s1 |
          s2\sustainOn s8 s4.\sustainOff |
          
          \barNumberCheck 113
          s1 |
          s2\sustainOn s8. s16\sustainOff s4 |
          s1 * 5 |
          \alternative {
            { s1 } 
            { s1 }
          }
        }
      }
    }
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Presto" 2 = 104
    s1 * 32 |
    
    \barNumberCheck 33
    s1 * 6 |
    \set Score.tempoHideNote = ##t
    s2. \tempo 4 = 80 s4 |
    \tempo 2 = 104
    s1 |
    
    \barNumberCheck 41
    s2. \tempo 4 = 80 s4 |
    \tempo 2 = 104
    s1 |
    s2. \tempo 4 = 80 s4 |
    \tempo 2 = 104
    s1 * 5 |
    
    \barNumberCheck 49
    \alternative {
      { s1 * 2 }
      {
        \repeat volta 2 { 
          s1 * 6 |
          
          \barNumberCheck 57
          s1 * 24 |
          
          \barNumberCheck 81
          s1 * 5 |
          \tempo 2 = 60 |
          s1 * 2 |
          s2. \tempo 2 = 104 s4 |
          
          \barNumberCheck 89
          s1 * 16 |
          
          \barNumberCheck 105
          s1 * 5 |
          s2. \tempo 4 = 80 s4 |
          \tempo 2 = 104
          s1 |
          s2. \tempo 4 = 80 s4 |
          
          \barNumberCheck 113
          \tempo 2 = 104
          s1 |
          s2. \tempo 4 = 80 s4 |
          \tempo 2 = 104
          s1 * 4 |
          \tag layout {
            s1 |
            \alternative {
              { s1 | }
              { s1 | }
            }
          }
          \tag midi {
            \alternative {
              { s1 * 2 }
              {
                s4 \tempo 2 = 96 s \tempo 2 = 88 s \tempo 2 = 80 s |
                \tempo 4 = 60 s4 \tempo 2 = 104 s2. |
              }
            }
          }
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1 * 4 \break
  s1 * 5 \break
  s1 * 5 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \pageBreak
  
  % page 2
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \pageBreak
  
  % page 3
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \pageBreak
  
  % page 4
  s1 * 4 \break
  s1 * 3 \break
  s1 * 5 \break
  s1 * 3 \break
  s1 * 4 \break
  s1 * 4 \pageBreak
  
  % page 5
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 10)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}

% \with {
%     \override StaffGrouper.staff-staff-spacing = 
%       #'((basic-distance . 9)
%          (padding . 1))
%   } 