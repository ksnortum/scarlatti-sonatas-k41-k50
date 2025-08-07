%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in G minor"
  opus = "K.43"
  source = "https://s9.imslp.org/files/imglnks/usimg/3/3d/IMSLP626452-PMLP332531-Sonata_K._43_(as_L._40).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 1) (0 . 1) (0 . 0)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (-0.25 . 1.5))
                        ((0 . 0) (0 . 0) (0 . 1.5) (0 . 2))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0.5) (0 . 0.5) (0 . 0.5) (0 . 0.5))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0.25) (0 . 0.5) (0 . 0.5) (0 . 0.5))
                        ((0 . 1) (0 . 0.5) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'((0.25 . 0) (0 . 0) (0 . 0) (0 . -1)) \etc
slurShapeF = \shape #'((0 . -1) (0 . 0) (0 . 0) (-0.25 . 0)) \etc
slurShapeG = \shape #'((0 . -2) (0 . 1) (0 . 1) (0 . -1)) \etc
slurShapeH = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.25 . 0)) \etc
slurShapeI = \shape #'((0.25 . 0) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeJ = \shape #'(
                        ((0 . 0) (0 . 0) (2 . 0) (2 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeK = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (-0.25 . 0))
                      ) \etc
slurShapeL = \shape #'(
                        ((0 . 2.5) (0 . 2.5) (0 . 2.5) (0 . 2.75))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc

rotateHairpinA = \once \override Hairpin.rotation = #'(10 0 0)

bracketShortenPairA = \override TupletBracket.shorten-pair = #'(0.25 . 0.25)
bracketShortenPairOff = \revert TupletBracket.shorten-pair

%
% Music
%

global = {
  \time 12/8
  \key g \minor
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    \partial 8 r32 d'' e fs |
    << { s4. a-> s a-> } \\ { g8( ef! d  c bf) a-.  g'( ef d  c bf) a-. } >> |
    << { s4. a'-> } \\ { g8( ef d  c[ bf) a-.] } >> \appoggiatura { a16 } bf4.
      g'8( f! ef |
    d8 c bf  bf a g  d4) d8-.  g'( f ef |
    d8 c bf  bf a g  d4.) bf''8(^\aTempo g d |
    ef4.\prall a8 c, a  bf4.)\prall \slurUp d8( g, d |
    e4.\prall c'8 a fs  g4.) bf'8( g d |
    f4 ef8  a c, a  c4 bf8) d8( g, d |
    f4 e8  c' a fs  g4.) r8 a16( bf c d |
    
    \barNumberCheck 9
    ef8 d c  c-\insideSlur \prall bf a bf4.)~ bf8 a16( bf c d |
    ef8 d c  c-\insideSlur \prall bf a bf4.)~ bf8 c16( d ef! f! |
    g8 f ef  ef\prall d c  d4.)~ d8 ef16( f g a |
    bf8 a g  g-\insideSlur \prall f ef  d4.)~ d8( e16 f g a32 bf |
    c8 a f  e f g  gs4 a8)  g( a bf |
    a8 f d  cs d e  e4 f8)  a4.-\slurShapeC (~ |
    a8 bf-.) g-. cs,4.->(~  cs8 a'-.) f-. d4.(~ |
    d8 bf'-.) g-. cs,4.->(~  cs8 a'-.) f d4.->~ |
    
    \barNumberCheck 17
    d8 <e g>-. <d f>-.  <cs e>-. <b d>-. <cs e>-.  f( cs d a'4.-\insideSlur
      ->~ |
    a8 bf-.) g-. cs,4.->(~  cs8 a'-.) f-. d4.-\slurShapeD (~ |
    d8 bf'-.) g-. cs,4.->(~  cs8 a'-.) f d4.->~ |
    d8 <e g>-. <d f>  e( d) cs-.  d4. a'8( d, a |
    b4. g'8 e cs  d4.) a8( f d |
    bf'8 g e  a d, cs  d4.) r4 \parenthesize r8 |
  }
  \repeat volta 2 {
    \time 6/8
    d16(\f\< e fs g a bf32 c)\! d4.-\slurShapeG \(~ |
    \time 12/8
    d16\< e fs g a bf\! c4.~  c bf8 a g |
    
    \barNumberCheck 25
    f8 ef d \grace { ef16( } \afterGrace 7/8 ef4.)\trill { d16[( ef] } d4.)\)
      f8( ef d |
    c8 bf a  bf a g  f4) f8-. f'( ef d |
    \set subdivideBeams = ##t
    c8 bf a  bf a g  f4.) r8 \tuplet 3/2 8 { g16(\< a bf  c d e\! } |
    f8 ef! d)  c(\prall b c)  \tag layout { b4.\prallprall } 
      \tag midi { b4.\prall } c8(\prall b c |
    d8 ef f)  ef(\prall d ef  d4.)~ d8\< \tuplet 3/2 8 { a16( b c  d e fs\! } |
    g8 f! e)  d(\prall cs d)  \tag layout { cs4.\prallprall }
      \tag midi { cs4.\prall } d8(\prall cs d |
    \set subdivideBeams = ##f
    e8 f g)  f(\prall e f  e4.)~ e8\< cs16-\slurShapeK ( d e f32 g |
    \time 9/8
    a4\f\> g8 fs4.)~\! fs8\< g16( a bf c\! |
    
    \barNumberCheck 33
    \time 12/8
    bf4 a8  g f ef!  d c bf  a bf c |
    % first beat, source ends slur on the a
    bf8 a g) d'4.->(~  d8 ef-.) c-. fs,4.->(~ |
    fs8 d'-.) bf-. \offsetPositions #'(1 . 0) g4.->(~  g8 ef'-.) c-.
      fs,4.->-\slurShapeL (~ |
    fs8 d'-.) bf-. g4.~  g8 <a c>-. <g bf>-.  <fs a>-. <e g>-. <fs a>-. |
    bf8_( a) g-. d'4.->(~  d8 ef-.) c-. fs,4.->(~ |
    fs8 d'-.) bf-. \offsetPositions #'(2 . 0) g4.->(~  g8 ef'-.) c-.
      fs,4.->(~ |
    fs8 d'-.) bf-. g4.->~  g8 <a c>-. <g bf>-.  a_( g) fs-. |
    \set subdivideBeams = ##t
    g8( \tuplet 3/2 8 { a16 bf c  d e fs } g4.)~  g8 bf( a
    << 
      % fourth beat, source has e
      { \voiceFour g8 f!) ef?-. | d( c bf) } % second measure is 41
      \new Voice { \voiceOne s4 fs'8-. | g4 s8 } 
    >>
    \oneVoice <a, c>8( <g bf>) <fs a>-.  g-. bf( a 
    << 
      { \voiceFour g8 f!) ef-. | d( c bf) } 
      \new Voice { \voiceOne s4 fs'8-. | g4 s8 } 
    >>
    \oneVoice <a, c>8( <g bf>) <fs a>-.  g4.-> r4 r8 |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    \partial 8 r8 |
    g'4.~ g4 fs8-.  g4.~ g4 fs8-. |
    g4.~ g4 fs8-.  g4. g8( f! ef |
    d8 c bf  bf a g  d4) d8-.  g'( f ef |
    d8 c bf  bf a g  d4.) <bf g'>( |
    <c g' a>4. <d a'> <g, g'>) <bf g'>( |
    <c g' a>4. <d a'> <g, g'>) <bf g'>( |
    <c g' a>4. <d a'> <g, g'>) <bf g'>( |
    <c g' a>4. <d a'>) \tuplet 8/6 { r16 \rotateHairpinA g\(^\< a bf c d e
      fs\! } g4.~ |
    
    \barNumberCheck 9
    <c, g'>4._( <d fs>)\) \tuplet 8/6 { r16 \rotateHairpinA g,-\slurShapeA
      \(^\< a bf c d e fs\! } g4.~ |
    <c, g'>4._( <d fs>)\) \tuplet 8/6 { r16 \rotateHairpinA g,-\slurShapeA
      (^\< a bf c d e fs\! } g4.~ |
    <ef g>4. <f a>) \clef treble \tupletDown \once \bracketShortenPairA
      \tuplet 8/6 { r16 \rotateHairpinA bf,-\slurShapeB \(^\< c d ef f g a\! }
      bf4.^~ |
    <ef, bf'>4._( <f a>)\) \once \bracketShortenPairA \tuplet 8/6 { r16
      \rotateHairpinA bf,(^\< c d e f g a\! } bf4. |
    <a c>4. <g bf> <f a>) <g bf>( |
    <f a>4. <e g>) \clef bass d,,-> a'''8-. f-. d-. |
    g,,4.-> g''8-. e-. cs-.  f,,4.-> a''8-. f-. d-. |
    g,,4.-> g''8-. e-. cs-.  f,,4.-> a''8-. f-. d-. |
    
    \barNumberCheck 17
    g,,4.( a d,)  a'''8-. f-. d-. |
    g,,4.-> g''8-. e-. cs-.  f,,4.-> a''8-. f-. d-. |
    g,,4.-> g''8-. e-. cs-.  f,,4.-> a''8-. f-. d-. |
    g,,4.( a d,) <f' d'>( |
    <g d' e>4. <a e'> d,) <f a>( |
    <g, g'>4. <a a'> <d, d'>) r4 \parenthesize r8 |
  }
  \repeat volta 2 {
    \time 6/8
    d'4.-\slurShapeF (~ d16_\< e fs g a bf32 c\! |
    \time 12/8
    \clef treble d4.)-\slurShapeE (~ d16 e fs g a bf  c8 bf a  g f ef |
    
    \barNumberCheck 25
    d c bf \clef bass c a f  bf,4.) f''8( ef d |
    c8 bf a  bf a g f4) f8-. f'-\slurShapeH ( ef d |
    \set subdivideBeams = ##t
    c8 bf a  bf a g \rotateHairpinA f8)-\slurShapeI (^\< \tuplet 3/2 8 { g16
      a bf  c d e\! } f4.)~ |
    <g, f'>4. <g c ef> <g d' f> <g c ef> |
    <g b d f>4. <g c ef>  \rotateHairpinA g8(^\< \tuplet 3/2 8 { a16 b c
      d e fs\! } g4.)~ |
    <a, g'>4. <a d f> <a e' g> <a d f> |
    <a cs e g>4. <a d f>  \rotateHairpinA a8-\slurShapeJ (^\< \tuplet 3/2 8 {
      b16 cs d  e f g\! } a4 g8 |
    \time 9/8
    \clef treble fs8 a e  d8\< \bracketShortenPairA \tuplet 3/2 8 { e16 fs g
      a bf c\! } \bracketShortenPairOff d4.) |
    
    \barNumberCheck 33
    \time 12/8
    g,8( bf f  ef! d c \clef bass bf a g  fs e d |
    g,4.) d''8-. bf-. g-.  c,,4.-> c''8-. a-. fs-. |
    bf,,4.-> d''8-. bf g-.  c,,4.-> c''8-. a-. fs-. |
    bf,,4.-> d''8-. bf g-.  c,,4.( d |
    g4.) d''8-. bf-. g-.  c,,4.-> c''8-. a-. fs-. |
    bf,,4.-> d''8-. bf g-.  c,,4.-> c''8-. a-. fs-. |
    bf,,4.-> d''8-. bf g-.  c,,4.( d |
    g4.)(~ g8 \bracketShortenPairA \tuplet 3/2 8 { a16 bf c  d e fs }
      \bracketShortenPairOff g8) g'( f!  ef! d) c-. |
    
    \barNumberCheck 41
    bf8( a g)  c,4-> d8-.  g,8-. g'( f!  ef d) c-. |
    bf8( a g)  c,4-> d8-.  g4.-> r4 r8 |
  }
}

dynamics = {
  \override TextScript.Y-offset = -0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \partial 8 s32 s16.\< |
    s1.\f |
    s2. s4. s\mf |
    s2. s4. s\p |
    s4. s^\rit s s\p |
    s1. |
    s2. s4. s\mf |
    s1. |
    s2. s4. s8 s8.-\tweak Y-offset 1 \< s16\! |
    
    \barNumberCheck 9
    s4.\f\> s\p s4. s8 s8.\< s16\! |
    s4.\f\> s\p s4. s8 s8.\< s16\! |
    s4.\f\> s\p s4. s8 s8.\< s16\! |
    s4.\f\> s\p s4. s8 s8.\< s16\! |
    s4.\f\> s\p s4\> s8\! s4. |
    s2. s4.-\tweak Y-offset 1 \> s-\tweak Y-offset 0.5 \f |
    s1. * 2 |
    
    \barNumberCheck 17
    s2. s4.\> s\p |
    s1. * 2 |
    s2.\mf s4. s\p |
    s2. s4. s\mf |
    s1. |
  }
  \repeat volta 2 {
    \time 6/8
    s2. |
    \time 12/8
    s2. s4. s\p |
    
    \barNumberCheck 25
    s4. s\> s\! s\mf |
    \override DynamicLineSpanner.Y-offset = -6
    s4. s\> s\! s\p |
    s1. |
    s4.\f\> s\p s2. |
    s1. |
    s4.\f\> s\p s2. |
    s1. |
    \revert DynamicLineSpanner.Y-offset
    \time 9/8
    s2. s4. |
    
    \barNumberCheck 33
    \time 12/8
    s4.\f\> s\p s2. |
    s4. s\f s2. |
    s1. * 2 |
    s4.\> s\p s2. |
    s1. |
    s2. s\mf |
    s1.\f |
    
    \barNumberCheck 41
    s1. |
    s4. s-\tweak Y-offset -2 ^\pocoStent s2. |
  }
}

tempi = {
  \repeat volta 2 {
    \once \override Score.MetronomeMark.X-offset = 6
    \tempo "Allegro assai" 4. = 112
    \partial 8 s8 |
    s1. * 3 |
    \set Score.tempoHideNote = ##t
    s4. \tempo 4. = 100 s \tempo 4. = 88 s \tempo 4. = 112 s |
    s1. * 4 |
    
    \barNumberCheck 9
    s1. * 8 |
    
    \barNumberCheck 17
    s1. * 5 |
    s4. \tempo 4. = 100 s \tempo 4. = 88 s \tempo 4. = 112 s |
  }
  \repeat volta 2 {
    \time 6/8
    s2. |
    \time 12/8 
    s1. |
    
    \barNumberCheck 25
    s1. * 7 |
    \time 9/8
    s2. s4. |
    
    \barNumberCheck 33
    \time 12/8
    s1. * 8 |
    
    \barNumberCheck 41
    s1. |
    \tag layout { s1. | }
    \tag midi {
      \alternative {
        {
          s4. \tempo 4. = 100 s \tempo 4. = 88 s \tempo 4. = 112 s |
        }
        {
          \tempo 4. = 100 s4. \tempo 4. = 88 s \tempo 4. = 60 s2. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  \partial 8 s8 s1. * 3 \break
  s1. * 5 \break
  s1. * 3 \break
  s1. * 3 \break
  s1. * 4 \break
  s1. * 4 \pageBreak
  
  % page 2
  \time 6/8 s2. \time 12/8 s1. * 2 \break
  s1. * 3 \break
  s1. * 3 \break
  \time 9/8 s2. s4. \time 12/8 s1. * 3 \break
  s1. * 4 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 9)
         (padding . 1))
  } <<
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
