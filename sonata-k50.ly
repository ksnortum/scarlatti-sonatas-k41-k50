%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in F minor"
  opus = "K.50"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/8/86/IMSLP626407-PMLP332847-Sonata_K._50_(as_L._440).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -0.5) (0 . -0.25) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 1) (0 . 0))
                        ((0.25 . 0.25) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'((0.25 . 0) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'(
                        ((0 . -2) (0 . -1) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (2.5 . 0) (2.5 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0.25 . 0) (-0.5 . 0) (-0.5 . 0))
                      ) \etc
slurShapeG = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (2.5 . 0) (2.5 . 0))
                        ((0 . -1) (0 . 0.5) (0 . 0) (0 . 0))
                      ) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . -1) (2.5 . 0) (2.5 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeK = \shape #'((0 . 0) (0 . -0.5) (0 . -1) (0 . 3)) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (2.5 . 0) (2.5 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeM = \shape #'(
                        ((0 . 0) (0 . 0) (2.5 . 0) (2.5 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeN = \shape #'((0 . -2) (0 . 0) (0 . 1) (0 . -1)) \etc
slurShapeO = \shape #'((0 . -2) (0 . 0) (0 . 1) (0 . -1)) \etc

%
% Music
%

global = {
  \time 3/8
  \key f \minor
}

rightHandUpper = \relative {
  \repeat volta 2 {
    f''4.-> |
    af4.-> |
    c16( bf af g f ef |
    df16 c bf af g f |
    e16 df c bf af g) |
    f''4.-> |
    af4.-> |
    c16( bf af g f ef |
    
    \barNumberCheck 9
    df16 c bf! af g f |
    \tag layout { c4.)\prallprall } \tag midi { c4.)\prall } |
    r32 g'[-\slurShapeA ( af bf]  \tag layout { af8.\prallprall }
      \tag midi { af8.\prall } g16 |
    df'8-.) f,8.(\trill e32 f |
    e32[ g af bf]  \tag layout { af8.\prallprall } \tag midi { af8.\prall }
      g16 |
    df'8-.) f,8.-\slurShapeB \(\trill e32 f |
    e32[ g af bf]  \tag layout { af8.\prallprall } \tag midi { af8.\prall }
      g16 |
    af32[ bf c df]  \grace { c32( } c8.)\trill b32 c |
    
    \barNumberCheck 17
    b32[ d ef f]  \tag layout { ef8.\prallprall } \tag midi { ef8.\prall }
      d16 |
    ef16 g f ef f g |
    af16 g f ef d c |
    \tag layout { b4.\)\prallprall } \tag midi { b4.\)\prall } |
    g8( d' f |
    \tag layout { ef8\prallprall } \tag midi { ef8\prall } d c) |
    g8( d' f |
    \tag layout { ef8\prallprall } \tag midi { ef8\prall } d c) |
    
    \barNumberCheck 25
    g8( d' f |
    ef16 f g ef d-\insideSlur\prall c) |
    % third beat, source does not have natural, but see measure 35
    d16-\slurShapeN ( ef f d c-\insideSlur \prall -\insideSlur -\noPriority
      ^\trillNatural b) |
    \appoggiatura { b16 } c4. |
    g8( d' f |
    \tag layout { ef8\prallprall } \tag midi { ef8\prall } d c) |
    g8( d' f |
    \tag layout { ef8\prallprall } \tag midi { ef8\prall } d c) |
    
    \barNumberCheck 33
    g8( d' f |
    ef16 f g ef d-\insideSlur\prall c) |
    d16-\slurShapeO ( ef f d c-\insideSlur \prall -\insideSlur -\noPriority
      ^\trillNatural b) |
    \appoggiatura { b16 } c4 g8( |
    % second beat, df in source, but d in another source
    <af f'>8-.) ef'16( d c b) |
    \appoggiatura { b16 } c4 g8( |
    f16-.) g32( af  g16[ f ef d]) |
    \appoggiatura { d16 } ef4 g8( |
    
    \barNumberCheck 41
    % see measure 37
    <af f'>8-.) ef'16( d c b) |
    \appoggiatura { b16 } c4 g8( |
    f16-.) g32( af  g16[ f ef d]) |
    \appoggiatura { d16 } ef4 ef8( |
    d16 ef f g af c, |
    b4) b16_( g |
    c16 g d' g, ef' g, |
    d'16 g, c g b g |
    
    \barNumberCheck 49
    c16 g d' g, ef' g, |
    d'16 g, c g b g |
    c16 g d' g, ef' g, |
    c16 g g' g, b g |
    c16 g d' g, ef' g, |
    d'16 g, ef' g, f' g, |
    \voiceFour d'16 g, c g b g |
    \oneVoice c16 g g' g,) b_( g |
    
    \barNumberCheck 57
    c16 g d' g, ef' g, |
    d'16 g, c g b g |
    c16 g d' g, ef' g, |
    d'16 g, c g b g |
    c16 g d' g, ef' g, |
    c16 g g' g, b g |
    c16 g d' g, ef' g, |
    d'16 g, ef' g, f' g, |
    
    \barNumberCheck 65
    \voiceFour d'16 g, c g b g) |
    \oneVoice g16( c ef g g, f') |
    c16( ef g c d, b') |
    c,16( ef g c f, d' |
    \stemUp g,16 ef' f, d' c\prall b) |
    \stemNeutral \appoggiatura { b16 } c4. |
  }
  \repeat volta 2 {
    c4.-> |
    e4.-> |
    
    \barNumberCheck 73
    g16( bf e, g bf, df! |
    g,16 bf e, bf' af\prall g |
    \stemUp af16 c f,4) |
    \stemNeutral df'16( f bf,4) |
    e16( g c,4) |
    a'16( c ef, gf c, ef |
    a,16 c f, ef' df\prall c |
    df16 f bf,4~ |
    
    \barNumberCheck 81
    bf16 af g f ef df |
    c16[ df32 ef] \tag layout { df8.-\insideSlur\prallprall }
      \tag midi { df8.\prall } c16) |
    g'16[( af32 bf] \tag layout { af8.\prallprall } \tag midi { af8.\prall }
      g16) |
    c16[( df32 ef] \tag layout { df8.-\insideSlur\prallprall }
      \tag midi { df8.\prall } c16) |
    g'16[( af32 bf] \tag layout { af8.\prallprall } \tag midi { af8.\prall }
      g16 |
    c16 bf af g f ef |
    df16 c bf af g f |
    ef4) g16-\slurShapeE _( ef |
    
    \barNumberCheck 89
    af16 ef bf' ef, c' ef, |
    bf'16 ef, af ef g ef |
    af16 ef bf' ef, c' ef, |
    bf'16 ef, af ef g ef |
    af16 ef bf' ef, c' ef, |
    af16 ef ef' ef, g ef |
    af16 ef bf' ef, c' ef, |
    bf'16 df, c' ef, df' f, |
    
    \barNumberCheck 97
    df'16 f, c' ef, bf' df, |
    bf'16 df, a' c,) a'-\slurShapeD ( c, |
    bf'16 df, c' ef, df' f, |
    c'16 ef, df' f, ef' gf, |
    ef'16 gf, df' f, c' ef, |
    c'16 ef, b' d,) b'-\slurShapeG _( d, |
    c'16 ef, d' f, ef' g, |
    \stemUp d'16 f, ef' g, f' af, |
    
    \barNumberCheck 105
    \voiceFour d16 g, c g b g |
    \oneVoice \tag layout { c4)\prallprall^\trillNatural }
      \tag midi { c4)\prall } g8-. |
    g16[\( af32 bf] \grace { af32( } af8.)\trill g32 af\) |
    af8( g) c16( af |
    g8-.) f8.(\trill e32 f) |
    f8( e) g-.\noBeam |
    g16[\( af32 bf] \grace { af32( } af8.)\trill g32 af\) |
    af8( g) c16( af |
    
    \barNumberCheck 113
    g8-.) f8.(\trill e32 f |
    \tag layout { e4)\prallprall } \tag midi { e4)\prall } e16-\slurShapeI _(
      c |
    f16 c g' c, af' c, |
    g'16 c, f c e c |
    f16 c g' c, af' c, |
    g'16 c, f c e c |
    f16 c g' c, af' c, |
    f16 c c' c, e c |
    
    \barNumberCheck 121
    f16 c g' c, af' c, |
    g'16 c, af' c, bf' c, |
    \voiceFour g'16 c, f c e c |
    \oneVoice f16 c c' c,) e-\slurShapeJ _( c |
    f16 c g' c, af' c, |
    g'16 c, f c e c |
    f16 c g' c, af' c, |
    g'16 c, f c e c |
    
    \barNumberCheck 129
    f16 c g' c, af' c, |
    f16 c c' c, e c |
    f16 c g' c, af' c, |
    g'16 c, af' c, bf' c, |
    \voiceFour g'16 c, f c e c |
    \oneVoice \tag layout { f4)\prallprall } \tag midi { f4)\prall } f8( |
    g32 af bf16) af[( g f e]) |
    e8( f) c'( |
    bf32 c df16) \voiceFour c[( bf af g]) |
    \oneVoice <g e'>8( <f f'>) f(\noBeam |
    g32 af bf16) af[( g f e]) |
    e8( f) c'( |
    bf32 c df16) \voiceFour c[( bf af g]) |
    \oneVoice <g e'>8( <f f'>) ef'-\slurShapeK (\noBeam |
    df16 c bf af g f |
    e8.) g16-\slurShapeL ( af f |
    
    \barNumberCheck 145
    g16 e c g' af f |
    g16 e c g' af f |
    g16 e c g' af f |
    g16 e c) bf'( af g |
    af16 bf c f, g e |
    f16 af bf af g\prall f |
    g16 e c) g'-\slurShapeM ( af f |
    g16 e c g' af f |
    
    \barNumberCheck 153
    g16 e c g' af f |
    g16 e c g' af f |
    g16 e c) bf'( af g |
    af16 bf c f, g e |
    f16 df' c bf af g |
    af16 c f af, g e' |
    <f, f'>4.->) |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4. * 48 |
    
    \barNumberCheck 49
    s4. * 6 |
    \voiceOne f'8( ef d) |
    s4. |
    
    \barNumberCheck 57
    s4. * 8 |
    
    \barNumberCheck 65
    f8( ef d) |
    s4. * 5 |
  }
  \repeat volta 2 {
    s4. * 2 |
    
    \barNumberCheck 73
    s4. * 32 |
    
    \barNumberCheck 105
    f'8-\slurShapeF ( ef d |
    \hideNoteHead c4) s8 |
    s4. * 6 |
    
    \barNumberCheck 113
    s4. * 8 |
    
    \barNumberCheck 121
    s4. * 2 |
    bf8( af g) |
    s4. * 5 |
    
    \barNumberCheck 129
    s4. * 4 |
    bf8( af g) |
    s4. * 3 |
    
    \barNumberCheck 137
    s4 e'8 |
    s4. * 3 |
    s4 e8 |
    s4. * 3 |
    
    \barNumberCheck 145
    s4. * 8 |
    
    \barNumberCheck 153
    s4. * 7 |
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    r16 \offsetPositions #'(0 . 2) f'( c f af, c |
    f,16 af c, f af, c |
    f,4.)( |
    bf4. |
    c4.) |
    r16 \offsetPositions #'(0 . 2) f'( c f af, c |
    f,16 af c, f af, c |
    f,4.)( |
    
    \barNumberCheck 9
    b4. |
    c,4.) |
    c''8 c c( |
    bf8) bf bf( |
    c8) c c( |
    bf8) bf bf( |
    c8) c( e, |
    f8) f( af |
    
    \barNumberCheck 17
    g8) g( b |
    c8 c,) c( |
    f8 f,) f-. |
    g4. |
    \offsetPositions #'(-1 . -1) g'16( f' d b g d' |
    c,4.) |
    \offsetPositions #'(-1 . -1) g'16( f' d b g d' |
    c,4.) |
    
    \barNumberCheck 25
    \offsetPositions #'(-1 . -1) g'16( f' d b g d' |
    c,4) \offsetPositions #'(0 . 3) ef8( |
    f8 g g, |
    c4.) |
    g'16( f' d b g d') |
    c,,4. |
    g''16( f' d b g d') |
    c,,4. |
    
    \barNumberCheck 33
    g''16( f' d b g d') |
    c,,4 ef'8( |
    f8 g) g,( |
    c,8 c') <c' ef>(\noBeam |
    <c f>-.) q-. q-. |
    <c ef>8-. q-. q( |
    <c d>8-.) b( g |
    c,8 c') <c ef>(\noBeam |
    
    \barNumberCheck 41
    <c f>-.) q-. q-. |
    <c ef>8-. q-. q( |
    <c d>8-.) b( g |
    c,8 c') c-. |
    f,,8( f') f-. |
    g,4 \clef treble f'''8( |
    \tag layout { ef8-\insideSlur\prallprall } \tag midi { ef8\prall } d c) |
    \clef bass g,,4 \clef treble f'''8( |
    
    \barNumberCheck 49
    \tag layout { ef8\prallprall } \tag midi { ef8\prall } d c) |
    \clef bass f,,,4 \clef treble f'''8( |
    \tag layout { ef8\prallprall } \tag midi { ef8\prall } d c) |
    \clef bass ef,,,4 \clef treble f'''8( |
    \tag layout { ef8-\insideSlur\prallprall } \tag midi { ef8\prall } d c) |
    \clef bass f,,,8( g af |
    g8 f g |
    c,4) \clef treble f'''8( |
    
    \barNumberCheck 57
    \tag layout { ef8\prallprall } \tag midi { ef8\prall } d c) |
    \clef bass g,,4 \clef treble f'''8( |
    \tag layout { ef8-\insideSlur\prallprall } \tag midi { ef8\prall } d c) |
    \clef bass f,,,4 \clef treble f'''8( |
    \tag layout { ef8\prallprall } \tag midi { ef8\prall } d c) |
    \clef bass ef,,,4 \clef treble f'''8( |
    % second beat, source has df
    \tag layout { ef8\prallprall } \tag midi { ef8\prall } d c) |
    \clef bass f,,,8( g af |
    
    \barNumberCheck 65
    g8 f g |
    c4)-\slurShapeC ( b8 |
    c4 b8 |
    c4 b8 |
    c8 f,) g-. |
    c,4.-> |
  }
  \repeat volta 2 {
    r16 c''( g c e, g |
    c,16 e g, c e, g |
    
    \barNumberCheck 73
    c,4.) |
    c''8-. c-. c-. |
    f,8. ef'!16( df c |
    bf8.)\noBeam \clef treble af'16( g f |
    c8.) bf'16( af g |
    f4. |
    \clef bass f,4. |
    bf8.) af'16( g f |
    
    \barNumberCheck 81
    ef8. df16 c bf |
    af8) af af |
    <df, af' bf> q q |
    <c ef af> q q |
    <df af' bf> q q |
    <c ef af> q q |
    <df af' bf> q q |
    ef4 \clef treble bf'''8( |
    
    \barNumberCheck 89
    c8 bf af) |
    \clef bass ef,,4 \clef treble bf'''8( |
    c8 bf af) |
    \clef bass df,,,4 \clef treble bf'''8( |
    c8 bf af) |
    \clef bass c,,,4. |
    c8_( bf af |
    df8 c bf |
    
    \barNumberCheck 97
    ef4 gf8 |
    f4 ef8 |
    df8 c bf |
    ef4.) |
    f4-\slurShapeH ( af8 |
    g!4 f8 |
    ef8 d c |
    f8 g af |
    
    \barNumberCheck 105
    g8 f g |
    c,4) c'8->~ |
    <c f>-. q-. q-. |
    <c e>8-. q-. q-. |
    <c df!>8-. <bf df>-. q-. |
    c,4-> c'8->~ |
    <c f>-. q-. q-. |
    <c e>8-. q-. q-. |
    
    \barNumberCheck 113
    <c df>8-. <bf df>-. q-. |
    c,4-> \clef treble bf'''8( |
    \tag layout { af8\prallprall } \tag midi { af8\prall } g f) |
    \clef bass c,,4 \clef treble bf'''8( |
    \tag layout { af8\prallprall } \tag midi { af8\prall } g f) |
    \clef bass bf,,,4 \clef treble bf'''8( |
    \tag layout { af8\prallprall } \tag midi { af8\prall } g f) |
    \clef bass af,,,4 \clef treble bf'''8( |
    
    \barNumberCheck 121
    \tag layout { af8\prallprall } \tag midi { af8\prall } g f) |
    \clef bass bf,,,8( c df |
    c8 bf c |
    f,4) \clef treble bf'''8( |
    \tag layout { af8\prallprall } \tag midi { af8\prall } g f) |
    \clef bass c,,4 \clef treble bf'''8( |
    \tag layout { af8\prallprall } \tag midi { af8\prall } g f) |
    \clef bass bf,,,4 \clef treble bf'''8( |
    
    \barNumberCheck 129
    \tag layout { af8\prallprall } \tag midi { af8\prall } g f) |
    \clef bass af,,,4 \clef treble bf'''8( |
    \tag layout { af8\prallprall } \tag midi { af8\prall } g f) |
    \clef bass bf,,,8( c df |
    c8 bf c |
    f,8) f f |
    <bf' df>8 q q |
    <af c>8 q q |
    
    \barNumberCheck 137
    <bf df e>8 q q |
    <af c>8 q q |
    <bf df>8 q q |
    <af c>8 q q |
    <bf df e>8 q q |
    <af c>8 q q |
    <bf df>8 q bf,-.\noBeam |
    c4 \clef treble c'''8-. |
    
    \barNumberCheck 145
    \clef bass c,,,4 \clef treble c'''8-. |
    \clef bass c,,,4 \clef treble c'''8-. |
    \clef bass c,,,4 \clef treble c'''8-. |
    \clef bass c,,,4 c8( |
    f8 bf, c |
    f,8) df'-. bf-. |
    c,4 \clef treble c''''8-. |
    \clef bass c,,,,4 \clef treble c''''8-. |
    
    \barNumberCheck 153
    \clef bass c,,,,4 \clef treble c''''8-. |
    \clef bass c,,,,4 \clef treble c''''8-. |
    \clef bass c,,,,4 c8( |
    f8 bf c |
    df8 bf) e-. |
    f8( bf,) c-. |
    f,4.-> |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\f |
    s4. * 7 |
    
    \barNumberCheck 9
    s4. * 2 |
    s4.\mf |
    s4. |
    s32 s16.\p s4 |
    s4. |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 17
    s4. |
    s4.\f |
    s4. * 2 |
    s4.\f |
    s4. * 3 |
    
    \barNumberCheck 25
    s4. * 4 |
    s4.\p |
    s4. * 3 |
    
    \barNumberCheck 33
    s4. * 3 |
    s4 s8\f |
    s4. * 3 |
    s4 s8\p |
    
    \barNumberCheck 41
    s4. * 3 |
    s4 s8\mf |
    s4. |
    s4 s8\p |
    s4. * 2 |
    
    \barNumberCheck 49
    s4. |
    s4.\cresc |
    s4. * 3 |
    s4.\mf |
    s4. |
    s8.\> s16\! s8\p |
    
    \barNumberCheck 57
    s4. * 3 |
    s4.\cresc |
    s4. * 3 |
    s4.\mf |
    
    \barNumberCheck 65
    s4. |
    s4.\cresc |
    s4. * 2 |
    s4.\f |
    s4. |
  }
  \repeat volta 2 {
    s4.\f |
    s4. |
    
    \barNumberCheck 73
    s4. * 2 |
    s8. s\p |
    s4.\cresc |
    s4. |
    s4.\f |
    s4. * 2 |
    
    \barNumberCheck 81
    s4. * 2 |
    s4.\p |
    s4.\cresc |
    s4. |
    s4.\f |
    s4. |
    s4 s8\p |
    
    \barNumberCheck 89
    s4. * 7 |
    s4\< s16 s\! |
    
    \barNumberCheck 97
    s4.\> |
    s8. s\! |
    s4. |
    s4\< s16 s\! |
    s4.\> |
    s8. s\! |
    s4. |
    s4\< s16 s\! |
    
    \barNumberCheck 105
    s4.\mf |
    s4 s8\mf |
    s4. * 3 |
    s4 s8\p |
    s4. * 2 |
    
    \barNumberCheck 113
    s4. |
    s4 s8\p |
    s4. * 3 |
    s4.\cresc |
    s4. * 2 |
    
    \barNumberCheck 121
    s4. |
    s4.\mf |
    s4. |
    s4\> s8\p |
    s4. * 3 |
    s4.\cresc |
    
    \barNumberCheck 129
    s4. * 3 |
    s4.\mf |
    s4. * 4 |
    
    \barNumberCheck 137
    s4. |
    s4 s8\p |
    s4.\cresc |
    s4. * 2 |
    s4.\f |
    s4. |
    s8. s\p |
    
    \barNumberCheck 145
    s4. |
    s4.\cresc |
    s4. |
    s4.\f |
    s4. * 2 |
    s8.\> s\p |
    s4. |
    
    \barNumberCheck 153
    s4.\cresc |
    s4. |
    s4.\f |
    s4. * 4 |
  }
}

pedal = {
  \repeat volta 2 {
    s4.\sustainOn |
    s4. |
    s4.\sustainOff |
    s4. * 2 |
    s4.\sustainOn |
    s4. |
    s4.\sustainOff |
    
    \barNumberCheck 9
    s4. * 2 |
    s8 s4\sustainOn |
    s4.\sustainOff |
    s8 s4\sustainOn |
    % source has sustainOff on the second beat
    s4.\sustainOff |
    s8 s4\sustainOn |
    s8\sustainOff s4\sustainOn |
    
    \barNumberCheck 17
    s8\sustainOff s4\sustainOn |
    s4.\sustainOff |
    s4. * 2 |
    s4.\sustainOn |
    s4.\sustainOff |
    s4.\sustainOn |
    s4.\sustainOff |
    
    \barNumberCheck 25
    s4.\sustainOn |
    s4.\sustainOff |
    s4. * 2 |
    s4.\sustainOn |
    s4.\sustainOff |
    s4.\sustainOn |
    s4.\sustainOff |
    
    \barNumberCheck 33
    s4.\sustainOn |
    s4.\sustainOff |
    s4. * 6 |
    
    \barNumberCheck 41
    s4. * 7 |
    s4\sustainOn s8\sustainOff |
    
    \barNumberCheck 49
    s4. |
    s4\sustainOn s8\sustainOff |
    s4. |
    s4\sustainOn s8\sustainOff |
    s4. * 4 |
    
    \barNumberCheck 57
    s4. |
    s4\sustainOn s8\sustainOff |
    s4. |
    s4\sustainOn s8\sustainOff |
    s4. |
    s4\sustainOn s8\sustainOff |
    s4. * 2 |
    
    \barNumberCheck 65
    s4. * 6 |
  }
  \repeat volta 2 {
    s4.\sustainOn |
    s4. |
    
    \barNumberCheck 73
    s4.\sustainOff |
    s4. * 7 |
    
    \barNumberCheck 81
    s4. * 2 |
    s8 s\sustainOn s\sustainOff |
    s8 s\sustainOn s\sustainOff |
    s8 s4\sustainOn |
    s4.\sustainOff |
    s4. |
    s4\sustainOn s8\sustainOff |
    
    \barNumberCheck 89
    s4. |
    s4\sustainOn s8\sustainOff |
    s4. |
    s4\sustainOn s8\sustainOff |
    s4. * 4 |
    
    \barNumberCheck 97
    s4. * 16 |
    
    \barNumberCheck 113
    s4. * 3 |
    s4\sustainOn s8\sustainOff |
    s4. |
    s4\sustainOn s8\sustainOff |
    s4. |
    s4\sustainOn s8\sustainOff |
    
    \barNumberCheck 121
    s4. * 5 |
    s4\sustainOn s8\sustainOff |
    s4. |
    s4\sustainOn s8\sustainOff |
    
    \barNumberCheck 129
    s4. |
    s4\sustainOn s8\sustainOff |
    s4. * 6 |
    
    \barNumberCheck 137
    s4. * 8 |
    
    \barNumberCheck 145
    s4\sustainOn s8\sustainOff |
    s4\sustainOn s8\sustainOff |
    s4\sustainOn s8\sustainOff |
    s4. * 3 |
    s4-\tweak Y-offset -1.5 \sustainOn s8\sustainOff |
    s4-\tweak Y-offset -1.5 \sustainOn s8\sustainOff |
    
    \barNumberCheck 153
    s4-\tweak Y-offset -1.5 \sustainOn s8\sustainOff |
    s4-\tweak Y-offset -1.5 \sustainOn s8\sustainOff |
    s4. * 5 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 69
    s4. * 64 |
    
    \barNumberCheck 65
    s4. * 4 |
    \set Score.tempoHideNote = ##t
    s8 \tempo 4. = 63 s \tempo 4. = 58 s |
    \tempo 4. = 54 
    s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 69
    s4. * 2 |
    
    \barNumberCheck 73
    s4. * 80 |
    
    \barNumberCheck 153
    s4. * 5 |
    \tag layout { s4. * 2 }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4. = 63 s \tempo 4. = 58 s |
          \tempo 4. = 54 
          s4. |
        }
        {
          \tempo 4. = 63 s8 \tempo 4. = 58 s \tempo 4. = 54 s |
          \tempo 4. = 50 
          s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4. * 5 \break
  s4. * 6 \break
  s4. * 5 \break
  s4. * 6 \break
  s4. * 6 \break
  s4. * 6 \pageBreak
  
  % page 2
  s4. * 6 \break
  s4. * 6 \break
  s4. * 6 \break
  s4. * 6 \break
  s4. * 6 \break
  s4. * 6 \pageBreak
  
  % page 3
  s4. * 7 \break
  s4. * 7 \break
  s4. * 7 \break
  s4. * 7 \break
  s4. * 7 \break
  s4. * 8 \pageBreak
  
  % page 4
  s4. * 8 \break
  s4. * 8 \break
  s4. * 8 \break
  s4. * 8 \break
  s4. * 7 \break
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
