%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Fuga in D minor"
  opus = "K.41"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/f/fa/IMSLP914021-PMLP332508-E912734_66-71-Scarlatti-Roseingrave-Vol2-grayscale.pdf"
}

%
% Positions and shapes
%

tieShapeA = \shape #'((0.5 . 0) (0 . 0) (0 . 0) (-0.5 . 0)) \etc
tieShapeB = \shape #'((0.5 . 0.5) (0 . 0.5) (0 . 0.5) (0 . 0.5)) \etc

moveNoteA = \once \override NoteColumn.force-hshift = 0.75
moveRestA = \tweak Rest.Y-offset 0.7 \etc

stemLengthA = \once \override Stem.length = 4

%
% Music
%

global = {
  \time 4/4
  \key d \minor
}

rightHandUpper = \relative {
  s1 * 4 |
  \voiceOne r8 e'' a4~  a8 gs16 a b8 gs |
  a4. s8 s2 |
  s1 * 2 |
  
  \barNumberCheck 9
  r8 a, d4~  d8 cs16 d  e8 cs |
  d4. \oneVoice c!8  bf!8 a g4~ |
  g4 f e2 |
  d8 e f g  \voiceOne a f e d |
  r8 e a4~  a8 gs16 a  b8 gs |
  a4 s2. |
  s1 |
  s4 a4~  a8 g e'4~ |
  
  \barNumberCheck 17
  e4 d4~  d8 cs16 d e8 cs |
  d4 g~  g8 f16 g a8 g |
  f8 e d4~  d8 cs16 d e8 cs |
  d4. c!8  bf a g4~ |
  g4 f e2 |
  \oneVoice r8 a\noBeam bf a  g f16 g  a8 g |
  f8 e16 f g2 f4 |
  e8 f g a  \voiceOne bf c d e |
  
  \barNumberCheck 25
  f2 c |
  \oneVoice a8 f f' g16 a  bf8 a g f |
  e4 \voiceOne f2 e8 d |
  c4 f2 e4~ |
  e4 d2 cs4 |
  d2 a |
  f8 d d' e16 f  g8 f e d |
  cs4 d4-\tieShapeA \parenthesize ~ d c?8 bf |
  
  \barNumberCheck 33
  a4. b16 c  d8 c d4~ |
  d4 c b2 |
  a'2 e |
  c8 a a' g  f e d4~ |
  d4 c b2 |
  r8 e\noBeam f e  d cs16 d  e8 d |
  cs4 d2 cs4 |
  d8 e f g a2~ |
  
  \barNumberCheck 41
  a8 g f4~  f8 e d4~ |
  d8 c bf4~  bf8 a16 g e'4~ |
  e8 a, d4~  d8 cs16 d  e8 cs |
  d4. c!8 bf2 |
  a4. g16 f  e4 a~ |
  a8 g16 a d4~  d8 cs16 d  g4~ |
  g8 fs16 g a8 g  fs e d4~ |
  d8 c16 d ef8 d  c bf c4~ |
  
  \barNumberCheck 49
  c8 bf16 c \stemDown d8 c \stemUp g'2 |
  d2 bf8 g g'8 a16 bf |
  \oneVoice c8 bf a g  \voiceOne fs4 g~ |
  g4 fs g ef8 d |
  c4 c~  c8 bf16 c  d8 c |
  b!4 c~  c8 b16 a b4 |
  c'2 g |
  ef8 c c' bf  a g f ef |
  
  \barNumberCheck 57
  bf'2 f |
  d8 bf bf' a  g f e d |
  a'2 e |
  r4 d2 cs4 |
  d8 e f4~  f8 e16 d e4 |
  f8 g a2 gs4 |
  a8 b c2 b4~ |
  b8 a16 gs a2 gs4 |
  
  \barNumberCheck 65
  a8 f e4 e2~ |
  e4 e2 d4~ |
  d4 c b2 |
  r8 e a4~  a8 gs16 a  b8 a |
  g!2~ g8 f16 g  a8 g |
  f8 e d4~  d8 cs16 d  e8 d |
  cs2 d8 a d4~ |
  d8 cs16 d  e8 cs  d4 f,8 g |
  
  \barNumberCheck 73
  a2~ a8 a d c! |
  r8 d\noBeam g4~  g8 f16 e d4~ |
  d4 c2 bf4~ |
  bf4 a b c4~ |
  c8 bf16 a  bf4 cs d~ |
  d8 c!16 b  c8 a bf2 |
  a2 f''4\rest g,~ |
  g8 fs16 g  a8 g  fs4 g~ |
  
  \barNumberCheck 81
  g4 f!~  f8 e d4~ |
  d4 cs d4. cs16 d |
  e8 d16 e f4~  f8 ef16 d ef4 |
  fs4 g4~  g8 fs16 e fs4 |
  gs4 a~  a8 g16 fs g4 |
  f4 f e4. d16 c |
  b4 b  r8 e\noBeam f e |
  d2. c4~ |
  
  \barNumberCheck 89
  c8 b a2 e'4~ |
  e8 d16 e a2 g4~ |
  g4 f e2 |
  d8 cs d2 c4~ |
  c4 bf~  bf8 a g4~ |
  g8 f16 e a2 g4~ |
  g8 f16 g  a8 g  f e f4 |
  e8\noBeam a'\noBeam bf a  g f16 g  a8 g |
  
  \barNumberCheck 97
  f8 e d c!  e4 e |
  d8 cs d2 cs4 |
  d8 e f g  a4. <e g>8 |
  \oneVoice f8 g  a g16 f  e8 d e cs |
  \voiceOne d2 cs8 d e cs |
  <d f>8 <e g> <f a> <e g>16 <d f>  <cs e>8 <d f> <e g> <cs e> |
  <f a>8 <e g> <d f> <c! e>  d4 g~ |
  g8 f16 e
  << 
    { d2 cs4 | d4 } % second measure 105 
    \new Voice { s4 \voiceThree a4. g8~ | g8 fs16 g } 
  >>
  a4~  a8 d, g4~ |
  g8 fs4 e8~  e d4 cs8 |
  d1 |
  \bar "|."
}

rightHandLower = \relative {
  d''2 a |
  f8 d d' e16 f  g8 f e d |
  cs4 d2 cs4 |
  d2 r8 d\noBeam c! b |
  \voiceFour c4. c8 b2 |
  a4 s8 \oneVoice g'!8  f e d4~ |
  d4 c b2 |
  \oneVoice a2 r8 g!\noBeam f e |
  
  \barNumberCheck 9
  \voiceFour f4. f8 e2 |
  d4 s2. |
  s1 |
  s2 r8 d\noBeam c! b |
  c4. c8 b2 |
  a4 \oneVoice a8 b16 c  d8 c b a |
  r8 e'\noBeam f e  d c16 d  e8 d |
  c8 d \voiceFour a[ f']  e4 f8 e |
  
  \barNumberCheck 17
  f8 g a bf  e,4 a |
  bf2 a~ |
  a8 g  f g16 f e2 |
  d4 s2. |
  cs4 d2 cs4 |
  s1 * 2 |
  s2 g'8 a bf c16 bf |
  
  \barNumberCheck 25
  a4 r r g |
  s1 |
  s2 d'8 c bf4~ |
  bf8 a16 g f4 g2 |
  f2 e |
  f8 e d4~  d8 cs16 d  e8 cs |
  d4 s2. |
  s2 bf'8 a g4~ |
  
  \barNumberCheck 33
  g8 f16 e f4 r g8 f |
  gs4 a2 gs4 |
  a2 gs8 a b4 |
  r4 a2~ a8 g!16 f |
  e8 gs a2 gs4 |
  a2 bf |
  r8 a\noBeam g f e2 |
  f8 g a4~  a8 b cs d |
  
  \barNumberCheck 41
  e4 d8 c  bf4. a8 |
  g4. f8  e4 f8 e |
  f4. g16 f e2 |
  f4. e8  d e16 f g4~ |
  g8 f16 e d2 cs4 |
  d4 bf'8 a  g4 e'8 d |
  cs4 a2 a4 |
  bf4 r r a8 g |
  
  \barNumberCheck 49
  a4 s \voiceThree d4. c8 |
  bf8 a16 g a4 s \voiceFour g'8 f! |
  s2 r8 d\noBeam c bf |
  a2 \moveRestA d8\rest \stemUp d \stemDown g,4~ |
  g8 fs16 g  a8 g fs2 |
  r8 g\noBeam f! c  ef d16 c d4 |
  ef'8 d c4~  c8 b16 c  d8 b |
  g4 r c8 bf a c |
  
  \barNumberCheck 57
  d8 c bf4~  bf8 a16 bf  c8 a |
  s4 d8 c  bf a g bf |
  << 
    { \voiceThree cs8 b } 
    \new Voice { \voiceFour a4 } 
  >> 
  \voiceFour a4~  a8 gs16 a  b8 gs |
  cs8 a4 g!8  f e16 d e4 |
  f8 g a4  a8 g g4 |
  a4. b8  c b16 a b4 |
  c4. d8  e d16 c d4 |
  c4. d8 e4. d8 |
  
  \barNumberCheck 65
  c4. a8~  a gs16 a  b8 gs |
  a4. g8 f2 |
  e8 gs a2 gs4 |
  a4 f'8 e d2~ |
  d8 cs16 d  e8 d cs2 |
  r8 a\noBeam bf a g2~ |
  g8 f16 g a8 g  f4. e16 d |
  e2 d8 e d4~ |
  
  \barNumberCheck 73
  d8 cs16 d  e8 cs d2 |
  bf'2 a4. g16 f |
  e2 d |
  c4 r8 f~  f ef16 d  ef8 c |
  d4. g8~  g f!16 e  f8 d |
  e4. a8~  a4 s |
  c'4\rest \voiceThree d,~  d8 cs16 d  \voiceFour e8 d |
  cs2 r8 d\noBeam cs g |
  
  \barNumberCheck 81
  bf8 a16 g a4 gs2 |
  a2 a8 g!16 a bf4~ |
  bf4 a g4. c8~ |
  c8 bf16 a  bf8 g  a4. d8~ |
  d8 c16 b  c8 a  b4. e8~ |
  e4 d4~  d8 c16 b a4~ |
  a4 gs a a~ |
  a8 gs16 fs gs4  a r |
  
  \barNumberCheck 89
  ds,2 e4 gs |
  a4 f'8 e  d cs16 d  e8 d |
  \voiceThree cs4 d2 cs4 |
  \voiceFour f,8 e d4 e2 |
  d4. d8 cs2 |
  d4 f8 e  d cs16 d  e8 d |
  cs4. b16 cs  d8 cs d4 |
  cs8 r r d' e d  cs b16 cs |
  
  \barNumberCheck 97
  d8 a bf a  \voiceThree \moveNoteA d4 cs |
  \voiceFour f,8 e d4 e2 |
  f8 g \voiceFour d'4-\tieShapeB ~  d8 cs16 d  \voiceFour e8 cs |
  s1 |
  \voiceFour r8 a4 g16 f  e8 f g e |
  a2 a |
  a2 bf8 a g bf |
  a4. g8  f e16 d e4 |
  
  \barNumberCheck 105
  d4. c8 bf4. a16 g |
  a4 g fs e |
  <fs a>1 |
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  R1 * 2 |
  \clef treble r8 a'\noBeam bf a  g f16 g a8 g |
  f8 e d e  f4 g |
  a2 e |
  c8 a a' b16 c  d8 c b a |
  \voiceThree gs4 a2 gs4 |
  s1 |
  
  \barNumberCheck 9
  s1 * 2 |
  \clef bass cs,4 d2 cs4 |
  d2 s |
  s1 * 2 |
  gs,4 a2 gs4 |
  s1 |
  
  \barNumberCheck 17
  s1 * 5 |
  d'2. c!4~ |
  c4. bf8  a bf c d |
  s1 |
  
  \barNumberCheck 25
  r8 c f4~  f8 e 16 d  e8 c |
  s4 \clef treble f'8 e  d c bf d |
  c8 bf a \voiceUp bf16 c s2 |
  s1 * 3 |
  s4 \staffDown \clef treble \oneVoice d8 c  bf a g bf |
  a8 g \voiceThree f \voiceUp g16 a s2 |
  
  \barNumberCheck 33
  s1 * 4 |
  \voiceDown \clef bass gs,8 s2.. |
  s1 * 3 |
  
  \barNumberCheck 41
  s1 * 2 |
  d'2 a |
  s1 |
  cs,4 s2. |
  s1 * 3 |
  
  \barNumberCheck 49
  s2 \clef treble \voiceUp bf''8 a g4 |
  g8 fs16 e fs4 s2 |
  
  %%%
  \staffDown ef'8 d c bf  \voiceThree a4 r |
  s2 \voiceUp g4 \voiceDown \clef bass ef~ |
  ef2 d |
  s1 |
  g,4 c8 d  ef d4 g8 |
  c,4. d16 ef f2 |
  
  \barNumberCheck 57
  f4 d~  d8 c4 f8 |
  f4 s2. |
  s2 cs8 b4 e8 |
  e4 s2. |
  a,4. b8 c!4. bf8 |
  c4. d8 e4. d8 |
  e4. f8 g4. f8 |
  \clef treble s4 a8 b  c b16 a b4 |
  
  \barNumberCheck 65
  a4. d,8 \clef bass c8 b4. |
  a4 \oneVoice a8 b16 c  d8 c b a |
  \voiceThree gs8 s2.. |
  s4 a b d, |
  e4 g a2~ |
  a4 d e g, |
  a2 s |
  s1 |
  
  \barNumberCheck 73
  s1 * 5 |
  s2. \voiceUp g'4~ |
  g4 f g2 |
  s1 |
  
  \barNumberCheck 81
  s2 \voiceDown d4. e8 |
  f8 e16 d e4 d2 |
  bf4 c d s |
  s1 * 4 |
  d4. e8  f e16 d e8 e |
  
  \barNumberCheck 89
  a,4. b8  c b16 a b4 |
  a2 s |
  \voiceUp r8 a'\noBeam bf a  g f16 g  a8 g |
  \voiceDown r8 \voiceTwo a,\noBeam bf a  g f16 g  a8 g |
  fs8 e16 fs  g8 f \voiceThree g4. a8 |
  bf8 a16 g a4 s2 |
  s2 a4. gs8 |
  a8 s2.. |
  
  \barNumberCheck 97
  s2 \voiceUp g'8 f16 g  a8 g |
  \voiceDown r8 a,\noBeam bf a  g f16 g  a8 g |
  f8 e \staffUp \voiceTwo a'4 \stemLengthA a s |
  \staffDown \clef treble \oneVoice d2 a |
  f4 d s2 |
  s1 * 2 |
  s4 \clef bass \voiceThree bf a2 |
  
  \barNumberCheck 105
  d,2 d |
  d2 a |
  d1 |
}

leftHandLower = \relative {
  s1 * 6 |
  \voiceTwo r8 e'\noBeam f e  d c16 d  e8 d |
  \oneVoice c8 b a b c4 cs |
  
  \barNumberCheck 9
  \clef bass d2 a |
  f8 d  d' e16 f  g8 f e d |
  \voiceTwo r8 a bf a  g f16 g  a8 g |
  f8 e d e  f4 gs? |
  a2 e |
  c8 a a' g  f e d4~ |
  d4 c b2 |
  \oneVoice a8 b c d  c4 cs |
  
  \barNumberCheck 17
  d8 e f g  a,4 a'~ |
  a8 g16 a  bf8 g  cs4. b16 cs |
  d2 a |
  f8 d d' e16 f  g8 f e d |
  r8 a\noBeam bf a  g f16 g  a8 g |
  \voiceTwo f4 d e a |
  d,4 e  f8 g a bf |
  c8 d e f \oneVoice r2 |
  
  \barNumberCheck 25
  \voiceTwo a,4. bf8 c2 |
  f,4 r r2 |
  r4 \clef treble f'8 g16 a  bf8 a g f |
  \clef bass e8 c d c  bf a16 bf  c8 bf |
  a8 g16 a  bf8 a  g f16 g  a8 g |
  f4. g8 a4 a, |
  d4 s2. |
  s4 \clef treble d'8 e16 f  \oneVoice g8 f e d |
  
  \barNumberCheck 33
  cs8 a d4~  d8 e16 f  g8 f |
  e8 d16 e  f8 d  e c16 d  e8 d |
  c8 b c d  e fs gs e |
  \clef bass a,4. b16 c  d8 c b a |
  \voiceTwo r8 e\noBeam f e  \oneVoice d c16 d  e8 d |
  c8 a a'2 g!4 |
  r8 a\noBeam bf a  g f16 g  a8 g |
  f8 e d e  f g a b |
  
  \barNumberCheck 41
  cs4 d8 e16 f  g4. f8 |
  e4. d8  cs4. b16 cs |
  \voiceTwo d,2 a |
  \oneVoice f8 d  d' e16 f  g8 f e d |
  \voiceTwo r8 a\noBeam bf a \oneVoice g f16 g  a8 g |
  f8 d d'4  e4. f16 g |
  a4. b16 cs  \clef treble d8 e fs e16 fs |
  g4. fs16 g  a8 g fs e |
  
  \barNumberCheck 49
  fs4. e16 fs  g8 f ef4 |
  \clef bass \oneVoice d4 r8 d,  g,4 r |
  \clef treble s2 \voiceTwo r8 d''\noBeam ef d |
  \clef bass \oneVoice c8 bf16 c  d8 c \voiceTwo bf4 g |
  a4 c r fs, |
  g4 af g4. f8 |
  ef4 af g2 |
  r2 f4. g16 a |
  
  \barNumberCheck 57
  bf8 c d, ef f2 |
  \oneVoice bf4. c16 d  e!4 r |
  a,8 b cs d e,2 |
  a4 bf a4. g8 |
  \voiceTwo f8 e d4 c2 |
  a'8 g f4 e2 |
  c'8 b a4 g2 |
  \clef treble e'4 f e2 |
  
  \barNumberCheck 65
  a,2 \clef bass e |
  c8 a s2. |
  r8 e'\noBeam f e  \oneVoice d c16 d  e8 d |
  c8 a \voiceTwo a4 b d, |
  e4 g a cs |
  d4 d e g, |
  a2 \oneVoice d' |
  a2 f4 d |
  
  \barNumberCheck 73
  a2 f8 d  d'8 e16 f |
  g8 f e d  cs a' bf a |
  g8 f16 g  a8 g  fs e16 fs  g8 f |
  e8 d16 e f4  g, g' |
  fs4 g a, a' |
  gs4 a4  d8 cs16 d  e8 d |
  cs8 b16 cs  d8 c  bf a g4 |
  a4. b16 cs  d4 ef |
  
  \barNumberCheck 81
  d4. c8 \voiceTwo b2 |
  a4. g8  f e d4 |
  g4 a8 f  b g \oneVoice c,4 |
  d4 d' cs d |
  e, e' ds e |
  \clef treble a8 gs16 a  b8 a  gs e f e |
  \clef bass d8 c16 d  e8 d  cs?4 d8 c |
  \voiceTwo b2 a4. g8 |
  
  \barNumberCheck 89
  fs2 e4. d8 |
  cs4 d8 c \oneVoice bf2 |
  a4 a a a |
  a4 s2. |
  s2 \voiceTwo e' |
  d4. c8 \oneVoice bf2 |
  a2 \voiceTwo a |
  a2 \oneVoice a |
  
  \barNumberCheck 97
  a2 a |
  \voiceTwo a2 a |
  a4 \voiceThree d8 c16 bf a2 |
  s1 |
  \oneVoice s2 \clef bass a' |
  f4 d a2 |
  f8 d d' e16 f  g8 f e d |
  cs8 a' \voiceTwo bf,4 a2 |
  
  \barNumberCheck 105
  d,2 d |
  d2 d |
  d1 |
}

leftHand = {
  \global
  \clef bass
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

tempi = {
  \tempo "Andante moderato" 4 = 76
  s1 * 104
  
  \barNumberCheck 105
  s1 |
  \set Score.tempoHideNote = ##t
  \tempo 4 = 69 s4 \tempo 4 = 63 s \tempo 4 = 58 s \tempo 4 = 52 s |
  s1 |
}

forceBreaks = {
  % page 1
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \pageBreak
  
  % page 2
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 4 \break
  s1 * 3 \pageBreak
  
  % page 3
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 4 \break
  s1 * 4 \pageBreak
  
  % page 4
  s1 * 4 \break
  s1 * 4 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \pageBreak
  
  % page 5
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 4 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff <<
    \new Staff = "upper" \rightHand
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
    \new Staff = "upper" << \rightHand \tempi >>
    \new Staff = "lower" << \leftHand \tempi >>
  >>
  \midi {}
}
