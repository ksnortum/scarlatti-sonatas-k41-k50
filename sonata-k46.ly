%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in E major"
  opus = "K.46"
  source = "https://s9.imslp.org/files/imglnks/usimg/8/8e/IMSLP626455-PMLP332567-Sonata_K._46_(as_L._25).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeB = \shape #'((0 . 0.5) (0 . 0.5) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 1) (0 . 1) (0 . 0))
                        ((0.5 . 1) (0 . 0.5) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 1) (0 . 1))
                        ((0 . 0.5) (0 . 0.5) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0 . 0) (0 . 1) (0 . 3) (0 . 3)) \etc
slurShapeF = \shape #'((0 . 0) (0 . 1) (0 . 3) (0 . 3)) \etc
slurShapeG = 
  \shape #'((-0.25 . -0.25) (-0.5 . 0) (0.8 . -0.5) (0.8 . -0.5)) \etc
slurShapeH = \shape #'(
                          ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                          ((0.25 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ) \etc
slurShapeI = \shape #'((0 . 0) (0 . 0) (0 . 0) (-1.25 . -3)) \etc
slurShapeJ = \shape #'((0 . 0) (0 . 0) (0 . 0) (-1.25 . -3)) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0.25) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 2/2
  \key e \major
}

rightHandUpper = \relative {
  \repeat volta 2 {
    r4 e''8( gs e4-.) b-. |
    gs4-. <e' gs>2-> <b fs'>4-. |
    e4-. <gs b>2-> <fs-\slurShapeG \=1_( a>4->(~ |
    <e\=1) a>8 gs fs gs  b a gs fs) |
    a8( gs fs gs  b a gs fs) |
    a8( gs fs gs  b a gs fs) |
    gs8( e b gs e b gs e) |
    r2 r4 gs''8( e |
    
    \barNumberCheck 9
    as4-.) b2-> gs8( e |
    es4-.) fs2-> gs8( e |
    as4-.) b2-> gs8( e |
    es4-.) fs2-> gs8( e |
    b'8 fs e ds fs e ds cs) |
    e8( ds cs ds  fs e ds cs) |
    e8( ds cs ds  fs e ds cs) |
    b'8( fs ds b) \voiceOne r2 |
    
    \barNumberCheck 17
    \staffDown b,8(-\tweak X-offset 1 ^\md fs ds b) \staffUp \oneVoice r2 |
    \voiceDown b,2_>_\md \staffUp \oneVoice r2\fermata |
    \bar "||"
    r4 b''''8( <d, fs> <cs es>4-.) b'8( <d, fs> |
    <cs es>4-.) b'8( <d, fs> <cs es>4-.) b'8( <d, fs> |
    <cs es>4-.) b'8( d,  cs a' b, gs' |
    <b, gs'>4-.) a'8( cs,  b gs' a, fs' |
    <a, fs'>4-.) gs'8( b,  a fs' gs, es' |
    fs8 cs a fs  cs a) r4 |
    
    \barNumberCheck 25
    R1\fermata |
    \bar "||"
    r4 a''8( <c, e> <b ds!>4-.) a'8( <c, e> |
    <b ds>4-.) a'8( <c, e> <b ds>4-.) a'8( <c, e> |
    <b ds>4-.) a'8( c,  b g' a, fs' |
    <a, fs'>4-.) g'8( b,  a fs' g, e' |
    <g, e'>4-.) fs'8( a,  g e' fs, ds' |
    e8 b g e  b g) r4 |
    r2 r4 g''8( e |
    
    \barNumberCheck 33
    as4-.) b2-> g8( e |
    % fourth beat, last eight note is es in source
    es4-.) fs2->  g8( e? |
    as4-.) b2-> g8( e |
    es4-.) fs2->b8( d, |
    ds!4-.) e2-> b'8( cs, |
    cs4-.) \voiceOne ds2( fs4) |
    fs8( e gs fs  e ds cs b |
    as4-.) \oneVoice fs'4( \appoggiatura { e8 } ds4 cs8 b |
    
    \barNumberCheck 41
    b'4 gs e cs |
    as4-.) fs'4( \appoggiatura { e8 } ds4 cs8 b |
    b'4 gs e cs |
    as4-.) <fs fs'>2.( |
    <g g'>4) <as as'>( <b b'>) <g g'>( |
    \stemDown <es es'>4-.) <fs fs'>2.( |
    <g g'>4) <as as'>( <b b'>) <g g'>( |
    <es es'>4-.) <fs fs'>2. |
    
    \barNumberCheck 49
    <as cs e!>2 \voiceOne \acciaccatura { e'8 } d8( cs d4) |
    cs8( d cs2) \oneVoice <b fs'>4-. |
    <as cs e>2 \voiceOne \acciaccatura { e'8 } d8( cs d4) |
    \oneVoice <as cs>2. <b d>4-. |
    <as cs e>2 \voiceOne \acciaccatura { e'8 } d8( cs d4) |
    \oneVoice cs8->-\slurShapeK ( b b' b,  ds!-> b b' b, |
    ds8 b b' b,  ds-> b fs'-> b, |
    gs'8-> b, b' b,  gs' b, e b |
    
    \barNumberCheck 57
    fs'8-> b, b' b,  fs' b, ds b |
    e8-> b b' b,  e b cs b |
    ds8-> b ds fs  b as gs fs |
    e8 ds cs b  fs' e ds cs) |
    b'8->( b, ds b  fs'-> b, e-> b |
    ds8-> b b' b,  ds-> b fs'-> b, |
    gs'8-> b, b' b,  gs' b, e b |
    fs'8-> b, b' b,  fs' b, ds b |
    
    \barNumberCheck 65
    e8-> b b' b,  e b cs b |
    ds8-> b ds fs  b as gs fs |
    e8 ds cs b  fs' e ds cs) |
    <b b'>2->( gs')~ |
    gs8 gs( fs e  e ds cs b |
    cs8 e ds cs fs e ds cs) |
    <b b'>2->( gs')~ |
    gs8 gs( fs e  e ds cs b |
    
    \barNumberCheck 73
    cs8 e ds cs fs e ds cs) |
    b'8( fs ds b) \voiceOne r2 |
    \oneVoice R1 |
    \voiceDown b,,,2_> \staffUp \oneVoice r2\fermata |
  }
  \repeat volta 2 {
    r4 fs''''8( <a, cs> <gs bs>4-.) fs'8( <a, cs> |
    <gs bs>4-.) fs'8( <a, cs> <gs bs>4-.)  fs'8( <a, cs> |
    <gs bs>4-.) fs'8( a,  gs e' fs, ds' |
    <fs, ds'>4-.) \offsetPositions #'(0 . 1) e'8( gs,  fs ds' e, cs' |
    
    \barNumberCheck 81
    <e, cs'>4-.) ds'8( fs,  e cs' ds, bs' |
    cs8 gs e cs  gs e) r4 |
    R1\fermata |
    \bar "||"
    r4 e''8( <g, b> <fs as>4-.) e'8( <g, b> |
    <fs as>4-.) e'8( <g, b> <fs as>4-.) e'8( <g, b> |
    <fs as>4-.) \stemUp e'8( g,  fs d' e, cs' |
    <e, cs'>4-.) d'8( fs,  e cs' d, b' |
    <d, b'>4-.) cs'8( e,  d b' cs, as' |
    
    \barNumberCheck 89
    b8 fs d b  fs d) r4 |
    r2 r4 \stemNeutral d''8( b |
    es4-.) fs2-> d8( b |
    bs4-.) cs2-> d8( b |
    es4-.) fs2-> \voiceOne a4 |
    s4 \oneVoice e2-> c8( a |
    as4-.) b2-> \voiceOne a'!4 |
    b2. \oneVoice <b, b'>4(~ |
    
    \barNumberCheck 97
    q4 <c c'> <gs! gs'!> <a a'>) |
    <b b'>8(_~ <b a'> gs' f  e d c b) |
    <b b'>4( <c c'> <gs! gs'!> <a a'>) |
    <b b'>8(_~ <b a'> gs' f  e d c b) |
    <b b'>4( <c c'> <gs! gs'!> <a a'>) |
    <b b'>8(_~ <b a'> gs' f  e d c b) |
    c8->( a ds! a  e' a, c a |
    \stemDown b8-> g ds' g,  e' g, b g |
    
    \barNumberCheck 105
    \stemNeutral a8-> fs ds' fs,  e' fs, a fs |
    g8-> e ds' g,  e' g, b g |
    c8-> a ds a  e' a, c a |
    \stemDown b8-> g ds' g,  e' g, b g |
    \stemNeutral a8-> fs ds' fs,  e' fs, a fs |
    g8-> e g b) e2->(~ |
    e8 d c b  a g fs e |
    ds!8 b ds fs) e'2->(~ |
    
    \barNumberCheck 113
    e8 d c b  a g fs e |
    ds!8 b ds fs) e'2->-\slurShapeA (~ |
    e8 d c b  a g fs e |
    b4-.) r r <b' b'>( |
    <c c'>) <gs! gs'!> <a a'>2-\slurShapeB (~ |
    q4 <g g'>) <fs fs'>-. <e e'>-. | 
    <fs fs'>2.-> <b b'>4->( |
    <c c'>) <gs! gs'!> <a a'>2-\slurShapeB (~ |
    
    \barNumberCheck 121
    q4 <g g'>) <fs fs'>-. <e e'>-. | 
    <fs fs'>2.-> <b b'>4-. |
    b'8->-\slurShapeC ( b, ds b  e b gs' b, |
    b'8-> b, ds b  e b gs' b, |
    b'8-> b, ds b  e b fs' b, |
    b'8-> b, e b  fs'-> b, gs'-> b, |
    a'8-> b, ds b  e-> b fs'-> b, |
    gs'8-> a b a  gs fs e ds |
    
    \barNumberCheck 129
    cs8 e ds cs b a gs fs) |
    b'8->-\slurShapeD ( b, ds b  e b gs' b, |
    b'8-> b, ds b  e b gs' b, |
    b'8-> b, ds b  e b fs' b, |
    b'8-> b, e b  fs'-> b, gs'-> b, |
    a'8-> b, ds b  e-> b fs'-> b, |
    gs'8-> a b a  gs fs e ds |
    cs8 e ds cs b a gs fs) |
    
    \barNumberCheck 137
    <b gs'>2->( <cs a'>) |
    s1 |
    s2 \voiceOne b'4 a |
    \oneVoice <b, gs'>2->( <cs a'>) |
    s1 |
    s2 \voiceOne b'4 a |
    gs8-.\noBeam \oneVoice e( b gs  \stemDown e' b gs e) |
    \stemNeutral e8( b gs e) r2 |
    
    \barNumberCheck 145
    \voiceDown e,2_>_\md \staffUp \oneVoice r2\fermata |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s1 * 32 |
    
    \barNumberCheck 33
    s1 * 5 |
    s4 \voiceFour r b'2~ |
    b2 r |
    s1 |
    
    \barNumberCheck 41
    s1 * 8 |
    
    \barNumberCheck 49
    s2 b |
    as2. s4 |
    s2 b |
    s1 |
    s2 b |
    s1 * 3 |
    
    \barNumberCheck 57
    s1 * 16 |
    
    \barNumberCheck 73
    s1 |
    s2 b8^( fs ds b) |
    s1 * 2 |
  }
  \repeat volta 2 {
    s1 * 4 |
    
    \barNumberCheck 81
    s1 * 8 |
    
    \barNumberCheck 89
    s1 * 4 |
    s2. c'8( a |
    <ds! b'>4^.) s2. |
    s2. c8( a |
    ds4-.) e2 s4 |
    
    \barNumberCheck 97
    s1 * 40 |
    
    \barNumberCheck 137
    s1 |
    b8-\slurShapeE ^( a' gs fs  gs fs e ds |
    cs8 ds e fs  gs e fs ds) |
    s1 |
    b8-\slurShapeF ^( a' gs fs  gs fs e ds |
    cs8 ds e fs  gs e fs ds |
    e8-.) s2.. |
    s1 |
    
    \barNumberCheck 145
    s1 |
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s1 * 40 |
    
    \barNumberCheck 41
    s1 * 3 |
    \voiceThree r4 cs'( d b) |
    r4 cs( d b) |
    r4 cs( d b) |
    r4 cs( d b) |
    r4 cs( d b) |
    
    \barNumberCheck 49
    s1 |
    r4 cs-\slurShapeI ( d b |
    << 
      { \hideNoteHead fs4) } 
      \new Voice { \voiceThree r4 } 
    >>
    cs'-\slurShapeJ ( d b |
    << 
      { \hideNoteHead fs4) } 
      \new Voice { \voiceThree r4 } 
    >>
    cs'( d b |
    \voiceTwo cs4^.) s2. |
    s1 * 3 |
    
    \barNumberCheck 57
    s1 * 16 |
    
    \barNumberCheck 73
    s1 * 2 |
    \voiceThree b8_( fs ds b) s2 |
    s1 |
  }
  \repeat volta 2 {
    s1 * 4 |
    
    \barNumberCheck 81
    s1 * 64 |
    
    \barNumberCheck 145
    s1 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    R1 |
    r4 e'8( gs e4-.) b-. |
    gs4-. e8( gs e4-.) b-. |
    \offsetPositions #'(2.5 . 0) e,4( e') fs-. b,-. |
    \offsetPositions #'(2.5 . 0) e,4( e') fs-. b,-. |
    \offsetPositions #'(2.5 . 0) e,4( e') fs-. b,-. |
    e,2-> r |
    e2-> r4 <e'' gs>-. |
    
    \barNumberCheck 9
    <ds fs>4-. q-. <e gs>-. q-. |
    <ds fs>4-. q-. <e gs>-. q-. |
    <ds fs>4-. q-. <e gs>-. q-. |
    <ds fs>4-. q-. <e gs>-. q-. |
    <ds fs>4-. b( cs fs,) |
    b4( ds) cs-. fs,-. |
    b4( ds) cs-. fs,-. |
    b,2 \voiceUp b''8^(_\ms fs ds b) |
    
    \barNumberCheck 17
    \staffDown \voiceTwo r2 \voiceThree b,8^(_\ms fs ds b) |
    s2 \oneVoice r2\fermata |
    <cs cs'>2-> r |
    <cs cs'>2 r |
    <cs cs'>2 r |
    <cs cs'>2 r |
    <cs cs'>2 r |
    fs2 r4 \offsetPositions #'(0 . 2.5) fs'8( cs |
    
    \barNumberCheck 25
    fs,2->) r\fermata |
    <b, b'>2-> r |
    <b b'>2 r |
    <b b'>2 r |
    <b b'>2 r |
    <b b'>2 r |
    e2 r4 e'8( b |
    e,2) r4 <e'' g>4-. |
    
    \barNumberCheck 33
    <d fs>4-. q-. <e g>-. q-. |
    <d fs>4-. q-. <e g>-. q-. |
    <d fs>4-. q-. <e g>-. q-. |
    <d fs>4-. q-. <b d>-. q-. |
    <cs e>4-. q-. <fs, cs' e>-. q-. |
    b,4-. b' b b, |
    e2. e4( |
    fs4 as b ds, |
    
    \barNumberCheck 41
    e2.) e4( |
    fs4 as b ds, |
    e2.) \voiceTwo e4-\slurShapeH ( |
    fs1 |
    e1 |
    fs1 |
    e1 |
    fs1) |
    
    \barNumberCheck 49
    \oneVoice <fs e'!>2 <fs b d> |
    \voiceTwo fs4-. fs2. |
    fs4-. fs2. |
    fs4-. fs2. |
    \parenthesize fs4 \oneVoice as( b b,) |
    fs2-> ds''!4(\prall cs8 b) |
    fs,2-> ds''4(\prall cs8 b) |
    e,,2-> ds''4(\prall cs8 b) |
    
    \barNumberCheck 57
    ds,,2-> ds''4(\prall cs8 b) |
    cs,,2-> ds''4(\prall cs8 b) |
    b,,2.-> ds4( |
    e4-.) e'( fs-.) fs,-. |
    b2-> ds'4(\prall cs8 b) |
    fs,2-> ds''4(\prall cs8 b) |
    e,,2-> ds''4(\prall cs8 b) |
    ds,,2-> ds''4(\prall cs8 b) |
    
    \barNumberCheck 65
    cs,,2-> ds''4(\prall cs8 b) |
    b,,2.-> ds4( |
    e4-.) e'( fs-.) fs,-. |
    r8 b'( cs ds  e fs gs as) |
    fs,,2 <b b'> |
    <e, e'>2 <fs fs'> |
    r8 b'( cs ds  e fs gs as) |
    fs,,2 <b b'> |
    
    \barNumberCheck 73
    <e, e'>2 <fs fs'> |
    b2-> r |
    \voiceTwo r2 b8^( fs ds b) |
    s2 \oneVoice r2\fermata |
  }
  \repeat volta 2 {
    <gs' gs'>2-> r |
    <gs gs'>2 r |
    <gs gs'>2 r |
    <gs gs'>2 r |
    
    \barNumberCheck 81
    <gs gs'>2 r |
    cs,2 r4 cs'8( gs |
    cs,2) r\fermata |
    <fs fs'>2-> r2 |
    <fs fs'>2 r2 |
    <fs fs'>2 r2 |
    <fs fs'>2 r2 |
    <fs fs'>2 r2 |
    
    \barNumberCheck 89
    b,2 r4 b'8( fs |
    b,2.) <b'' d>4-. |
    <a cs>4-. q-. <b d>-. q-. |
    <a cs>4-. q-. <b d>-. q-. |
    <a cs>4-. q-. q-. <a e'>-. |
    <a b ds!>-. <g b e>-. <a c e>-. q-. |
    <g b e>4-. q-. <a c e>-. q-. |
    <a b ds>4-. <g b e>-. q-. q-. |
    
    \barNumberCheck 97
    <f a e'>2. <f a d>4-. |
    <e b' e>2. q4-. |
    <f a e'>2. <f a d>4-. |
    <e b' e>2. q4-. |
    <f a e'>2. <f a d>4-. |
    <e b' e>2. q4-. |
    a,2-> c'4(\prall b8 a) |
    g,2-> b'4(\prall a8 g) |
    
    \barNumberCheck 105
    fs,2-> a'4(\prall g8 fs) |
    e,2-> g'4(\prall fs8 e) |
    a,2-> c'4(\prall b8 a) |
    g,2-> b'4(\prall a8 g) |
    fs,2-> a'4(\prall g8 fs) |
    e,2-> g'4(\prall fs8 e) |
    a,2( a' |
    b,2) g'4(\prall fs8 e) |
    
    \barNumberCheck 113
    a,2( a' |
    b,2) g'4(\prall fs8 e) |
    \offsetPositions #'(2.5 . 0) a,2( a') |
    r4 \stemDown <b, b'>->( <c c'>) <gs! gs'!>-. |
    <a a'>4-. <b b'>->( <c c'>) <cs cs'>-. |
    <ds! ds'!>( <e e'>) <a, a'>-. <c c'>-. |
    r4 <b b'>->( <c c'>) <gs! gs'!>-. |
    <a a'>4-. <b b'>->( <c c'>) <cs cs'>-. |
    
    \barNumberCheck 121
    <ds! ds'!>( <e e'>) <a, a'>-. <c c'>-. |
    r4 <b b'>->( <c c'>) <gs! gs'!>-. |
    \stemNeutral <b b'>2-> gs''4(\prall fs8 e) |
    b,2-> gs''4(\prall fs8 e) |
    a,,2-> gs''4(\prall fs8 e) |
    gs,,2-> gs''4(\prall fs8 e) |
    fs,,2-> gs''4(\prall fs8 e) |
    e,,2.-> gs'4-. |
    
    \barNumberCheck 129
    a,4-. a'( b-.) b,-. |
    e,2-> gs''4(\prall fs8 e) |
    b,2-> gs''4(\prall fs8 e) |
    a,,2-> gs''4(\prall fs8 e) |
    gs,,2-> gs''4(\prall fs8 e) |
    fs,,2-> gs''4(\prall fs8 e) |
    e,,2.-> gs'4-. |
    a,4-. a'( b-.) b,-. |
    
    \barNumberCheck 137
    r8 e'( fs gs  a gs fs e) |
    b,,2->( e |
    a2 b) |
    r8 e'( fs gs  a gs fs e) |
    b,,2->( e |
    a2 b |
    e,2) r |
    r2 \voiceTwo e'8^( b gs e) |
    
    \barNumberCheck 145
    s2 \oneVoice r\fermata |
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
    s4 s2.\f |
    s1 * 2 |
    s4\f s2.\p |
    s1\cresc |
    s1 |
    s1\f |
    s2. s4\p |
    
    \barNumberCheck 9
    s4\f s2.\p |
    s4\f s2.\p |
    s4\f s2.\p |
    s4\f s2.\p |
    s1\cresc |
    s1 * 2 |
    s1-\tweak Y-offset -1.5 \f |
    
    \barNumberCheck 17
    s1 |
    s1-\tweak extra-offset #'(0 . -1) \ff |
    s1-\tweak Y-offset -1.5 \f |
    s1 |
    s4 s2.\p |
    s1 |
    s4 s2.\cresc |
    s1\f |
    
    \barNumberCheck 25
    s1 |
    s1\f |
    s1 |
    s4 s2.\p |
    s1 |
    s4 s2.\cresc |
    s1\f |
    s2. s4\p |
    
    \barNumberCheck 33
    s4\f s2.\p |
    s4\f s2.\p |
    s4\f s2.\p |
    s4\f s2.\p |
    s4-\tweak Y-offset -1 \f s2.-\tweak Y-offset -1 \p |
    s1-\tweak Y-offset -2 \f |
    s1 |
    s1\f |
    
    \barNumberCheck 41
    s1 |
    s4 s2.\p |
    s1 |
    s4 s2.\f |
    s1\p |
    s4 s2.\f |
    s1\p |
    s4 s2.\f |
    
    \barNumberCheck 49
    s1\f |
    s1 * 4 |
    s4.\f\> s8\mf s s4.\cresc |
    s1 * 2 |
    
    \barNumberCheck 57
    s1 * 2 |
    s1\f |
    s1 |
    s4.\> s8\mf s s4.\cresc |
    s1 * 3 |
    
    \barNumberCheck 65
    s1 |
    s1\f |
    s1 * 6 |
    
    \barNumberCheck 73
    s1 * 3 |
    s1-\tweak X-offset 0.25 \ff |
  }
  \repeat volta 2 {
    s1\f |
    s1 |
    s4 s2.\p |
    s1 |
    
    \barNumberCheck 81
    s4 s2.\cresc |
    s1-\tweak Y-offset -3 \f |
    s1 |
    s1\f |
    s1 |
    s4 s2.\p |
    s1 |
    s4 s2.\cresc |
    
    \barNumberCheck 89
    s1\f |
    s2. s4\p |
    s4\f s2.\p |
    s4\f s2.\p |
    s4\f s2\p s4\f |
    s4 s2\> s4\p |
    s2.\f s4\f |
    s1 |
    
    \barNumberCheck 97
    s1 |
    s2..\> s8\! |
    s1\p |
    s1\cresc |
    s1 |
    s2..\f\> s8\! |
    s2\p s8 s4.\cresc |
    s1 |
    
    \barNumberCheck 105
    s1 * 5 |
    s1\f |
    s1 * 2 |
    
    \barNumberCheck 113
    s1 * 3 |
    s4 s2.\f |
    s1 * 4 |
    
    \barNumberCheck 121
    s1 * 2 |
    s4.\f\> s8\mf s8 s4.\cresc |
    s1 * 4 |
    s1\f |
    
    \barNumberCheck 129
    s1 |
    s4.\f\> s8\mf s8 s4.\cresc |
    s1 * 4 |
    s1\f |
    s1 |
    
    \barNumberCheck 137
    s1 * 8 |
    
    \barNumberCheck 145
    s1-\tweak X-offset 0.25 \ff |
  }
}

pedal = {
  \repeat volta 2 {
    s1 * 48 |
    
    \barNumberCheck 49
    s1 * 5 |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    
    \barNumberCheck 57
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s1 * 2 |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    
    \barNumberCheck 65
    s2\sustainOn s\sustainOff |
    s1 * 7 |
    
    \barNumberCheck 73
    s1 * 4 |
  }
  \repeat volta 2 {
    s1 * 4 |
    
    \barNumberCheck 81
    s1 * 16 |
    
    \barNumberCheck 97
    s1 * 6 |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    
    \barNumberCheck 105
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s1 * 3 |
    
    \barNumberCheck 113
    s1 * 8 |
    
    \barNumberCheck 121
    s1 * 2 |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s1 |
    
    \barNumberCheck 129
    s1 |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s2\sustainOn s\sustainOff |
    s1 * 2 |
    
    \barNumberCheck 137
    s1 * 8 |
    
    \barNumberCheck 145
    s1 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Presto" 2 = 120
    s1 * 16 |
    
    \barNumberCheck 17
    s1 |
    \set Score.tempoHideNote = ##t
    s2 \tempo 2 = 80 s |
    \tempo 2 = 120
    s1 * 6 |
    
    \barNumberCheck 25
    s2 \tempo 2 = 80 s |
    \tempo 2 = 120
    s1 * 7 |
    
    \barNumberCheck 33
    s1 * 40 |
    
    \barNumberCheck 73
    s1 * 2 |
    s2 \tempo 2 = 108 s |
    \tempo 2 = 80
    s1 |
  }
  \repeat volta 2 {
    \tempo 2 = 120
    s1 * 4 |
    
    \barNumberCheck 81
    s1 * 2 |
    s2 \tempo 2 = 80 s |
    \tempo 2 = 120
    s1 * 5 |
    
    \barNumberCheck 89
    s1 * 48 |
    
    \barNumberCheck 137
    s1 * 7 |
    \tag layout { s1 * 2 }
    \tag midi {
      \alternative {
        {
          s2 \tempo 2 = 108 s |
          \tempo 2 = 80
          s1 |
        }
        {
          \tempo 2 = 108 s2 \tempo 2 = 96 s |
          \tempo 2 = 60
          s1 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1 * 6 \break
  s1 * 7 \break
  s1 * 6 \break
  s1 * 6 \break
  s1 * 6 \break
  s1 * 7 \pageBreak
  
  % page 2
  s1 * 7 \break
  s1 * 7 \break
  s1 * 6 \break
  s1 * 6 \break
  s1 * 6 \break
  s1 * 6 \pageBreak
  
  % page 3
  s1 * 6 \break
  s1 * 6 \break
  s1 * 6 \break
  s1 * 6 \break
  s1 * 5 \break
  s1 * 5 \pageBreak
  
  % page 4
  s1 * 5 \break
  s1 * 7 \break
  s1 * 6 \break
  s1 * 6 \break
  s1 * 5 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff <<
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
