%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in D major"
  opus = "K.45"
  source = "https://ks15.imslp.org/files/imglnks/usimg/e/eb/IMSLP626453-PMLP332555-Sonata_K._45_(as_L._265).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 0) (9.5 . -1) (9.5 . -1)) \etc
slurShapeB = \shape #'((0 . 0) (0 . -1) (12 . 8) (10 . -8)) \etc
slurShapeC = \shape #'((0 . 0) (0 . -2) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 2) (0.25 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . -2) (0 . -2) (0 . -2) (0 . -2))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 1))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . -2) (0 . -2) (0 . -2) (0 . -2))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 1))
                      ) \etc
slurShapeG = \shape #'((0 . 0) (0 . -2) (0 . 0) (0 . 0)) \etc
slurShapeH = \shape #'(
                        ((0 . -1) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                      ) \etc
slurShapeI = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.25 . 0)) \etc
slurShapeJ = \shape #'(
                        ((0.25 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (-0.4 . 0))
                      ) \etc
slurShapeK = \shape #'((0 . 0) (0 . 0) (0 . -1) (0 . -2)) \etc
slurShapeL = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -1) (0 . -2))
                      ) \etc
slurShapeM = \shape #'(
                        ((0 . 1.5) (0 . 0) (0 . -0.5) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeN = \shape #'(
                        ((0 . 0) (0 . 1) (0 . 1) (0 . 0))
                        ((0 . 0) (0 . 0) (11 . 4) (7.5 . -7))
                      ) \etc
slurShapeO = \shape #'((0 . 0) (0 . 0) (10 . 3) (7 . -7)) \etc
slurShapeP = \shape #'((0 . 0) (0 . 0) (7 . 6) (2 . -7)) \etc
slurShapeQ = \shape #'((0.25 . 0) (0 . -2) (5 . 3) (5.5 . -5)) \etc
slurShapeR = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.6 . 0) (0.4 . 0) (0.2 . 0) (0 . 0))
                      ) \etc
slurShapeS = \shape #'((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0)) \etc

tieShapeA = \shape #'((0 . 3) (0 . 3.3) (0.3 . 3.7) (0.6 . 1.75)) \etc

beamPositionsA = \once \override Beam.positions = #'(-2 . -1)

%
% Music
%

global = {
  \time 12/8
  \key d \major
}

rightHandUpper = \relative {
  \repeat volta 2 {
    \partial 8*11 fs''8( g  a a, g'  fs4. e) |
    r8 gs( a~  a as b~  b16 a g fs e d  cs b a g fs e) |
    r8 gs'( a~  a as b~  b16 a g fs e d  cs b a g fs e) |
    r8 a( d~  d cs4)  r8 a( <d fs>~  q \voiceOne e g) |
    \oneVoice r8 a,( d~  d cs4)  r8 a( <d fs>~  q \voiceOne e g) |
    r8 fs-\slurShapeA ( g \oneVoice a16 g fs e d cs  b a g fs e d  cs b a)
      r r8 |
    \voiceOne r8 fs''-\slurShapeB ( g \oneVoice a16 g fs e d cs  b a g fs e d
      cs b a) r r8 |
    r8 a'( d~  d e g,  fs)\noBeam a-\slurShapeD ( d~  d e g, |
    fs8)\noBeam a( d~  d e g,  fs) d'4-\slurShapeN (~  d16 cs b a gs d' |
    
    \barNumberCheck 9
    cs16 b a gs a e'  d cs b a b fs'  e d cs b cs gs'  fs e d cs d a' |
    gs16 fs e d cs b  cs e d cs b a  gs fs e) r r8  cs'16-\slurShapeO (
      e d cs b a |
    gs16 fs e) r r8  cs'16-\slurShapeP ( e d cs b a  gs! fs e d cs b)
      r8 r <c' c'>(~ |
    q8 <b b'>4~  q8 <a a'>4~  q8 <gs gs'>4) r8 r <c c'>8(~ |
    q8 <b b'>4~  q8 <a a'>4~  q8 <g! g'!>4~  q8 <f f'>4)~ |
    f'8 e16( d c b  c d e c b a  b c d b a gs a4) <c c'>8(~ |
    q8 <b b'>4~  q8 <a a'>4~  q8 <gs gs'>4) r8 r <c c'>8(~ |
    q8 <b b'>4~  q8 <a a'>4~  q8 <g! g'!>4~  q8 <f f'>4)~ |
    
    \barNumberCheck 17
    f'8 e16( d c b  c d e c b a  b c d b a gs  a8-.) cs-. e->(~ |
    e8 d b  cs a) e'->(~\noBeam  e b' d,  cs16 d e cs b a |
    b16 cs d b a gs  cs d e cs b a  b cs d b a gs  a) r r8 r |
    r16 a'( gs fs e d  cs fs e d cs b  a a' gs fs e d  cs fs e d cs b |
    a8)
  }
  \repeat volta 2 {
    <cs e>8-\slurShapeG ( <d f>  \voiceOne g4 f8 \oneVoice bf,-.)
      <cs e>8-\slurShapeG ( <d f>  \voiceOne g4 f8 |
    \stemDown a,8-.) <cs e>8-\slurShapeG ( <d f>  \voiceOne g4 f8 \oneVoice
      bf,-.) <cs e>8-\slurShapeH ( <d f>  \voiceOne g4 f8 |
    e4.) \oneVoice r4 r8  r8 a,16( b cs d  e fs g e a g |
    fs16 e d cs b a)  b'( a g fs e d  e d cs b a gs)  a'( g! fs e d cs |
    
    \barNumberCheck 25
    d16 cs b a g fs)  g'-\slurShapeI ( fs e d cs b  cs b a g fs e
      fs a g fs e d |
    cs16 d e fs g a  b cs d e fs g  a4)( g8  fs4 e8 |
    a4 g8  fs4 e8  fs16)( a g fs e d  cs b a g fs e |
    a4)( g8  fs4 e8  a4 g8 fs4 e8 |
    fs16)-\slurShapeQ _( a g fs e d  \clef bass cs d cs b a g  fs e d e fs g
      a8. g16 f e) |
    \clef treble r8 <f' f'>4(~  q8 <e e'> <fs fs'>  <g g'>4 <gs gs'>8~
      q8 <a a'>4 |
    <bf bf'>4.)~  bf'8 a16( g f e  f8 d) <f, f'>8(~\noBeam  q <e e'> <fs fs'> |
    <g g'>4 <gs gs'>8~  q <a a'>4  <bf bf'>4.)~  bf'8 a16( g fs e |
    
    \barNumberCheck 33
    f16 g a f e d  e f g e d cs  d8 a) d->(~\noBeam  d e g, |
    fs8 a) d->(~\noBeam  d e g  fs16 g a fs e d  e fs g e d cs |
    fs16 g a fs e d  e fs g e d cs  d fs e d cs b  a g fs e d cs |
    d16 fs e d cs b \clef bass a g fs e d cs)  d4. r4 r8 |
    r8
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    \partial 8*11 s4 s4. s2. |
    s1. * 2 |
    \voiceFour s2. s4. s8 cs''4 |
    s2. s4. s8 cs4 |
    d4. s s2. |
    d4. s s2. |
    s1. * 2 |
    
    \barNumberCheck 9
    s1. * 8 |
    
    \barNumberCheck 17
    s1. * 4 |
    s8
  }
  \repeat volta 2 {
    s4 e8 a, d  s4. e8 bf d |
    s4. e8 a, d  s4. e8 bf d |
    cs8 r r s4. s2. |
    s1. |
    
    \barNumberCheck 25
    s1. * 8 |
    
    \barNumberCheck 33
    s1. * 4 |
    s8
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
    \partial 8*11 s4 s4. s2. |
    s1. * 4 |
    s2. s4. \voiceThree r8 r16 g fs e |
    s2. s4. r8 r16 g fs e |
    s1. * 2 |
    
    \barNumberCheck 9
    s1. |
    s2. r8 r16 d' cs b s4. |
    r8 r16 d cs b s4.  s4. a8 f'4(~ |
    f4 e8~  e d4  c8 b d  a) f'4(~ |
    f4 e8~  e d4  c8 b cs \hideNoteHead d,4) s8 |
    s2. s4. a'8 f'4(~ |
    f4 e8~  e d4  c8 b d  a) f'4(~ |
    f4 e8~  e d4  c8 b cs \hideNoteHead d,4) s8 |
    
    \barNumberCheck 17
    s1. * 4 |
    s8
  } 
  \repeat volta 2 {
    s4 s4. s2. |
    s1. * 3 |
    
    \barNumberCheck 25
    s1. * 5 |
    r8 r bf'(~  bf4 a8~  a) r r  r4 r8 |
    s2. r8 r bf(~  bf4 a8~ |
    a8) s4 s4. s2. |
    
    \barNumberCheck 33
    s1. * 4 |
    s8
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    \partial 8*11 r8 r  r4 r8  r fs'( g  a a, g' |
    fs4. g e a, |
    d4. fs g a, |
    d4) fs8(  e a, g'  d4. a |
    d4) fs8(  e a, g'  d4. a |
    d,4.) \voiceTwo fs-\slurShapeR ( g a, |
    d4.)-\tieShapeA \repeatTie fs( g a, |
    \oneVoice d8.)-\slurShapeC ( e16 fs g  \beamPositionsA a b cs d e cs
      d,8.)( e16 fs g  \beamPositionsA a b cs d e cs |
    d,8.)-\slurShapeS ( e16 fs g  \beamPositionsA a b cs d e cs
      d cs b a gs fs e4.) |
    
    \barNumberCheck 9
    <e a>4.( <e b'> <e cs'> <e d'> |
    <e e'>4.) \voiceTwo <a e'>( e a |
    e4. a e) a4.-\slurShapeE ( |
    g4. f e \offsetPositions #'(-2 . -2) a)( |
    g4. f e d4) \oneVoice d'8( |
    e,4 gs8  a4 c,8  d4 e8) \voiceTwo a4.-\slurShapeF ( |
    g4. f e \offsetPositions #'(-2 . -2) a)( |
    g4. f e d4) \oneVoice d'8( |
    
    \barNumberCheck 17
    e,4 gs8  a4 c,8  d4 e8  a,8.)( b16 cs d |
    e16 fs gs a b gs  a8. b16 cs d \clef treble e fs gs a b gs  a4) cs,8_( |
    d4 e8 \clef bass a,4 cs8  d4 e8  a,16) a'( gs fs e d |
    cs4 d8  e4 e,8  a4 d,8  e4 e,8 |
    a8)
  }
  \repeat volta 2 {
    r8 r  r4 r8  g4. r4 r8 |
    a4. r4 r8  g4. r4 r8 |
    r8 \clef treble a'16( b cs d  e fs! g e a g  fs4. e |
    d4.) g( cs,) fs( |
    
    \barNumberCheck 25
    b,4.) e( a,) d( |
    a16)( b cs d e fs  g a b cs d e  fs8)-\slurShapeJ ( a, e'  d a cs |
    fs8 a, e'  d a cs  d16)( fs e d cs b  a g fs e d cs |
    fs8)( a, e'  d a cs  fs a, e'  d a cs |
    d16)( fs e d cs b \clef bass a b a g fs e  d4) r8 a4.-\slurShapeK _( |
    \voiceTwo d4.)-\slurShapeL ( c4.~  c8 bf4  a g8~ |
    \oneVoice g8 g' bf,  a4 cs8 \voiceTwo d4.)-\slurShapeM (~  d8 c4~ |
    c8 bf4  a \oneVoice g8~  g g' bf,  a4 cs8 |
    
    \barNumberCheck 33
    d4 f8  g4 a8  d,8.)( e16 fs g  a b cs d e cs |
    \clef treble d8.)( e16 fs g  a b cs d e cs  d4) fs,8(  g4 a8 |
    d,4 fs8  g4 a8  d,4) \clef bass g,8( a4 a,8 |
    d4) g,8(  a4) a8(  d,4.) r4 r8 |
    r8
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
    \partial 8*11 s4\p s4. s2. |
    s8 s4\< s4. s2.\f |
    s8 s4\p s4. s2. |
    s2. s\mf |
    s2.\p s8 s4\cresc s4. |
    s2.\f s4. s8. s8\> s16\! |
    s1.\p |
    s8 s4\cresc s4. s2. |
    s2. s8 s4\f\> s4 s16 s\! |
    
    \barNumberCheck 9
    s4.\p s\cresc s2. |
    s2.\f s4. s\p |
    s4. s\f s2. |
    s2. s4. s8 s4\p |
    s1.-\tweak Y-offset 1 \cresc |
    s2.\mf s4.\cresc s\f |
    s2. s4. s4 s8\p |
    s1.\cresc |
    
    \barNumberCheck 17
    s2.\mf s4.\cresc s\f |
    s1. * 3 |
    s8
  }
  \repeat volta 2 {
    \tag layout {
      s8\p\< s8\!  s4\> s8\!  s4\sf\< s8\!  s4\> s8\! |
      s4\sf\< s8\!  s4\> s8\!  s4\sf\< s8\!  s4\> s8\! |
      s8\sf s4\mf s4.  s8 s4\cresc s4. |
    }
    \tag midi {
      s8\p\< s8\!  s4\> s8\!  s8\f s\p\< s\!  s4\> s8\! |
      s8\f s\p\< s\!  s4\> s8\!  s8\f s\p\< s\!  s4\> s8\! |
      s8\f s4\mf s4.  s8 s4\cresc s4. |
    }
    s4. s\f s2. |
    
    \barNumberCheck 25
    s1. * 2 |
    s2.\p s\f |
    s2. s-\tweak Y-offset -1 \p |
    s1.\f |
    s1. |
    s2.  s4 s8\p s4. |
    s2.\cresc s\f |
    
    \barNumberCheck 33
    s2. s8\> s\! s\cresc s4. |
    s2. s\f |
    s1. * 2 |
    s8
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 108
    \partial 8*11 s4 s4. s2. |
    s1. * 16 |
    
    \barNumberCheck 17
    s1. * 3 |
    \set Score.tempoHideNote = ##t
    s2. s4. \tempo 4. = 96 s4 \tempo 4. = 88 s8 |
    \tempo 4. = 40
    s8
  }
  \repeat volta 2 {
    \tempo 4. = 108
    s4 s4. s2. |
    s1. * 3 |
    
    \barNumberCheck 25
    s1. * 8 |
    
    \barNumberCheck 33
    s1. * 3 |
    \tag layout { s1. | s8 }
    \tag midi {
      \alternative {
        {
          s4. \tempo 4. = 96 s4 \tempo 4. = 88 s8 s2. |
          s8
        }
        {
          s4. \tempo 4. = 92 s4 \tempo 4. = 76 s8 \tempo 4. = 60 s2. |
          s8
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  \partial 8*11 s4 s4. s2. s1. \break
  s1. * 2 \break
  s1. * 2 \break
  s1. * 2 \break
  s1. * 2 \break
  s1. * 2 \pageBreak
  
  % page 2
  s1. * 3 \break
  s1. * 2 \break
  s1. * 2 \break
  s1. * 2 s8 \break
  s4 s4. s2. s1. \break
  s1. * 2 \pageBreak
  
  % page 3
  s1. * 2 \break
  s1. * 2 \break
  s1. * 2 \break
  s1. * 2 \break
  s1. * 2 \break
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
