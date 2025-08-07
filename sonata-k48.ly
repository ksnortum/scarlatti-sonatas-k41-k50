%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in C minor"
  opus = "K.48"
  source = "https://s9.imslp.org/files/imglnks/usimg/5/5f/IMSLP626456-PMLP332592-Sonata_K._48_(as_L._157).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (2.25 . 0) (2.25 . 0))
                        ((0 . 0) (0 . 0) (2.5 . 0) (2.5 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (-0.5 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (2.5 . 0) (2.5 . 0))
                        ((0.25 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (-0.5 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 3/8
  \key c \minor
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    c''16( g ef c g''8-.)\noBeam |
    af4( g8) |
    af,16( c d f ef b |
    c8.) b16( c d |
    ef8-.) f-. g-. |
    af16( c, b g' c, f |
    g16 d f ef d c) |
    \acciaccatura { d8 } c16( b) f'( ef d c) |
    
    \barNumberCheck 9
    \acciaccatura { d8 } c16( b) f'( ef d c) |
    \acciaccatura { d8 } c16( b) g'( f ef d) |
    d16( ef) c'( bf af g |
    af16 g f ef d c) |
    c16( d) bf'( af g f |
    g16 ef f d ef c |
    d8-.) bf'-. <f af>-. |
    <ef g>8-. <d f>-. <c ef>-. |
    
    \barNumberCheck 17
    \clef bass bf,,8-.->\noBeam \clef treble bf'''-. <f af>-. |
    <ef g>8-. <d f>-. <c ef>-. |
    \clef bass bf,,8-.->\noBeam \clef treble bf'''-. <f af>-. |
    <ef g>8-. <d f>-. <c ef>-. |
    \clef bass bf,,8-. c-. d-. |
    ef8-. g,-. af-. |
    bf8-. c-. d-. |
    ef8-. g,-. af-. |
    
    \barNumberCheck 25
    bf8-. c-. d-. |
    ef8-. g,-. af-. |
    bf8-.->\noBeam \clef treble bf'''-. <f af>-. |
    <ef g>8-. <d f>-. <ef fs>-. |
    <d g>8-. c-. bf-. |
    a( ef'-.) g,-. |
    fs8-. d'-. c-. |
    bf8-. a-. g-. |
    
    \barNumberCheck 33
    \clef bass d,,8-.->\noBeam \clef treble d'''-. c-. |
    bf8-. a-. g-. |
    \clef bass d,,8-.->\noBeam \clef treble d'''-. c-. |
    bf8-. a-. g-. |
    \clef bass d,,8-. fs-. d-. |
    g8-. bf-. g-. |
    \clef treble ef'''8-. g-. ef-. |
    \clef bass f,,,8-. a-. f-. |
    
    \barNumberCheck 41
    \clef treble d'''8-. f-. d-. |
    \clef bass ef,,,8-. g-. ef-. |
    \clef treble c'''8-. ef-. c-. |
    \clef bass d,,,8-. fs d-. |
    g8-.->\noBeam \clef treble g'''-. f!-. |
    ef8-. d-. fs->( |
    <bf, g'>8-.) a-. g-. |
    \tuplet 3/2 { a16( bf c } <g bf>8-.) <fs a>-. |
    
    \barNumberCheck 49
    g16( g' fs g fs g |
    fs16 g fs g fs g|
    fs16 g fs g) r8 |
    \tuplet 3/2 { a,16( bf c } <g bf>8-.) <fs a>-. |
    g,16( g' fs g fs g |
    fs16 g fs g fs g|
    fs16 g fs g) r8 |
    \tuplet 3/2 { a,16( bf c } <g bf>8-.) <fs a>-. |
    
    \barNumberCheck 57
    g8-.\noBeam fs''-. g-. |
    \grace { f!32( } ef8)(\trill d) r |
    r8 fs,-. g-. |
    \grace { f!32( } ef8)(\trill d) r |
    \clef bass r8 fs,-. g-. |
    \tuplet 3/2 { a16( bf c } <g bf>8-.) <fs a>-. |
    g4.-> \clef treble |
  }
  \repeat volta 2 {
    d''16( b g d) \tuplet 3/2 { d'[( ef f]) } |
    
    \barNumberCheck 65
    \grace { ef16( } \afterGrace 15/16 ef4)(\trill { d32[ ef] } d8-.) |
    d16( b g d) \tuplet 3/2 { d'[( ef f]) } |
    \grace { ef16( } \afterGrace 15/16 ef4)(\trill { d32[ ef] } d8-.) |
    d16( b g d) \tuplet 3/2 { d'[( ef f]) } |
    \grace { ef16( } \afterGrace 15/16 ef4)(\trill { d32[ ef] } d8-.) |
    g,16( d' f ef d c) |
    \acciaccatura { d8 } c16( b) f'( ef d c) |
    \acciaccatura { d8 } c16( b) f'( ef d c) |
    
    \barNumberCheck 73
    \acciaccatura { d8 } c16( b) bf'!( af g f) |
    \acciaccatura { g8 } f16( e) bf'( af g f) |
    \acciaccatura { g8 } f16( e) bf'( af g f) |
    \acciaccatura { g8 } f16( e) c'( bf af g |
    <f af>8-.) <e g>-. <f af>-. |
    % first beat, c does not have a staccato in the source
    \clef bass c,,-.->\noBeam \clef treble c'''-. <g bf>-. |
    <f af>8-. <e g>-. <f af>-. |
    \clef bass c,,-.->\noBeam \clef treble c'''-. <g bf>-. |
    
    \barNumberCheck 81
    <f af>8-. <e g>-. <f af>-. |
    \clef bass \stemUp c,,8-. d-. e-. |
    f8-. af,-. bf-. |
    c8-. d-. e-. |
    f8-. af,-. bf-. |
    c8-. d-. e-. |
    f8-. af,-. bf-. |
    bf8-. c-. d-. |
    
    \barNumberCheck 89
    \stemNeutral ef8-. f-. g-. |
    af,8-. bf-. c-. |
    d8-. ef-. f-. |
    g,8-.->\noBeam \clef treble g'''-. <d f>-. |
    <c ef>8-. <b d>-. <c ef>-. |
    \clef bass g,,8-.->\noBeam \clef treble g'''-. <d f>-.
    <c ef>8-. <b d>-. <c ef>-. |
    \clef bass g,,8-.->\noBeam \clef treble g'''-. <d f>-.
    
    \barNumberCheck 97
    <c ef>8-. <b d>-. <c ef>-. |
    \clef bass g,,8-. b-. g-. |
    c8-. ef-. c-. |
    f,8-. af-. f-. |
    bf8-. d-. bf-. |
    ef,8-. g-. ef-. |
    af8-. c-. af-. |
    d,8-. f-. d-. |
    
    \barNumberCheck 105
    g8-. b-. g-. |
    c,8\noBeam \clef treble c''''-. bf-. |
    af8-. g-. b->( |
    <ef, c'>8-.) d-. c-. |
    \tuplet 3/2 { d16( ef f } <c ef>8-.) <b d>-. |
    c16( c' b c b c |
    b16 c b c b c |
    b16 c b c) r8 |
    
    \barNumberCheck 113
    \tupletOff \tuplet 3/2 { d,16( ef f } <c ef>8-.) <b d>-. |
    c,16( c' b c b c |
    b16 c b c b c |
    b16 c b c) r8 |
    \tuplet 3/2 { d,16( ef f } <c ef>8-.) <b d>-. |
    c8->\noBeam b''-. c-. |
    \grace { bf!32( } af8)(\trill g) r |
    r8 b,-. c-. |
    
    \barNumberCheck 121
    \grace { bf!32( } af8)(\trill g) r |
    r8 b,-. c-. |
    \tuplet 3/2 { d16( ef f } <c ef>8-.) <b d>-. |
    c4.-> |
  }
}

leftHand = \relative {
  \global
  \clef bass 
  \repeat volta 2 {
    R4. |
    c'16( g ef c g''8-.)\noBeam |
    \clef treble af8-. f-. g-. |
    c16-. c,( d f ef b |
    c16 ef d f ef g |
    f8-.) g-. af-. |
    g8-.-> af-. af-. |
    g8-.-> af-. af-. |
    
    \barNumberCheck 9
    g8-.-> af-. af-. |
    g8-. a-. b-. |
    c,8-. d-. ef-. |
    f8-. g-. af-. |
    bf,!8-. c-. d-. |
    ef8-. d-. c-. |
    bf16-\slurShapeA ( d c ef d f |
    ef16 g d f c ef |
    
    \barNumberCheck 17
    bf16 d c ef d f |
    ef16 g d f c ef |
    bf16 d c ef d f |
    ef16 g d f c ef |
    \beamEighthNotes.38
    \tuplet 3/2 { bf16 d f } \tupletOff \tuplet 3/2 { bf, d f  bf, d f } |
    \tuplet 3/2 { 
      bf,16 ef g  bf, ef g  bf, ef g |
      bf,16 d f  bf, d f  bf, d f |
      bf,16 ef g  bf, ef g  bf, ef g |
      
      \barNumberCheck 25
      bf,16 d f  bf, d f  bf, d f |
      bf,16 ef g  bf, ef g  bf, ef g |
    }
    \revertBeaming
    bf,16) d( c ef d f |
    ef16 g d f c ef |
    bf16 g' a, fs' g, g') |
    \clef bass c,,16-\slurShapeB ( c' d, c' ef, c' |
    d,16 d' e, d' fs, d' |
    g,16 d' f,! d' ef,! c' |
    
    \barNumberCheck 33
    d,16 d' fs, d' d, d' |
    g,16 d' f,! d' ef, c' |
    d,16 d' fs, d' d, d' |
    g,16 d' f,! d' ef, c' |
    d,16 d' fs, d' d, d' |
    g,16 d' bf d g, d' |
    c,16 c' ef, c' c, c' |
    f,16 c' a c f, c' |
    
    \barNumberCheck 41
    bf16 d bf d bf d |
    ef,16 d' g, d' ef, d' |
    a16 c a c a c |
    d,16 d' fs, d' d, d' |
    g,16 d' bf d g, d' |
    c16 g' bf, g' a, fs' |
    g,16 g' a, fs' bf, d |
    c8 d-.) d,-. |
    
    \barNumberCheck 49
    g4 \clef treble <bf' d>8->( |
    <c ef>8) <bf d>-. <a c>-. |
    <g bf>8-. <f a>-. <ef g>-. |
    \clef bass c8( d-.) d,-. |
    g8( a) <bf d>-. |
    <c ef>8-. <bf d>-. <a c>-. |
    <g bf>8-. <f a>-. <ef g>-. |
    c8( d) d,-. |
    
    \barNumberCheck 57
    g'16( bf a c bf d |
    c16 ef d8-.) d,-. |
    g,16( bf a c bf d |
    c16 ef d8-.) d,-. |
    g16( bf a c bf d |
    c8 d-.) d,-. |
    g4.-> |
  }
  \repeat volta 2 {
    R4. |
    
    \barNumberCheck 65
    \offsetPositions #'(0 . 2.5) c'16( af f c g8-.)\noBeam |
    g'4. |
    \offsetPositions #'(0 . 2.5) c16( af f c g8-.)\noBeam |
    g'4. |
    \offsetPositions #'(0 . 2.5) c16( af f c g8-.)\noBeam |
    \clef treble g''8-.-> af-. af-. |
    g8-.-> af-. af-. |
    g8-.-> af-. af-. |
    
    \barNumberCheck 73
    g8-. <g bf!>-. <g c>-. |
    <g bf df>8-. q-. <af c>-. |
    <g bf df>8-. q-. <af c>-. |
    <g bf df>8-.\noBeam
    << 
      { \voiceFour c,8( e | } 
      \new Voice { \voiceOne c'4 | } 
    >>
    \oneVoice f,16)-\slurShapeC ( c' e, c' f, c' |
    c,16 c' e, c' c, c' |
    f,16 c' e, c' f, c' |
    c,16 c' e, c' c, c' |
    
    \barNumberCheck 81
    f,16 c' e, c' f, c' |
    \beamEighthNotes.38
    \tupletOn \tuplet 3/2 { c,16)-\slurShapeD _( e g } \tupletOff 
      \tuplet 3/2 { c, e g  c, e g } |
    \tuplet 3/2 { 
      c,16 f af  c, f af  c, f af |
      c,16 e g  c, e g  c, e g |
      c,16 f af  c, f af  c, f af |
      c,16 e g  c, e g  c, e g |
      c,16 f af  c, f af  c, f af |
      bf,16 f' af  bf, f' af  bf, f' af |
      
      \barNumberCheck 89
      bf,16 ef g  bf, ef g  bf, ef g |
      af,16 c g'  af, c g'  af, c g' |
      af,16 c f  af, c f  af, c f |
      \clef bass g,16 d' g  b, d g  g, d' g |
      c,16 ef g  b, d g  c, ef g |
      g,16 d' g  b, d g  g, d' g |
      c,16 ef g  b, d g  c, ef g |
      g,16 d' g  b, d g  g, d' g |
      
      \barNumberCheck 97
      c,16 ef g  b, d g  c, ef g |
      g,16 d' g  b, d g  g, d' g |
      \clef treble c,16 ef g  c, ef g  c, ef g |
      f16 af c  f, af c  f, af c |
      f,16 bf d  f, bf d  f, bf d |
      ef,16 g d'  ef, g d'  ef, g d' |
      ef, af c  ef, af c  ef, af c |
      d,16 f c'  d, f c'  d, f c' |
      
      \barNumberCheck 105
      \stemUp g16 b d  g, b d  g, b d |
    }
    \revertBeaming
    c,16)( c' ef, c' c, c' |
    f,16 c' ef, c' d, b' |
    c,16 c' d, b' ef, g |
    f8 g) g,-. |
    c4-> \stemNeutral <c' ef>8( |
    <d f>8) <c ef>-. <b d>-. |
    <c ef>8-. <bf! d>-. <af c>-. |
    
    \barNumberCheck 113
    f8( g-.) g,-. |
    \clef bass c,4-> <c' ef>8-.( |
    <d f>8-.) <c ef>-. <b d>-. |
    <c ef>8-. <bf! d>-. <af c>-. |
    f8( g-.) g,-. |
    c'16( ef d f ef g |
    f16 af g8-.) g,-. |
    c,16( ef d f ef g |
    
    \barNumberCheck 121
    f16 af g8-.) g,-. |
    c16( ef d f ef g |
    f8 g-.) g,-. |
    c,4.-> |
  }
}

dynamics = {
  \override Hairpin.after-line-breaking = ##f
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\f |
    s4. * 6 |
    s8 s4\p |
    
    \barNumberCheck 9
    s4.\cresc |
    s4. |
    s4.\f |
    s4\> s16 s\! |
    s4.\f |
    s4. * 3 |
    
    \barNumberCheck 17
    s8 s4\p |
    s4. |
    s8 s4\f |
    s4. |
    s8\f s4\p |
    s4. |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 25
    s4. * 2 |
    s4.\f |
    s4. * 3 |
    s8 s4-\tweak Y-offset 0 \p |
    s4. |
    
    \barNumberCheck 33
    s8 s4\cresc |
    s4. * 3 |
    s4.-\tweak X-offset 1.5 -\tweak extra-offset #' (-1.5 . -4) \f |
    s4. * 2 |
    s4.\p |
    
    \barNumberCheck 41
    s4.\f |
    s4.\p |
    s4.\f |
    s4.\p |
    s4.\f |
    s4. * 3 |
    
    \barNumberCheck 49
    s4.-\tweak Y-offset 0 \f |
    s4. * 3 |
    s4\mf s8\< 
    s4.\! |
    s4. * 2 |
    
    \barNumberCheck 57
    s4.-\tweak Y-offset -2 \f |
    s4. |
    s16 s\p s4 |
    s4. |
    s4.\f |
    s4. * 2 |
  }
  \repeat volta 2 {
    s4.\f |
    
    \barNumberCheck 65
    s4. |
    s4.\p |
    s4. |
    s4.\p |
    s4. |
    s8.\f\> s\p |
    s4.\cresc |
    s4. |
    
    \barNumberCheck 73
    s4. * 3 |
    s8 s4\f |
    s4. * 4 |
    
    \barNumberCheck 81
    s4. |
    f8\f s4\p |
    s4. |
    s4.\cresc |
    s4. * 4 |
    
    \barNumberCheck 89
    s4. * 3 |
    s4.\f |
    s4. |
    s8 s4\p |
    s4. |
    s4.\f |
    
    \barNumberCheck 97
    s4. |
    s8\f s4\p |
    s4. * 3 |
    s4.\cresc |
    s4. * 2 |
    
    \barNumberCheck 105
    s4. |
    s16 s\f s4 |
    s4. * 6 |
    
    \barNumberCheck 113
    s4. |
    s4.\mf |
    s4. * 3 |
    s4.\f |
    s4. |
    s4.-\tweak Y-offset -1.5 \p |
    
    \barNumberCheck 121
    s4. |
    s4.-\tweak extra-offset #'(0 . -1.5) \f |
    s4. * 2 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Presto" 4. = 84
    s4. * 56
    
    \barNumberCheck 57
    s4. * 5 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 76 s8 \tempo 4. = 69 s \tempo 4. = 63 s |
    \tempo 4. = 58
    s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 84
    s4. |
    
    \barNumberCheck 65
    s4. * 56 |
    
    \barNumberCheck 121
    s4. * 2 |
    \tag layout { s4. * 2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 76 s8 \tempo 4. = 69 s \tempo 4. = 63 s |
          \tempo 4. = 58
          s4. |
        }
        {
          \tempo 4. = 72 s8 \tempo 4. = 60 s \tempo 4. = 54 s |
          \tempo 4. = 40
          s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4. * 6 \break
  s4. * 6 \break
  s4. * 6 \break
  s4. * 5 \break
  s4. * 5 \break
  s4. * 5 \pageBreak
  
  % page 2
  s4. * 5 \break
  s4. * 5 \break
  s4. * 5 \break
  s4. * 5 \break
  s4. * 5 \break
  s4. * 5 \pageBreak
  
  % page 3
  s4. * 5 \break
  \grace { s16 } s4. * 5 \break
  \grace { s8 } s4. * 5 \break
  s4. * 5 \break
  s4. * 5 \break
  s4. * 5 \pageBreak
  
  % page 4
  s4. * 5 \break
  s4. * 5 \break
  s4. * 5 \break
  s4. * 5 \break
  s4. * 5 \break
  \grace { s32 }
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
