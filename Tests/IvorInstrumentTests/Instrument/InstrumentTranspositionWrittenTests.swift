// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import IvorTuning
import Testing

struct InstrumentTranspositionWrittenTests {
}

// MARK: -

extension InstrumentTranspositionWrittenTests {
    @Test
    func concertKey_atonalAndCustom() throws {
        let clarinet = try makeTransposition("-M2")
        let custom = try #require(Key(accidentals: [PitchClass(stringValue: "C#"), PitchClass(stringValue: "G#")]))

        #expect(clarinet.concertKey(forWritten: .atonal) == .atonal)
        #expect(clarinet.concertKey(forWritten: custom) == custom.transposed(by: clarinet.interval))
    }

    @Test
    func concertKey_collisionTakesFewerAccidentals() throws {
        let clarinet = try makeTransposition("-M2")

        #expect(try clarinet.writtenKey(forConcert: major(-7)) == major(-5))
        #expect(try clarinet.concertKey(forWritten: major(-5)) == major(5))
    }

    @Test
    func concertKey_examples() throws {
        #expect(try makeTransposition("-M2").concertKey(forWritten: major(2)) == major(0))
        #expect(try makeTransposition("-m3").concertKey(forWritten: major(-1)) == major(2))
        #expect(try makeTransposition("-P8").concertKey(forWritten: major(7)) == major(7))
        let eMinor = try #require(Key.diatonic(fifths: 1, mode: .minor))

        #expect(try makeTransposition("-P5").concertKey(forWritten: eMinor) == Key.diatonic(fifths: 0, mode: .minor))
    }

    //
    // Every diatonic key, for every transposition in the catalog, reads back as a key that
    // writes the same way.
    //

    @Test
    func concertKey_undoesWrittenKey() throws {
        for transposition in Set(InstrumentCatalog.entries.compactMap(\.profile.transposition)) {
            for fifths in -7...7 {
                let concert = try major(fifths)
                let written = try #require(transposition.writtenKey(forConcert: concert))
                let back = try #require(transposition.concertKey(forWritten: written), "\(transposition) \(concert)")

                #expect(transposition.writtenKey(forConcert: back) == written, "\(transposition) \(concert)")
                #expect(abs(back.fifths ?? 0) <= abs(fifths), "\(transposition) \(concert)")
            }
        }
    }

    @Test
    func concertPitch_collisionGivesInKeySpelling() throws {
        let clarinet = try makeTransposition("-M2")
        let bMajor = try major(5)

        #expect(clarinet.concertPitch(forWritten: pitch("Bb4"), concertKey: bMajor) == pitch("G#4"))
    }

    @Test
    func concertPitch_neverWritten() throws {
        let clarinet = try makeTransposition("-M2")
        let bMajor = try major(5)

        //
        // No concert pitch is written E♯ in D♭ major: the transposition alone is undone.
        //
        #expect(clarinet.concertPitch(forWritten: pitch("E#4"), concertKey: bMajor) == pitch("D#4"))
    }

    @Test
    func concertPitch_noKey() throws {
        let horn = try makeTransposition("-P5")

        #expect(horn.concertPitch(forWritten: pitch("C5"), concertKey: nil) == pitch("F4"))
    }

    @Test
    func concertPitch_respelled() throws {
        let clarinet = try makeTransposition("-M2")
        let bMajor = try major(5)

        #expect(clarinet.concertPitch(forWritten: pitch("Db5"), concertKey: bMajor) == pitch("B4"))
        #expect(clarinet.concertPitch(forWritten: pitch("F5"), concertKey: bMajor) == pitch("D#5"))
    }

    //
    // Every pitch from C♭ to B♯ in octaves 2–6, in every diatonic key, for every transposition
    // in the catalog: its written form reads back as a pitch that writes the same way and
    // sounds the same, and is the same pitch unless its respelling was skipped.
    //

    @Test
    func roundTrips() throws {
        let transpositions = Set(InstrumentCatalog.entries.compactMap(\.profile.transposition))
        let letters: [Pitch.Letter] = [.c, .d, .e, .f, .g, .a, .b]
        let accidentals: [Pitch.Accidental] = [.flat, .natural, .sharp]
        var collisions = 0

        #expect(transpositions.count == 14)

        for transposition in transpositions {
            for fifths in -7...7 {
                let key = try major(fifths)

                for octave in 2...6 {
                    for letter in letters {
                        for accidental in accidentals {
                            let concert = try Pitch(pitchClass: PitchClass(letter: letter,
                                                                           accidental: accidental),
                                                    octave: #require(.init(intValue: octave)))
                            let label = "\(transposition) \(key) \(concert)"
                            let written = try #require(transposition.writtenPitch(forConcert: concert,
                                                                                  concertKey: key),
                                                       "\(label)")
                            let back = try #require(transposition.concertPitch(forWritten: written,
                                                                               concertKey: key),
                                                    "\(label)")

                            #expect(transposition.writtenPitch(forConcert: back, concertKey: key) == written, "\(label)")
                            #expect(semitones(back) == semitones(concert), "\(label)")

                            if back != concert {
                                collisions += 1

                                #expect(written == concert.transposed(by: transposition.inverse), "\(label)")
                            }
                        }
                    }
                }
            }
        }

        #expect(collisions > 0)
    }

    @Test
    func writtenKey_atonalUnchanged() throws {
        #expect(try makeTransposition("-M2").writtenKey(forConcert: .atonal) == .atonal)
    }

    @Test
    func writtenKey_catalogTranspositions() throws {
        let cases: [(String, Int, Int)] = [("-M2", 0, 2),      // B♭: C → D
                                           ("-m3", 0, -3),     // A: C → E♭
                                           ("+m3", 0, 3),      // E♭: C → A
                                           ("-P5", 0, 1),      // F: C → G
                                           ("-P5", -1, 0),     // F: F → C
                                           ("-M6", 0, 3),      // E♭: C → A
                                           ("-M9", -2, 0),     // B♭ tenor sax: B♭ → C
                                           ("+M2", 2, 0),      // D trumpet: D → C
                                           ("+P8", 3, 3),      // piccolo
                                           ("-P8", -4, -4),    // guitar
                                           ("+P15", 0, 0),     // glockenspiel
                                           ("+m7", -2, 0)]     // piccolo trumpet: B♭ → C

        for (text, concert, written) in cases {
            let transposition = try makeTransposition(text)

            #expect(try transposition.writtenKey(forConcert: major(concert))?.fifths == written, "\(text) \(concert)")
        }
    }

    @Test
    func writtenKey_customTransposed() throws {
        let concert = try #require(Key(accidentals: [PitchClass(stringValue: "Bb"), PitchClass(stringValue: "F#")]))
        let clarinet = try makeTransposition("-M2")

        guard case .custom = concert
        else { Issue.record("Expected a custom key"); return }

        #expect(clarinet.writtenKey(forConcert: concert) == concert.transposed(by: clarinet.inverse))
    }

    @Test
    func writtenKey_keepsMode() throws {
        let dMinor = try #require(Key.diatonic(fifths: -1, mode: .minor))
        let written = try makeTransposition("-M2").writtenKey(forConcert: dMinor)

        #expect(written?.fifths == 1)
        #expect(written?.mode == .minor)
    }

    @Test
    func writtenKey_octaveTranspositionsKeepSpelling() throws {
        for text in ["+P8", "-P8", "+P15"] {
            let transposition = try makeTransposition(text)

            #expect(try transposition.writtenKey(forConcert: major(7))?.fifths == 7, "\(text)")
            #expect(try transposition.writtenKey(forConcert: major(-7))?.fifths == -7, "\(text)")
        }
    }

    @Test
    func writtenKey_respelledFlatSide() throws {
        //
        // Concert G♭ major for a trumpet in D would be written in F♭ major: E major instead.
        //
        #expect(try makeTransposition("+M2").writtenKey(forConcert: major(-6))?.fifths == 4)
    }

    @Test
    func writtenKey_respelledSharpSide() throws {
        let clarinet = try makeTransposition("-M2")

        #expect(try clarinet.writtenKey(forConcert: major(5))?.fifths == -5)     // B → D♭
        #expect(try clarinet.writtenKey(forConcert: major(7))?.fifths == -3)     // C♯ → E♭
        #expect(try clarinet.writtenKey(forConcert: major(4))?.fifths == 6)      // E → F♯
    }

    @Test
    func writtenPitch_doubleAccidentalSkipped() throws {
        let clarinet = try makeTransposition("-M2")
        let bMajor = try major(5)

        //
        // In written D♭ major, concert F♭ moves to G♭, and respelling it would give A𝄫.
        //
        #expect(clarinet.writtenPitch(forConcert: pitch("Fb4"), concertKey: bMajor) == pitch("Gb4"))
        #expect(clarinet.writtenPitch(forConcert: pitch("Ab4"), concertKey: bMajor) == pitch("Bb4"))
    }

    @Test
    func writtenPitch_noKey() throws {
        let clarinet = try makeTransposition("-M2")

        #expect(clarinet.writtenPitch(forConcert: pitch("Bb4"), concertKey: nil) == pitch("C5"))
        #expect(clarinet.writtenPitch(forConcert: pitch("C#4"), concertKey: nil) == pitch("D#4"))
    }

    @Test
    func writtenPitch_octaveTranspositions() throws {
        #expect(try makeTransposition("-P8").writtenPitch(forConcert: pitch("E2"), concertKey: major(0)) == pitch("E3"))
        #expect(try makeTransposition("+P15").writtenPitch(forConcert: pitch("C7"), concertKey: major(0)) == pitch("C5"))
        #expect(try makeTransposition("-M9").writtenPitch(forConcert: pitch("Bb2"), concertKey: major(-2)) == pitch("C4"))
    }

    @Test
    func writtenPitch_outOfRangeIsNil() throws {
        #expect(try makeTransposition("+P15").writtenPitch(forConcert: pitch("C0"), concertKey: nil) == nil)
    }

    @Test
    func writtenPitch_respelled() throws {
        let clarinet = try makeTransposition("-M2")
        let bMajor = try major(5)

        #expect(clarinet.writtenPitch(forConcert: pitch("B4"), concertKey: bMajor) == pitch("Db5"))
        #expect(clarinet.writtenPitch(forConcert: pitch("D#5"), concertKey: bMajor) == pitch("F5"))
        #expect(clarinet.writtenPitch(forConcert: pitch("G#4"), concertKey: bMajor) == pitch("Bb4"))
    }

    @Test
    func writtenPitch_respelledFlatSide() throws {
        let trumpet = try makeTransposition("+M2")

        #expect(try trumpet.writtenPitch(forConcert: pitch("Gb4"), concertKey: major(-6)) == pitch("E4"))
        #expect(try trumpet.writtenPitch(forConcert: pitch("Cb5"), concertKey: major(-6)) == pitch("A4"))
    }
}
