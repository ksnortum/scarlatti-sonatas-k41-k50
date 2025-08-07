%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"
\include "initial-clef-engraver.ily"

\header { 
  title = "Sonata in F major"
  opus = "K.44"
  source = "https://ks15.imslp.org/files/imglnks/usimg/3/3d/IMSLP626451-PMLP332542-Sonata_K._44_(as_L._432).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 1) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'((0 . -1) (0 . 1) (0 . 0) (0 . -1)) \etc
slurShapeC = \shape #'((0 . -1) (0 . 1.5) (0 . 0) (0 . -1)) \etc
slurShapeD = \shape #'((0 . -1) (0 . 0.5) (0 . 0) (0 . -1)) \etc
slurShapeE = \shape #'(
                        ((0 . -1) (0 . 1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.25 . 0)) \etc
slurShapeG = \shape #'((-1 . 2) (-0.5 . 2) (0.5 . 1) (0 . 0)) \etc
slurShapeH = \shape #'(
                        ((0 . 0.5) (0 . 0.5) (0 . 0.5) (0 . 0.5))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'((0 . -0.5) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeJ = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1.5)) \etc
slurShapeK = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0.5) (0 . 0.5) (0 . 0))
                      ) \etc

beamPositionsA = \once \override Beam.positions = #'(4.5 . 2.5)
beamPositionsB = \once \override Beam.positions = #'(2 . 1)

%
% Music
%

global = {
  \time 3/8
  \key f \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    c''8( a'4~ |
    a16 bf g f e d |
    \appoggiatura { c16 } bf8 g'4~ |
    g16 a f e d c |
    \appoggiatura { bf16 } a8 f'4~ |
    f16 c' bf a g f |
    e16 d c bf a g |
    a16 g f e f8) |
    
    \barNumberCheck 9
    c'16-\slurShapeA (^\aTempo d64 e f g a4~ |
    a16 bf g f e d |
    \appoggiatura { c16 } bf16)\noBeam c64(d e f g4~ |
    g16 a f e d c |
    \appoggiatura { bf16 } a16)\noBeam bf64( c d e f4~ |
    f16 c' bf a g f |
    e16 d c bf a g |
    a16 g f e f8) |
    
    \barNumberCheck 17
    c''8(^\aTempo e, f) |
    g8.( a32 bf a8) |
    c8( e, f) |
    g8.( a32 bf a8) |
    r16 a\( bf b c a |
    g fs fs( g) g8--\) |
    r16 e\( f! gs a f |
    e16 ds ds( e) e8--\) |
    
    \barNumberCheck 25
    r16 e( f fs g d) |
    d16( c d e f! g |
    gs16 a \acciaccatura { g8 } f16 e d c |
    b16 c d e f g |
    gs16 a \acciaccatura { g8 } f16 e d c |
    \tag layout { b8.-\insideSlur\prallprall } \tag midi { b8.\prall } a16
      g8) |
    g'8( b, c) |
    d8.( e32 f e8) |
    
    \barNumberCheck 33
    g8( b, c) |
    d8.( e32 f e8) |
    r16 c( d e f g |
    gs16 a g f e d |
    \tuplet 3/2 16 { c32[ d \sdb2 c  b c d]) } \tag layout { d8.(\prallprall }
      \tag midi { d8.(\prall } c16) |
    c16-. c'( g e c g) |
    r16 c( d e f g |
    gs16 a g f e d |
    
    \barNumberCheck 41
    c16[ d]) \tag layout { d8.(\prallprall } \tag midi { d8.(\prall } c16) |
    c4. |
    r16 g'-\slurShapeB ( \acciaccatura { bf8 } af16 g af g) |
    r16 e-\slurShapeC ( \acciaccatura { g8 } f16 e f e |
    f16 g f ef d c |
    b4.) |
    r16 g'-\slurShapeD ( \acciaccatura { bf!8 } af16 g af g) |
    r16 e!-\slurShapeE ( \acciaccatura { g8 } f16 e f e |
    
    \barNumberCheck 49
    f16 g f ef d c |
    \beamPositionsA b16) d-\slurShapeF ( b g d b |
    g8)( d' f |
    \beamPositionsB ef16 d c b c af |
    g8 d' f |
    \beamPositionsB ef16 d c b c af |
    g8 d' f |
    ef16 d ef f g c, |
    
    \barNumberCheck 57
    d16 f ef d c b) |
    b8( c4) |
    g8(^\aTempo d' f |
    \beamPositionsB ef16 d c b c af |
    g8 d' f |
    \beamPositionsB ef16 d c b c af |
    g8 d' f |
    ef16 d ef f g c, |
    
    \barNumberCheck 65
    d16 f ef d c b) |
    r16^\aTempo g'-\slurShapeG (~ <g e'!>4)~ |
    q16 <a f'>( <g e'>8-.) q->~ |
    q16 <d' f>( <e g>8-.) q->-\slurShapeH (~ |
    q16 <f a> <e g>8-.) q->-\slurShapeI (~ |
    q16 <f a> <e g>8-.) q->~ |
    q16 <a, f'>( <g e'> <f d'> <e c'> <d b'> |
    <e c'>16) <f d'>( <g e'>8-.) q->(~ |
    
    \barNumberCheck 73
    q16 <a f'> <g e'>8-.) q->~ |
    q16 <d' f>( <e g>8-.) q->-\slurShapeI (~ |
    q16 <f a> <e g>8-.) q->-\slurShapeH (~ |
    q16 <f a> <e g>8-.) q->~ |
    q16 <f a>( <e g> <d f> <c e> <b d> |
    <c e>16) c( g' c, c' c,) |
    a16[( d])  d8.(\trill c32 d |
    e16) c( g' c, c' c,) |
    
    \barNumberCheck 81
    a16[( d])  d8.(\trill c32 d |
    c4.->) |
  }
  \repeat volta 2 {
    c8--( c-- c--) |
    bf'16( g e df \appoggiatura { c } bf8~ |
    bf16 df c bf af g |
    bf16 g af f) e'8->(~\noBeam |
    e16 f df bf c g |
    bf g af f) e'8->(~\noBeam |
    
    \barNumberCheck 89
    e16 f df bf c g) |
    \tag layout { af8.(\prallprall } \tag midi { af8.(\prall } g16 f8) |
    r16 c'( df c af' g |
    e!16 f a,! bf f' ef |
    c16 df e,! f bf af |
    << 
      { \voiceOne c16[ bf]) af8.(\trill g32 af | } 
      \new Voice { \voiceFour e8 f\noBeam r | } 
    >>
    \oneVoice <e g>4.) |
    r16 c'( df c af' g |
    
    \barNumberCheck 97
    e!16 f a,! bf f' ef |
    c16 df e,! f bf af |
    << 
      { \voiceOne c16[ bf]) af8.(\trill g32 af | } 
      \new Voice { \voiceFour e8 f\noBeam r | } 
    >>
    \oneVoice <e g>4.) |
    g'8( b, c) |
    d8.( ef32 f ef8) |
    g8( b, c) |
    d8.( e!32 f e8) |
    
    \barNumberCheck 105
    c'8( e, f) |
    g8.( af32 bf af8) |
    c8( e, f) |
    g8.( a!32 bf a8)~ |
    a16 c-\slurShapeJ ( a gf ef c |
    \tag layout { df8.-\insideSlur \prallprall -\insideSlur -\noPriority
      ^\trillFlat } \tag midi { df8.\prall } c16 df8)~ |
    df16 bf'( g! e! bf g |
    \tag layout { af8.\prallprall } \tag midi { af8.\prall } g16 af8)~ |
    
    \barNumberCheck 113
    af16\noBeam c'-\slurShapeK ( a! gf ef c |
    % first beat, source does not have the trill flat like 110 does
    \tag layout { df8.-\insideSlur \prallprall -\insideSlur -\noPriority
      ^\trillFlat } \tag midi { df8.\prall } c16 df8)~ |
    df16 bf'( g! e! bf g |
    af8.\prallprall g16 af8) |
    af32->[(^\aTempo g af16-.])  bf32->[( af bf16-.])  c32->[( bf c16-.]) |
    df32->[( c df16-.])  e32->[( d e16-.])  f32->[( e f16-.]) |
    g32->[( f g16-.])  af32->[( g af16-.])  bf32->[( af bf16-.]) |
    c16->( g-.) e-. c-. g-. e-. |
    
    \barNumberCheck 121
    c8-\slurShapeL (^\mf g' bf |
    af16 g f e f df |
    c8 g' bf |
    af16 g f e f df |
    c8 g' bf |
    af16 g af bf c f, |
    g16 bf af g f e |
    f4.) |
    
    \barNumberCheck 129
    c8(^\aTempo g' bf |
    af16 g f e f df |
    c8 g' bf |
    af16 g f e f df |
    c8 g' bf |
    af16 g af bf c f, |
    g16 bf af g f e) |
    r16^\aTempo c'(~ <c a'!>4)~ |
    
    \barNumberCheck 137
    q16 <d bf'>( <c a'>8-.) q->~ |
    q16 <g' bf>( <a c>8-.) q->(~ |
    q16 <bf d> <a c>8-.) q->(~ |
    q16 <bf d> <a c>8-.) q->~ |
    q16 <d, bf'>( <c a'> <bf g'> <a f'> <g e'> |
    <a f'>16 <bf g'> <c a'>8) q->~ |
    q16 <d bf'>( <c a'>8-.) q->~ |
    q16 <g' bf>( <a c>8-.) q->(~ |
    
    \barNumberCheck 145
    q16 <bf d> <a c>8-.) q->(~ |
    q16 <bf d> <a c>8-.) q->~ |
    q16 <d, bf'>( <c a'> <bf g'> <a f'> <g e'> |
    <a f'>16-.) c'( a f c a) |
    d32[( e f g])  g8.(\trill f32 g |
    a16) c( a f c a) |
    d16[( bf]) g8.(\trill f32 g |
    f4.->) |
  }
}

leftHand = \relative {
  \global
  \repeat volta 2 {
    \clef treble % initial bass clef, see initial-clef-engraver.ily
    r8 <f' a>-.( q-.) |
    <g bf>-.( q-.) r |
    r8 <e g>-.( q-.) |
    <f a>-.( q-.) r |
    r8 <a, f'>-.( q-.) |
    <bf f' g>8-. q-. q-. |
    <c g'>8-.( q-.) \clef bass c,(\noBeam |
    f8^\pocoRit c f,) |
    
    \barNumberCheck 9
    \clef treble r8 <f'' a>-.( q-.) |
    <g bf>-.( q-.) r |
    r8 <e g>-.( q-.) |
    <f a>-.( q-.) r |
    r8 <a, f'>-.( q-.) |
    <bf f' g>8-. q-. q-. |
    <c g'>8-.( q-.) \clef bass c,(\noBeam |
    f8^\pocoRit c f,) |
    
    \barNumberCheck 17
    \clef treble f''16( a g bf a8) |
    \clef bass c,,,8 c( f) |
    \clef treble f''16( a g bf a8) |
    \clef bass c,,,8 c( f) |
    \clef treble <f'' a c>-.( q-. q-.) |
    <e g c>-.( q-. q-.) |
    <d f! c'>8--( <d f b>-. q-.) |
    <c e b'>8--( <c e a>-. q-.) |
    
    \barNumberCheck 25
    <b d! a'>8--( <b d g>-. q-.) |
    <a c g'>8--( <a c f>-.) <g e'>-. |
    f8( f' f, |
    g8) g'( e |
    f8 g a |
    g8 g,) r |
    \clef bass c16( e d f e8) |
    g,,8 g( c) |
    
    \barNumberCheck 33
    c'16( e d f e8) |
    g,,8 g( c) |
    \clef treble c'8( d e |
    f8 g a |
    g4) \clef bass g,8( |
    c,4.) |
    \clef treble c'8( d e |
    f8 g a |
    
    \barNumberCheck 41
    g8) \clef bass g,( g,) |
    c,8( c' c') |
    \clef treble c'4->_( bf8 |
    <af c>4 <g bf>8 |
    << 
      { \voiceTwo f8 g af) | } 
      \new Voice { \voiceThree c8 r r | } 
    >>
    \oneVoice g16(af g f ef d |
    c8) c'_( bf! |
    <af c>4 <g bf>8 |
    
    \barNumberCheck 49
    << 
      { \voiceTwo f8 g af) | } 
      \new Voice { \voiceThree c8 r r | }
    >>
    \oneVoice g8 r r |
    r16\mf f'( ef d c b |
    c8) c-.( c-.) |
    r16 f( ef d c b |
    c8) c-.( c-.) |
    r16\f af'( g f ef d |
    c8. d16 ef8) |
    
    \barNumberCheck 57
    \clef bass f,,8( g g, |
    <c, c'>4.) |
    \clef treble r16 f'''( ef d c b |
    c8) c-.( c-.) |
    r16 f( ef d c b |
    c8) c-.( c-.) |
    r16\f af'( g f ef d |
    c8. d16 ef8) |
    
    \barNumberCheck 65
    \clef bass f,,8( g g,) |
    \stemDown <c, c'>8.-> <c' c'>16-. <g g'>-. <e e'>-. |
    <c c'>8.-> <c' c'>16-. <g g'>-. <e e'>-. |
    <c c'>8.-> <e' e'>16-. <c c'>-. <g g'>-. |
    <e e'>8.-> <e' e'>16-. <c c'>-. <g g'>-. |
    <e e'>8.-> <g g'>16-. <e e'>-. <c c'>-. |
    <f f'>8-> <g g'> q |
    <c, c'>8.-> <c' c'>16-. <g g'>-. <e e'>-. |
    
    \barNumberCheck 73
    <c c'>8.-> <c' c'>16-. <g g'>-. <e e'>-. |
    <c c'>8.-> <e' e'>16-. <c c'>-. <g g'>-. |
    <e e'>8.-> <e' e'>16-. <c c'>-. <g g'>-. |
    <e e'>8.-> <g g'>16-. <e e'>-. <c c'>-. |
    <f f'>8-> <g g'> q |
    << { c'4. } \\ { c,8.->( d16 e8) } >> |
    f8( g g,) |
    << { c'4. } \\ { c,8.->( d16 e8) } >> |
    
    \barNumberCheck 81
    f8( g g, |
    \stemNeutral <c, c'>4.->) |
  }
  \repeat volta 2 {
    R4. * 2 |
    \clef treble c''8--( c-- c--) |
    f8--( f--) f8->^(~ |
    << 
      { \voiceThree f4 e8) | } 
      \new Voice { \voiceTwo bf8( c4) | } 
    >>
    \oneVoice f8--( f--) f8->^(~ |
    
    \barNumberCheck 89
    << 
      { \voiceThree f4 e8) | } 
      \new Voice { \voiceTwo bf8( c4) | } 
    >>
    \oneVoice f8( f,) r |
    f'4( ef8 |
    df4 c8 |
    \clef bass bf8. af16~ <af c>8) |
    <g c>8_(~ <f c'> f') |
    c16( df c bf af g |
    f8) f'( ef |
    
    \barNumberCheck 97
    df4 c8 |
    bf8. af16~ <af c>8) |
    <g c>8_(~ <f c'> f') |
    c8-.( c,-. c,-.) |
    c''16( ef d f ef8) |
    g,,8 g( c) |
    c'16( ef d f ef8) |
    g,,8 g( c) |
    
    \barNumberCheck 105
    \clef treble f'16( af g bf af8) |
    \clef bass c,,,8 c( f) |
    \clef treble f''16( af g bf af8) |
    \clef bass c,,,8 c( f) |
    \clef treble <f'' a! c>8-.( q-. <f a>-.) |
    <f bf>8-.( q-. q-.) |
    <e! g bf>8-.( q-. <e g>-.) |
    f8-.( f-. f-.) |
    
    \barNumberCheck 113
    f8( <f a! c>-. <f a>-.) |
    <f bf>8-.( q-. q-.) |
    <e! g bf>8-.( q-. <e g>-.) |
    f8-.( f-. f-.) |
    f8-. <df f>-. <af c f>-. |
    <bf f'>8-. <g e'>-. <af f'>-. |
    \clef bass << { c4 r8 } \\ { e,8( f) df-. } >> |
    c4.-> |
    
    \barNumberCheck 121
    \clef treble r16 bf'''(_\p af g f e |
    f8) f-.( f-.) |
    r16 bf( af g f e |
    f8) f-.( f-.) |
    r16 df'( c bf af g |
    f8. g16 af8) |
    \clef bass bf,,8( c c, |
    f4.) |
    
    \barNumberCheck 129
    \clef treble r16 bf''( af g f e |
    f8) f-.( f-.) |
    r16 bf( af g f e |
    f8) f-.( f-.) |
    r16 df'( c bf af g |
    f8. g16 af8) |
    \clef bass bf,,8( c c,) |
    <f, f'>8.-> <f' f'>16-. <c c'>-. <a a'>-. |
    
    \barNumberCheck 137
    <f f'>8.-> <f' f'>16-. <c c'>-. <a a'>-. |
    <f f'>8.-> <a' a'>16-. <f f'>-. <c c'>-. |
    <a a'>8.-> <a' a'>16-. <f f'>-. <c c'>-. |
    <a a'>8.-> <c c'>16-. <a a'>-. <f f'>-. |
    <bf bf'>8-> <c c'> q |
    <f, f'>8.-> <f' f'>16-. <c c'>-. <a a'>-. |
    <f f'>8.-> <f' f'>16-. <c c'>-. <a a'>-. |
    <f f'>8.-> <a' a'>16-. <f f'>-. <c c'>-. |
    
    \barNumberCheck 145
    <a a'>8.-> <a' a'>16-. <f f'>-. <c c'>-. |
    <a a'>8.-> <c c'>16-. <a a'>-. <f f'>-. |
    <bf bf'>8-> <c c'> q |
    << { f'4. } \\ { f,8.->( g16 a8) } >> |
    bf8( c c,) |
    << { f'4. } \\ { f,8.->( g16 a8) } >> |
    bf8( c c, |
    <f, f'>4.->) |
  }
}

dynamics = {
  \override TextScript.Y-offset = -0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s8-\tweak X-offset -1 \p\< s4\! |
    s4\> s16 s\! |
    s8\< s4\! |
    s4\> s16 s\! |
    s8\< s4\! |
    s4.\mf |
    s4. |
    s4-\tweak Y-offset 2 \> s8\! |
    
    \barNumberCheck 9
    s8\p\< s4\! |
    s4. |
    s16 s\< s4\! |
    s4\> s16 s\! |
    s16 s\< s4\! |
    s4. * 2 |
    s4-\tweak Y-offset 1 \> s8\! |
    
    \barNumberCheck 17
    s4.\mf |
    s4. |
    s4.\p |
    s4. |
    s4.\mf |
    s4. |
    s4.-\tweak Y-offset 0 \p |
    s4. |
    
    \barNumberCheck 25
    s4.\cresc |
    s4. * 4 |
    s4\f\> s8\! |
    s4.\mf |
    s4. |
    
    \barNumberCheck 33
    s4.\p |
    s4. |
    s4.-\tweak Y-offset -1 \cresc |
    s4. * 2 |
    s4\mf\> s16 s\! |
    s4.\p\cresc |
    s4. |
    
    \barNumberCheck 41
    s4. |
    s4.\f |
    s4. * 3 |
    s4\> s16 s\! |
    s4.\p\cresc |
    s4. |
    
    \barNumberCheck 49
    s4. * 2 |
    \tag layout { s4.\! } \tag midi { s4.\mf } |
    s4. * 3 |
    \tag layout { s4. } \tag midi { s4.\f } |
    s4. |
    
    \barNumberCheck 57
    s4.^\pocoRit |
    s4. |
    s4.\p |
    s4. * 3 |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 65
    s4.^\pocoRit |
    s4.\f |
    s4. * 6 |
    
    \barNumberCheck 73
    s4. * 8 |
    
    \barNumberCheck 81
    s4. * 2 |
  }
  \repeat volta 2 {
    s4.\mf |
    s4. |
    s16 s\p s4 |
    s4 s8\mf |
    s4\> s16 s\! |
    s4\p s8\mf |
    
    \barNumberCheck 89
    s4\> s16 s\! |
    s4\p s8\mf |
    s4\> s16 s\! |
    s4\p s16\> s\! |
    s4 s16\> s\! |
    s16\> s\! s8..-\tweak Y-offset 0.75 \< s32\! |
    s4\> s16 s\! |
    s16 s8.\pp s16-\tweak Y-offset 1 \> s\! |
    
    \barNumberCheck 97
    s4 s16-\tweak Y-offset 1 \> s\! |
    s4. |
    s16\> s\! s8..\< s32\! |
    s4.-\tweak Y-offset 0.5 \mf |
    s4.\mf |
    s4. |
    s4.\p |
    s4. |
    
    \barNumberCheck 105
    s4.\mf |
    s4. |
    s4.\p |
    s4. |
    s4.\mf |
    s4. * 3 |
    
    \barNumberCheck 113
    s16 s\p s4 |
    s4. * 2 |
    s4.^\pocoRit |
    s8\f s\p s\cresc |
    s4. * 2 |
    s4\f\> s16 s\! |
    
    \barNumberCheck 121
    \tag layout { s4. } \tag midi { s8 s4\p }
    s4. * 3 |
    s4.\cresc |
    s4. |
    s4.^\pocoRit |
    s4.\f |
    
    \barNumberCheck 129
    s4.\p |
    s4. * 3 |
    s4.\cresc |
    s4. |
    s4.^\pocoRit |
    s4.\f |
    
    \barNumberCheck 137
    s4. * 8 |
    
    \barNumberCheck 145
    s4. * 8 |
  }
}

pedal = {
  \repeat volta 2 {
    s4. * 16 |
    
    \barNumberCheck 17
    s4. |
    s4\sustainOn s8\sustainOff |
    s4. |
    s4\sustainOn s8\sustainOff |
    s4. * 4 |
    
    \barNumberCheck 25
    s4. * 7 |
    s4\sustainOn s8\sustainOff |
    
    \barNumberCheck 33
    s4. |
    s4\sustainOn s8\sustainOff |
    s4. * 6 |
    
    \barNumberCheck 41
    s8 s4\sustainOn |
    \tag layout { s4.\sustainOn } \tag midi { s4.\sustainOff\sustainOn } |
    s4.\sustainOff |
    s4. * 5 |
    
    \barNumberCheck 49
    s4. * 16 |
    
    \barNumberCheck 65
    s4. |
    s8.\sustainOn s\sustainOff |
    s8.\sustainOn s\sustainOff |
    s8.\sustainOn s\sustainOff |
    s8.\sustainOn s\sustainOff |
    s8.\sustainOn s\sustainOff |
    s4. |
    s8.\sustainOn s\sustainOff |
    
    \barNumberCheck 73
    s8.\sustainOn s\sustainOff |
    s8.\sustainOn s\sustainOff |
    s8.\sustainOn s\sustainOff |
    s8.\sustainOn s\sustainOff |
    s4. * 4 |
    
    \barNumberCheck 81
    s4. * 2 |
  }
  \repeat volta 2 {
    s4. * 6 |
    
    \barNumberCheck 89
    s4. * 8 |
    
    \barNumberCheck 97
    s4. * 3 |
    s4.\sustainOn |
    s4.\sustainOff |
    s4\sustainOn s8\sustainOff |
    s4. |
    s4\sustainOn s8\sustainOff |
    
    \barNumberCheck 105
    s4. |
    s4\sustainOn s8\sustainOff |
    s4. |
    s4\sustainOn s8\sustainOff |
    s4.\sustainOn |
    s4.\sustainOff |
    s4.\sustainOn |
    s4.\sustainOff |
    
    \barNumberCheck 113
    s4.\sustainOn |
    s4.\sustainOff |
    s4.\sustainOn |
    s4.\sustainOff |
    s4. * 4 |
    
    \barNumberCheck 121
    s4. * 8 |
    
    \barNumberCheck 129
    s4. * 7 |
    s8.\sustainOn s\sustainOff |
    
    \barNumberCheck 137
    s8.\sustainOn s\sustainOff |
    s8.\sustainOn s\sustainOff |
    s8.\sustainOn s\sustainOff |
    s8.\sustainOn s\sustainOff |
    s4. |
    s8.\sustainOn s\sustainOff |
    s8.\sustainOn s\sustainOff |
    s8.\sustainOn s\sustainOff |
    
    \barNumberCheck 145
    s8.\sustainOn s\sustainOff |
    s8.\sustainOn s\sustainOff |
    s4. * 6 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 48
    s4. * 7 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 44 s8 \tempo 4. = 40 s \tempo 4. = 36 s |
    
    \barNumberCheck 9
    \tempo 4. = 48
    s4. * 7 |
    \tempo 4. = 44 s8 \tempo 4. = 40 s \tempo 4. = 36 s |
    
    \barNumberCheck 17
    \tempo 4. = 48
    s4. * 40 |
    
    \barNumberCheck 57
    s8 \tempo 4. = 44 s \tempo 4. = 40 s |
    \tempo 4. = 36 
    s4. |
    \tempo 4. = 48
    s4. * 6 |
    
    \barNumberCheck 65
    \tempo 4. = 44 s8 \tempo 4. = 40 s \tempo 4. = 36 s |
    \tempo 4. = 48
    s4. * 7 |
    
    \barNumberCheck 73
    s4. * 8 |
    
    \barNumberCheck 81
    \tempo 4. = 44 s8 \tempo 4. = 40 s \tempo 4. = 36 s |
    s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 48
    s4. * 6 |
    
    \barNumberCheck 89
    s4. * 24 |
    
    \barNumberCheck 113
    s4. * 3 |
    \tempo 4. = 44 s8 \tempo 4. = 40 s \tempo 4. = 36 s |
    \tempo 4. = 48
    s4. * 4 |
    
    \barNumberCheck 121
    s4. * 6 |
    s8 \tempo 4. = 44 s \tempo 4. = 40 s |
    \tempo 4. = 36 
    s4. |
    
    \barNumberCheck 129
    \tempo 4. = 48
    s4. * 6 |
    \tempo 4. = 44 s8 \tempo 4. = 40 s \tempo 4. = 36 s |
    \tempo 4. = 48
    s4. |
    
    \barNumberCheck 137
    s4. * 8 |
    
    \barNumberCheck 145
    s4. * 6 |
    s8 \tempo 4. = 44 s \tempo 4. = 40 s |
    \tempo 4. = 36 
    s4. |
  }
}

forceBreaks = {
  % page 1
  s4. * 7 \break
  s4. * 7 \break
  s4. * 7 \break
  s4. * 7 \break
  s4. * 7 \break
  s4. * 7 \pageBreak
  
  % page 2
  s4. * 6 \break
  s4. * 6 \break
  s4. * 7 \break
  s4. * 7 \break
  s4. * 7 \break
  s4. * 7 \pageBreak
  
  % page 3
  s4. * 6 \break
  s4. * 6 \break
  s4. * 6 \break
  s4. * 6 \break
  s4. * 6 \break
  s4. * 5 \pageBreak
  
  % page 4
  s4. * 5 \break
  s4. * 6 \break
  s4. * 6 \break
  s4. * 6 \break
  s4. * 6 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \with { \clef bass } \leftHand
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {
    \context {
      \Staff
      \consists #initial-clef-change-engraver
    }
  }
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
