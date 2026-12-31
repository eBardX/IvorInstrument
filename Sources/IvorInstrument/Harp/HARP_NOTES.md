# Harp Notes

*Last updated 2026-12-27.*

What Ivor knows about the pedal harp, and where each piece comes from. Add to it as more comes to
light.

Most of the pedaling rules are drawn from Chapter 4 ("Pedals and Chromaticism: Thinking Like a
Harpist," pp. 21–29) of Yolanda Kondonassis, *The Composer's Guide to Writing Well for the Modern
Harp* (2019). The book writes for composers; these notes restate its advice as rules Ivor can check,
compute or show, and keep the rest as guidance. Page numbers point back to the chapter.

The [registers](#registers) are drawn from the harpist Danielle Kuntz's article ["Understanding the
Range of the Pedal Harp: A Composer's
Guide"](https://daniellekuntz.com/understanding-the-range-of-the-pedal-harp-a-composers-guide/)
(August 29, 2025; read December 27, 2026).

What the strings are made of comes from two string charts, both also read December 27, 2026: Camac's
["String Chart for Pedal Harps, Gauges
2022"](https://www.camac-harps.com/wp-content/uploads/2022/11/cordage-pedal-eng-2022.pdf), and The
Harp Connection's charts for pedal harps of
[47](https://www.harpconnection.com/PDF%20String%20Charts/String%20Chart%20Pedal%2047.pdf),
[46](https://www.harpconnection.com/PDF%20String%20Charts/String%20Chart%20Pedal%2046.pdf),
[44](https://www.harpconnection.com/PDF%20String%20Charts/String%20Chart%20Pedal%2044.pdf) and
[40](https://www.harpconnection.com/PDF%20String%20Charts/String%20Chart%20Pedal%2040.pdf) strings,
which cover Lyon & Healy, Salvi, Venus and Aoyama models.

Each rule says where it comes from:

- **(book)**: from Kondonassis's text.
- **(Kuntz)**: from Kuntz's article.
- **(charts)**: from the string charts.
- **A linked name**: from that source, read December 27, 2026.
- **(Ivor)**: how Ivor applies it, or a decision of Ivor's own.
- **(estimate)**: a number with no source, to be replaced when a better one turns up.

The thresholds are in `HarpPedalRules`, in this package. The checks (`Work.harpPedalIssues`) and the
pedaler (`Work.pedalHarpPart`) are in IvorModel.

## The instrument

- **Seven pedals, one per letter.** Each pedal sets every string of its letter, in every
  octave, to flat, natural or sharp (double action). The pedal sits in one of three
  slots: **flat is up, natural is in the middle, sharp is down** (p. 26).
- **Two feet** (p. 23):

  | Left foot | Right foot |
  |---|---|
  | D C B | E F G A |

  The order runs from the outside in on the left and from the inside out on the right,
  so **B and E are the two pedals nearest the middle.** This matters for crossing over
  (see [Exceptions](#exceptions)).
- **Bass wire strings** (p. 23). The lowest strings are wound wire and ring far longer
  than the rest, "for as long as a full minute" (p. 22). They run from **G2** (the bottom line of
  the bass staff) down to the lowest string (C1/C♭1): see the [string
  charts](#what-the-strings-are-made-of-charts). The book's diagram, read from a photo, seems to
  show F2 as the top one. It's a setting (`HarpPedalRules.wireStringTop`), G2 by default.
- **Why changes cost something** (p. 21). A harpist's feet are often nearly as busy as
  their hands. Too many changes cause:
  - **zinging:** a moving pedal disc touches a string that is still vibrating
  - **mechanical noise:** foot, floor and slot
  - **a mechanical feel:** the harpist plays less like an artist and more like a
    machine operator

### What the strings are made of (charts)

| Strings | Material | Harpists' names |
|---|---|---|
| G7–F6 | Nylon | 0 octave G to 1st octave F |
| E6–A2 | Gut | 2nd octave E to 5th octave A |
| G2–C1 | Wire | 5th octave G to 7th octave C |

- **The top wire string is G2 on every harp charted,** whatever its size or make. Smaller harps lose
  strings at the ends; the changes of material stay where they are.
- This is the standard stringing. Players can swap materials around the changes: nylon in the 2nd
  octave is a common option.
- **Harpists count octaves from the top, each from E down to F.** The two shortest strings, G7 and
  F7, are the 0 octave; the 1st octave runs from E7 to F6, and so on down to the 7th, which has only
  E1, D1 and C1.

## Registers

Danielle Kuntz divides the harp into four registers, where most sources use three. This section
restates her article; the limits are read from its staff pictures.

| Register | Strings | Range | Tone | How long it rings | Playing it |
|---|---|---|---|---|---|
| Low | Wire | C1–G2 | Metallic, powerful | Extremely long, some strings nearly a minute | Easy for the left hand; the right can reach, but not comfortably for long |
| Mid-low | Gut | A2–C4 | Warm, round, less clear than the wires | Long, but less than the low register | Comfortable, but dense textures turn muddy |
| Mid | Gut | D4–C6 | Clear, versatile | Moderate, without much blur | The most comfortable; suits long passages |
| High | Nylon | D6–G7 | Bright, percussive, delicate | Very short | Leaning back slightly; less comfortable than the mid register |

**Writing for each (Kuntz)**

- **Low:** good for bass lines and pedal points. Use it sparingly and let it ring, rather than
  filling it with fast or long figures. Avoid long right-hand passages here; her example is
  "Mars" from Holst's *The Planets*.
- **Mid-low:** good for warm, murmuring textures and quiet harmony. Avoid dense or very fast
  passages where clarity matters. Example: the Adagietto from Mahler's Symphony No. 5.
- **Mid:** the safest choice when in doubt. Example: the opening of the Allegretto from Franck's
  Symphony in D Minor.
- **High:** more percussive than lyrical, since the notes are too short for much legato. It cuts
  through an ensemble, so it suits sparkle and accents. Example: Tchaikovsky's *Romeo and Juliet*.

**Moving between registers (Kuntz)**

- Shifts between the mid and low ranges are quick and natural.
- Going from one extreme to the other means leaning forward or back, so allow a little extra time,
  above all when the hands are far apart.
- Both hands moving the same way is easier than moving in opposite directions.

**What it means for Ivor (Ivor)**

- **Top wire string:** her low register runs up to **G2**, as the string charts do, and that's
  Ivor's default.
- **Nylon:** she starts it at D6, where the charts start it at F6. Her registers follow the sound, so
  they needn't match the materials exactly.
- **Ring times:** she gives no seconds above the wires, but three clearly different lengths: long
  (A2–C4), moderate (D4–C6) and very short (D6–G7). Ivor gives each its own
  [estimate](#gut-and-nylon-strings-4-2-and-1-seconds-estimates).
- **Not checked:** Ivor has no check for long right-hand passages in the low register, dense writing
  in the mid-low, or big leaps between registers.

## Coverage: what a setting can play

- **A key signature costs nothing (book, p. 21 and p. 25).** Once the pedals are set to
  it, a key with many sharps or flats is no harder than C major. **Only the *changes*
  away from the key signature cost anything.**
- **Changes must be undone (book, p. 25).** A pedal moved for an accidental stays there.
  It has to be moved back to natural (or to the key signature) before that letter is
  used in its old form again, unless the music's accidentals carry over.
- **(Ivor)** A note is covered only when its accidental matches its letter's pedal; an
  uncovered note is an error. Two consequences:
  - Pedaling a whole part starts from the **key in force**, with each letter set where its
    first note needs it, at no cost: a harpist sets the pedals before playing.
  - Undoing a change is itself a change, with the same timing cost.

## Timing rules

The book states every rule in quarter-note beats at ♩ = 60, so **a beat equals one
second.** These are really rules in **seconds**, so Ivor converts note times to
seconds through the work's tempo map before checking them. A change that's easy at ♩ =
60 can be impossible at ♩ = 120.

### The basic rule (book, p. 22)

- **One change every 3 seconds** is feasible in almost every case.
- **Two pedals at once count as one change** when one is on each foot (a "two-footed
  double change").
- **(Ivor)** The rule is **per foot** (`changeTime`): the time runs from the same foot's
  previous change. The feet work independently, so a change on one foot puts no limit on the
  other. The book doesn't say which it means.

### Same pedal again: faster (book, p. 22)

- **Subtract 2 seconds** when the *same* pedal moves again to another position: about
  **one shift per second.** The foot is already on the pedal.
- This works best when the **same pitches are replayed** in the new position, because
  putting the fingers back on the strings covers the noise.
- Book example (p. 22): D♯ → D♮ → D♯ → D♮ one beat apart, with G♯ held; F♯ → F♮ → F♯
  with B♭ → B♮.
- **(Ivor)** When two changes in a row by one foot each move only the same pedal, 1 s is
  enough (`samePedalTime`). The other foot's changes in between don't matter. *(The book
  doesn't cover the mixed case. This is a reading.)*

### Bass wire strings: much slower (book, p. 22)

- **Add at least 8 seconds** (11 s in all) before changing a pedal whose letter was just
  played on a **bass wire string**, since that string is still ringing. Otherwise the
  disc will zing against it.
- Two ways around this:
  1. **Mark a muffle** before the shift (the book's Chapter 10).
  2. **Replay the same wire string** in the new position. Putting the finger back on it
     works like a muffle, so the basic rule is enough.
- **(Ivor)** For each pedal a change moves, the checks find the last note of that letter in
  the wire range before it. If it was played under 11 s before (`wireRingTime`), they warn,
  unless:
  - a muffle damps that string after the note and no later than the change, or
  - the first notes at or after the change replay that same string (same letter and octave).
- **(Ivor)** The time runs from the note's **attack**, not its written end. Once plucked, the
  string rings on its own, and the harpist touches it again only to muffle or replay it.
- 11 s is a **least wait,** not how long the string rings, which can be a full minute.
  **(Ivor)** Playback uses it as the ring time all the same, so wire strings stop sooner there
  than on a real harp.

### Gut and nylon strings: 4, 2 and 1 seconds (estimates)

- **These are guesses, not the book's.** Ivor warns when a pedal moves too soon after a gut or
  nylon string of its letter was played, with the same exceptions as for wire strings. The book
  names zinging as a risk for any vibrating string, but gives a time only for wire strings.
- **Each register has its own time,** since high strings die away much sooner than those just above
  G2 (see [Registers](#registers)):

  | Register | Strings | Kuntz | [VSL](https://www.vsl.co.at/academy/strings/harp) | Ivor | Setting |
  |---|---|---|---|---|---|
  | Mid-low | A2–C4 | Long | 4–5 s for a low note | 4 s | `midLowRingTime` |
  | Mid | D4–C6 | Moderate | 1–2 s | 2 s | `midRingTime` |
  | High | D6–G7 | Very short | "Short" | 1 s | `highRingTime` |

- **What counts** is when a moving pedal stops being heard, not when the string falls silent. VSL
  doesn't say how it judged its times. None of Ivor's have been tried with a harpist.
- They decide more than the warning: where the pedaler puts changes (though it weighs these
  less than the other warnings), which strings get muffles, and how long they ring in
  playback.

### Don't change pedals relentlessly (book, p. 22 and p. 29)

- Even when every gap passes, **a steady run of changes every 1–3 seconds** gives poor
  results. Treat **every change as a coupon** and spend it where it counts most. Let the
  harpist play **a couple of bars now and then without changes.**
- **(Ivor)** This is a density measure, not a rule about one pair of changes, and the checks
  don't have one: a passage that changes every 3.1 s passes clean. Changes per bar is the
  measure the book's own question uses: "Are those extra pitches worth requiring three more
  pedal changes in the space of one bar?" (p. 29). A cost for crowded changes in the pedaler,
  tried on real scores, moved few of them and mostly added warnings.

### Where to put a change (book, p. 24–25)

- **On or as near as possible to the pitches it affects.** A change marked right under
  the first note that needs it reminds the harpist why it's there and **covers the
  sound of the shift.**
- **In rhythm and on larger beats,** not floating between notes. That makes less noise
  and helps the harpist remember the notes. Changes in the "non-rhythmic margins" throw
  harpists "off their groove."
- **(Ivor)** The pedaler can place a move anywhere after the last note that needs the old
  position, up to the first that needs the new one. It weighs the warnings each time would
  bring first, then prefers, in order:
  1. the onset of the affected note
  2. a strong beat (downbeat, then the other beats of the meter)
  3. a rest

## What's possible at one moment

| Change at one time | Status | Source |
|---|---|---|
| One pedal | Fine | p. 22 |
| Two pedals, one on each foot | Fine; counts as one change | p. 22 |
| Two **adjacent** pedals on one foot | Feasible but hard and unreliable; impossible for small feet. Recommend against | p. 28, Exception 3 |
| Two non-adjacent pedals on one foot | Not possible (implied: the exception names only adjacent pedals) | p. 28 |
| Three or more pedals | Not possible (implied by two feet, and stated for the three-position trick, p. 27) | p. 27 |
| A pedal moved by the *other* foot | See [Crossing over](#exceptions) | p. 28 |

Adjacent pairs on one foot are D–C, C–B (left) and E–F, F–G, G–A (right).

**(Ivor)** In a part as written, "not possible" is an error and "recommend against" is a warning.

### One foot, one pedal (Ivor)

Moving two pedals with one foot is very tricky and prone to error, so **Ivor never suggests it**,
though a user may still write it.

- The pedaler never does it, adjacent pedals or not. It splits the pair, whatever other warnings
  that brings. Where the notes leave no time to, it leaves a note uncovered, which the checks
  report as an error for the user to settle.
- No fix offered for an issue does it either.

## Exceptions

The chapter treats all of its rules as guidelines, not laws: "use your exceptions
wisely" (p. 28). So every timing finding in Ivor is a **warning**, never a block. Only
uncovered notes, the impossible combinations above and [muffles no hand can
reach](#named-strings-one-hand) are errors.

1. **Faster pedal work** is possible when nothing else will do. Pick your battles and
   **test the passage with a live harpist** (p. 28).
2. **Crossing over** (p. 28). A foot can move a pedal on the other side if there's
   time: **at least 3 s to cross over** and **3 s more to cross back.** It's only
   sensible as far as the **E pedal with the left foot** or the **B pedal with the right
   foot**. Further than that is painful, or impossible for shorter legs. The notation
   **boxes** the crossed pedal. The book's example changes A♭ and E♭ together, both
   right-side pedals, with E♭ boxed (left foot).
   - **(Ivor)** Not modeled: each pedal always belongs to its own foot, so two same-side
     changes at one time count as one foot moving both.
3. **Two adjacent pedals with one foot.** See the table above, and
   [One foot, one pedal](#one-foot-one-pedal-ivor).

## Enharmonics

Respelling is the main way to get more out of the pedals (p. 27).

- **Respell to save changes.** Harp music often looks harder than it is because
  enharmonics are underused. The book's example: a chord of E♭, B♭, F♯ followed by one
  of D♯, A♯, G♭ needs no changes once the second is respelled to E♭, B♭, F♯.
- **All three forms of one letter at once.** Flat, natural and sharp of one note *can*
  sound together, by spelling one or two of them on neighboring letters (A♭ as G♯, A♯
  as B♭, and so on). Two catches:
  - it fails if it needs all three pedals moved at once
  - it fails if the neighboring letters' own pitches are needed at the same time,
    since their strings are taken up by the trick
- **Flats ring more (p. 27).** A string in flat position is always more resonant than
  one in sharp position, since the string is at its full length. For a pitch that matters
  or repeats, prefer the flat spelling: **A♭ rather than G♯.**
- **(Ivor)** The spelling says which string plays a note, and a note never borrows a
  neighbor's string. D, G and A have one playable spelling each; the other nine pitch classes
  have two (C/B♯, C♯/D♭, D♯/E♭, E/F♭, F/E♯, F♯/G♭, G♯/A♭, A♯/B♭, B/C♭).
- **(Ivor)** The pedaler respells only when allowed to, where that covers a note, avoids a
  warning or saves a move. It respells as few notes as it can, and prefers flats. A respelled
  pitch is the same piano key, so the part sounds the same in 12-TET, but not in every tuning.

## Notation and display

The book argues that composers **should** write pedal changes, systematically, even
though harpists will often redo them (p. 24). Marking them shows the composer has
checked that the part is playable, and a part that already has pedals marked is more
likely to get read by harpists choosing repertoire. Random, partial markings are "of
little or no use." What matters is a **consistent** system, because pedaling depends on
muscle memory.

The standard layout (p. 24–25):

- **Changes go below the bass staff,** in the margin under the part.
- **Two rows: right-foot pedals above, left-foot pedals below.** Keep each foot on its
  own row even when only one pedal changes.
- **Write changes as letter + accidental** (E♭, C♮, F♯).
- **Same pedal again: draw a horizontal line** from the first change to the next to show
  the foot stays on the pedal. The later change is then written as the accidental alone
  (C♮ ——— ♯).
- **Crossed-over pedal: box it** (Exception 2).
- **Place each change under the note it affects, on a beat.**

**Pedal diagram** (p. 26): a shorthand list of all seven pedal positions.

- Seven short strokes split by a vertical bar: **D C B | E F G A.** Each stroke sits
  **above the line for flat, across it for natural, and below it for sharp,** matching
  the slots.
- Put one **at the start of the piece, at the top of every page, and at the start of
  any new section.**
- **It's essential for glissandi.** Without it, the harpist can't tell which pitches a
  glissando includes. As a further aid, write **one octave of the glissando out as a
  scale** (in parentheses) before it.

**(Ivor)** What Ivor writes:

- **Changes** in two rows, the right foot's over the left's, leaving out the row of a foot with
  none. The same-pedal line and the box aren't written.
- **MusicXML:** a `<harp-pedals>` diagram at the first setting and at each **key change** (Ivor's
  nearest stand-in for "new section"), and change text below the staff for the rest.
- **ABC and Guido,** which have no sign for pedals: the same as text, the full setting written
  out (`D♮ C♮ B♭ | E♭ F♮ G♮ A♮`).
- **Glissandi** get no diagram yet.

## Pedal effects

The chapter ends (p. 29) by treating the pedals as tools that nothing else can match,
not only as limits:

- **an enharmonic trill:** a sustained trill on one pitch (A♭ against G♯)
- **pentatonic glissandi:** set the pedals so that enharmonic pairs repeat pitches, and
  a glissando plays only five pitch classes
- **pedal slides:** moving a pedal while its string rings, from a grinding one in the
  bass wires to an elegant one on a chord

**(Ivor)** Only pedal slides are exceptions to the rule against changing while strings ring.
They aren't modeled, so the checks warn about them. They'd need a marking of their own for the
timing and ringing checks to skip. Enharmonic trills and pentatonic glissandi only need a setting
that tunes two strings alike, and the checks accept one, since each string is judged by its own
letter. Changing to that setting is checked like any other change.

## Chords: flat, cracked and rolled

Harpists tell three ways of playing a chord apart ([Harp
Mastery](https://www.harpmastery.com/blog/Episode-181) names all three):

- **Flat,** or blocked: every note at once.
- **Cracked:** nearly at once, a very fast roll, as the harpist sees fit. *(This wording is John
  Pusey's; the sources found use the word, or describe a "slight" roll, without defining it.)*
- **Rolled:** audibly spread, as a wavy line asks for.

**An unmarked chord is usually not flat,** but the sources differ on how firm that is:

- [Berklee](https://www.berklee.edu/news/writing-harp): with no indication, a harpist will generally
  play each chord with a slight arpeggiation.
- [Angela
  Schwarzkopf](https://www.composition.org/wp-content/uploads/2023/05/Writing_for_the_harp_1.pdf):
  harpists tend to roll most chords, marked or not; Salzedo's rule was to roll all those of more
  than two notes; and one of more than eight has to be rolled.
- [Timbre and Orchestration](https://timbreandorchestration.org/isfee/extreme-orchestration/harp/scoring):
  block chords are normally rolled upward, briskly, most often with the **last** note on the beat.
- Composers on [a Dorico forum](https://forums.steinberg.net/t/harp-playback-style/143952) disagree.
  Some take flat as the basic technique, at least in classical music. One says it goes by style:
  flat in a contemporary piece, rolled in a romantic one.

**To ask for flat,** put a square bracket before the chord, or write "non arp." and cancel it with
"ord." (Timbre and Orchestration).

**(Ivor)** Playback rolls an unmarked chord of three notes or more **lightly:** upward, with its
**first** note on the beat, a quarter as far apart as a marked roll's notes and so at most 15 ms. The
speed is a guess. A work or part can choose flat, or another speed, in its rules. The score gains no
sign, and the checks still see the chord as written. A marked roll also has its first note on the beat
unless told otherwise. A non-arpeggio bracket, imported from MusicXML or added in Ivor, keeps its
chord flat.

### A hand's span

- **Four notes at most in each hand:** the little finger isn't used (Schwarzkopf, Berklee).
- **An octave on average, a tenth at most,** according to
  [Kuntz](https://daniellekuntz.com/how-to-voice-chords-and-arpeggios-on-the-harp-like-a-pro/). She
  advises using tenths sparingly, since the inner fingers lose flexibility. Berklee allows an octave
  and a fourth.

## Muffles

A harpist muffles ringing strings with the hands, most often before a pedal change. The book
covers muffles in its Chapter 10, which these notes don't draw on yet.

- **(Ivor)** A muffle (`HarpMuffle`) damps all strings, the bass wire strings, a range of
  strings, or strings named one by one.
- **(Ivor)** Any muffle that covers a ringing string, after its note and no later than the
  change, clears the ringing warning.

### Named strings: one hand

Strings muffled one by one are damped by the **fingers of one hand:**

- **Four strings at most,** since only four fingers of either hand are ever used.
- **Within one hand's stretch:** `C4 C5`, `C4 G4 C5` and `C4 E4 G4 C5` can be played; `C4 C5 C6`
  can't.
- **(Ivor)** The stretch is taken as **a tenth**, ten strings (C4 to E5): the most
  Kuntz gives for [playing](#a-hands-span). No source gives one for muffling.
- **(Ivor)** All the strings named at one time count as the same hand's, however many muffles
  name them.
- **(Ivor)** The app refuses a muffle that breaks these limits. One that gets into a part another
  way, such as by import, is kept and reported as an error.
- **(Ivor)** Muffles of all strings, the bass strings or a range are made with the flat of the
  hands, and have no limit.

When the pedaler adds muffles and can't reach every ringing string, it muffles the best group one
hand can reach, the bass wire strings first, and leaves the warning for the rest.

## What the checks report

| Check | Severity | Default | From |
|---|---|---|---|
| Note not covered by the setting in force | Error | — | book |
| Three or more pedals at one time | Error | — | book (implied) |
| Two non-adjacent pedals on one foot at one time | Error | — | book (implied) |
| Muffle of named strings one hand can't play | Error | 4 strings, a tenth | Ivor |
| Two adjacent pedals on one foot at one time | Warning | — | book |
| Change too soon after the same foot's last | Warning | 3 s | book |
| The same, when both move only the same pedal | Warning | 1 s | book (3 − 2) |
| Pedal moved while a bass wire string of its letter rings | Warning | 11 s | book (3 + 8) |
| Pedal moved while a gut or nylon string of its letter rings | Warning | 4 s to C4, 2 s to C6, 1 s above | estimate |

The top of the wire range (G2 by default, from the charts) and the times are settings on each pedal
harp, since the book admits that players differ (p. 21) and harps do too.

## Open questions

- **Gut and nylon ring times:** are 4, 2 and 1 s right? With a harpist, play one string from each
  register, move its pedal after 1 second, then 2, and so on, and note when the bend can no longer
  be heard.
- **A hand's stretch:** is it less for muffling than the tenth it is for playing?
- **Cracked chords:** how fast is the roll, and does its first or last note fall on the beat?
- **Harmonics:** which strings give usable ones, how many can one hand play at once, and do they
  ring for less time than the open string? Ivor plays any harp note marked as one an octave up, with
  its string's ring time.
