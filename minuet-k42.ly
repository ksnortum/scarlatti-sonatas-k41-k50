%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Minuetto in B♭ major"
  opus = "K.42"
  source = "https://ks15.imslp.org/files/imglnks/usimg/3/3d/IMSLP626449-PMLP332520-Sonata_K._42_(as_L._S36).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . -2) (0 . 0.5) (0 . 0.5) (0 . -2)) \etc
slurShapeB = \shape #'((0 . -1) (0 . 0) (0 . 0) (0 . -1)) \etc
slurShapeC = \shape #'((0 . -2) (0 . 0) (1 . 1) (0 . -1)) \etc
slurShapeD = \shape #'((0 . -0.5) (0 . 0) (0 . 0) (0 . -0.5)) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0.25) (0 . 0) (0 . 0) (0 . 2))
                      ) \etc

%
% Music
%

global = {
  \time 3/4
  \key bf \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    f''4-- bf,-\slurShapeA \( \grace { a16( } \afterGrace 7/8 a4)-\insideSlur
      \trill { g16[ a] } |
    bf4\) bf'-- \grace { g16( } \afterGrace 7/8 g4)(\trill { a16[ g] } |
    f4) bf-- \grace { ef,16( } \afterGrace 7/8 ef4)(\trill { f16[ ef] } |
    d4) bf'-- \grace { c,16( } \afterGrace 7/8 c4)(\trill { d16[ c] } |
    bf4) \grace { g'16( } \afterGrace 7/8 g4)-\slurShapeB (\trill { a16[ g] }
      f4) |
    bf,4-- \grace { g'16( } \afterGrace 7/8 g4)(\trill { a16[ g] } f4) |
    bf,4 \grace { c16[( d] } ef4)( d4) |
    \acciaccatura { d8 } c8( bf c d ef c |
    
    \barNumberCheck 9
    f4) bf,-\slurShapeA \( \grace { a16( } \afterGrace 7/8 a4)-\insideSlur
      \trill { g16[ a] } |
    bf4\) bf'-- \grace { g16( } \afterGrace 7/8 g4)(\trill { a16[ g] } |
    f4) bf-- \grace { ef,16( } \afterGrace 7/8 ef4)(\trill { f16[ ef] } |
    d4) bf'-- \grace { c,16( } \afterGrace 7/8 c4)(\trill { d16[ c] } |
    bf4) \grace { g'16( } \afterGrace 7/8 g4)-\slurShapeC (\trill { a16[ g] }
      f4) |
    e8( d c4) bf-- |
    a8( f' g4) e-- |
    <a, c f>2. |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    c4-- f-- \grace { d16( } \afterGrace 7/8 { \accidentalOverTrill
      d4)(\trill^\trillNatural } { e16[ d] } |
    c4--) f-- \grace{ bf,16( } \afterGrace 7/8 bf4)( { c16[ bf] } |
    a4) f'-- \grace {g,16( } \afterGrace 7/8 g4)-\slurShapeD (\trill
      { a16[ g] } |
    f8 g a bf c d |
    ef4 f,) d'-- |
    \grace { c16[( d] } \offsetPositions #'(0 . 2) ef4)( f,) d'-- |
    ef8( d c g'f ef |
    d8 c bf c d ef |
    
    \barNumberCheck 25
    f4) bf-- \grace { g16( } \afterGrace 7/8 g4)(\trill { a16[ g] } |
    f4) bf-- ef,-- |
    \acciaccatura { ef16 } d4 c8( bf c a |
    \tag layout { bf2.)\prallprall } \tag midi { bf2.)\prall } |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    bf,4-- bf'( c |
    d2) ef4( |
    d2) c4( |
    bf2) ef4( |
    d4) ef( d) |
    r4 ef( d) |
    r4 c( bf) |
    f4( f, f' |
    
    \barNumberCheck 9
    d2)( c4 |
    bf2) ef4-\slurShapeE ( |
    d2 c4 |
    bf2 a4 |
    g4) \strictSpacingOn g'8( a bf g \strictSpacingOff |
    c4) c,8( d e c |
    f8 a, bf4) c-- |
    <f, f'>2. |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    <f' a>2 bf4( |
    a2) g4( |
    f2) e4( |
    f4  ef!8 d c bf |
    a2) bf4-- |
    a2 bf4-- |
    a2 <f' a>4( |
    bf4) bf,-- c-- |
    
    \barNumberCheck 25
    d2 ef4( |
    d2) c4( |
    bf4) ef( f) |
    <bf, d f>2. |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \override Hairpin.after-line-breaking = ##f
  \repeat volta 2 {
    s2.\p |
    s2 s4\> |
    s2\! s4\> |
    s2\! s4\> |
    s4\! \tag layout { s2\mf } \tag midi { s2\mp } |
    s4\p \tag layout { s2-\tweak Y-offset 0.5 \mf } \tag midi { s2\mp } |
    s4\p s2\mf |
    s2\p\< s8 s\! |
    
    \barNumberCheck 9
    \tag layout { s2.\mf } \tag midi { s2\mf s4\mp } |
    s4 s\p s\> |
    s2\! s4\> |
    s2\! s4\> |
    s4\! \tag layout { s2\mf } \tag midi { s4\mp s\mf } |
    s2. * 3 |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    s2\p s4\> |
    s2\! s4\> |
    s2\! s4\> <>\! |
    s2\< s8 s\! |
    s4\> s\! s\p\< |
    \tag layout { s2\> } \tag midi { s2\mf\> } s4\p |
    s2. |
    s2\< s8 s\! |
    
    \barNumberCheck 25
    s2\mf s4\> |
    s2\! s4\> |
    s2.\! |
    s2. |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Moderato" 4 = 138
    s2. * 16 |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    s2. * 8 |
    
    \barNumberCheck 25
    s2. * 2 |
    \tag layout { s2. * 2 }
    \tag midi {
      \alternative {
        { s2. * 2 }
        {
          s4 \tempo 4 = 120 s \tempo 4 = 108 s |
          s2. |
        }
      }
    }
  }
}

forceBreaks = {
  s2. * 5 \break |
  s2. * 5 \break |
  s2. * 6 \break |
  s2. * 6 \break |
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
    \new Staff = "lower" \with { \clef bass } \leftHand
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
