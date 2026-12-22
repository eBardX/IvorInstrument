// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import IvorTuning
import Testing

struct InstrumentCatalogMatchingTests {
}

// MARK: -

extension InstrumentCatalogMatchingTests {
    @Test
    func agrees_exact() throws {
        let transposition = try makeTransposition("-m3")
        let transposing = Instrument.Profile(transposition: transposition)

        #expect(InstrumentCatalog.agrees(transposing, with: .exact(transposition)))
        #expect(try !InstrumentCatalog.agrees(transposing, with: .exact(makeTransposition("-M2"))))
        #expect(!InstrumentCatalog.agrees(transposing, with: .exact(nil)))
        #expect(InstrumentCatalog.agrees(Instrument.Profile(), with: .exact(nil)))
        #expect(!InstrumentCatalog.agrees(Instrument.Profile(), with: .exact(transposition)))
    }

    @Test
    func agrees_pitchClass() throws {
        let transposing = try Instrument.Profile(transposition: makeTransposition("-m3"))
        let pitchClassA = try PitchClass(stringValue: "A")
        let pitchClassC = try PitchClass(stringValue: "C")

        #expect(InstrumentCatalog.agrees(transposing, with: .pitchClass(pitchClassA)))
        #expect(!InstrumentCatalog.agrees(transposing, with: .pitchClass(pitchClassC)))
        #expect(InstrumentCatalog.agrees(Instrument.Profile(), with: .pitchClass(pitchClassC)))
        #expect(!InstrumentCatalog.agrees(Instrument.Profile(), with: .pitchClass(pitchClassA)))
    }

    @Test
    func alternativeNames() {
        #expect(match("Clar.") == "clarinet-in-b-flat")
        #expect(match("Trb.") == "trombone")
        #expect(match("French Horn") == "horn-in-f")
        #expect(match("Acoustic Grand Piano") == "piano")
        #expect(match("Contrabass") == "double-bass")
        #expect(match("Violoncello") == "cello")
    }

    @Test
    func alternativeNames_areNormalizedAndDistinct() {
        for entry in InstrumentCatalog.entries {
            let names = [entry.name] + (entry.shortName.map { [$0] } ?? [])

            for alternativeName in entry.alternativeNames {
                #expect(!alternativeName.isEmpty, "\(entry.catalogID)")
                #expect(!names.contains(alternativeName), "\(entry.catalogID): \(alternativeName)")
            }
        }
    }

    @Test
    func exactHint_filters() throws {
        let aClarinet = try makeTransposition("-m3")

        #expect(match("Clarinet", hint: .exact(aClarinet)) == "clarinet-in-a")
    }

    @Test
    func exactNilHint_keepsNonTransposing() {
        #expect(match("Trumpet", hint: .exact(nil)) == "trumpet-in-c")
        #expect(match("Clarinet", hint: .exact(nil)) == nil)
    }

    @Test
    func hintRulingOutAll() throws {
        #expect(try match("Violin", hint: .exact(makeTransposition("-M2"))) == nil)
    }

    @Test(arguments: [("voice", true),
                      ("voice.tenor", true),
                      ("voice.vocals", true),
                      ("voices", false),
                      ("synth.voice", false),
                      ("strings.violin", false)])
    func isVoice(stringValue: String,
                 expected: Bool) throws {
        let soundID = try #require(Instrument.SoundID(stringValue: stringValue))

        #expect(InstrumentCatalog.isVoice(soundID) == expected)
    }

    @Test
    func name_exact() {
        #expect(match("Clarinet in Bb") == "clarinet-in-b-flat")
        #expect(match("Clarinet in A 2") == "clarinet-in-a")
        #expect(match("Violin I") == "violin")
        #expect(match("Trumpet in C") == "trumpet-in-c")
    }

    @Test
    func name_laterNameWhenTheFirstMatchesNothing() {
        #expect(match("1 2", "Trumpets in C") == "trumpet-in-c")
        #expect(match("Kazoo", "Oboe") == "oboe")
    }

    @Test
    func name_noMatch() {
        #expect(match("Kazoo") == nil)
        #expect(match("") == nil)
        #expect(match() == nil)
    }

    @Test
    func name_parenthesesIgnored() {
        #expect(match("Tpt. (V2k)") == "trumpet-in-b-flat")
        #expect(match("Clar. (V2k)") == "clarinet-in-b-flat")
        #expect(match("Acoustic Guitar (nylon)") == "guitar")
        #expect(match("Acoustic Guitar (steel)") == nil)
    }

    @Test
    func name_plurals() {
        #expect(match("Clarinets in Bb") == "clarinet-in-b-flat")
        #expect(match("Trumpets in C") == "trumpet-in-c")
        #expect(match("Oboes") == "oboe")
        #expect(match("Double Basses") == "double-bass")
        #expect(match("Bass Clarinets") == "bass-clarinet")
        #expect(match("Tubular Bells") == "tubular-bells")
    }

    @Test
    func name_shortName() {
        #expect(match("Vln.") == "violin")
        #expect(match("Hn.") == "horn-in-f")
        #expect(match("Hp.") == "harp")
    }

    @Test
    func name_shortNameTieTakesPrimary() {
        #expect(match("Tpt.") == "trumpet-in-b-flat")
    }

    @Test
    func name_withoutKeyTakesPrimary() {
        #expect(match("Clarinet") == "clarinet-in-b-flat")
        #expect(match("Horn 1") == "horn-in-f")
        #expect(match("Trumpet") == "trumpet-in-b-flat")
    }

    @Test
    func pitchClassHint() throws {
        #expect(try match("Trumpet", hint: .pitchClass(PitchClass(stringValue: "C"))) == "trumpet-in-c")
        #expect(try match("Clarinet", hint: .pitchClass(PitchClass(stringValue: "A"))) == "clarinet-in-a")
        #expect(try match("Clarinet", hint: .pitchClass(PitchClass(stringValue: "Bb"))) == "clarinet-in-b-flat")
        #expect(try match("Trumpet", hint: .pitchClass(PitchClass(stringValue: "C"))) == "trumpet-in-c")
    }

    @Test
    func soundID_firstThenName() throws {
        let horn = try #require(Instrument.SoundID(stringValue: "brass.french-horn"))

        #expect(match("Clarinet", soundID: horn) == "horn-in-f")
    }

    @Test
    func soundID_generalGivesTheEntriesUnderIt() throws {
        let trumpet = try #require(Instrument.SoundID(stringValue: "brass.trumpet"))
        let trombone = try #require(Instrument.SoundID(stringValue: "brass.trombone"))
        let clarinet = try #require(Instrument.SoundID(stringValue: "wind.reed.clarinet"))

        #expect(match("Tpt. (V2k)", soundID: trumpet) == "trumpet-in-b-flat")
        #expect(match(soundID: trombone) == nil)
        #expect(match("1 2", soundID: trombone) == nil)
        #expect(match("Trb. (V2k)", soundID: trombone) == "trombone")
        #expect(match("B. Trb.", soundID: trombone) == "bass-trombone")
        #expect(match("Clar. (V2k)", soundID: clarinet) == "clarinet-in-b-flat")
    }

    @Test
    func soundID_namesNarrowSeveral() throws {
        let trumpet = try #require(Instrument.SoundID(stringValue: "brass.trumpet"))

        #expect(match("Tpt. (V2k)", "Trumpets in C", soundID: trumpet) == "trumpet-in-c")
        #expect(match("Trumpet in C", soundID: trumpet) == "trumpet-in-c")
    }

    @Test
    func soundID_namesNeverWiden() throws {
        let horn = try #require(Instrument.SoundID(stringValue: "brass.french-horn"))
        let trumpet = try #require(Instrument.SoundID(stringValue: "brass.trumpet"))

        #expect(match("Oboe", soundID: horn) == "horn-in-f")
        #expect(match("Oboe", soundID: trumpet) == "trumpet-in-b-flat")
    }

    @Test
    func soundID_tieTakesPrimary() throws {
        let contrabass = try #require(Instrument.SoundID(stringValue: "strings.contrabass"))

        #expect(match(soundID: contrabass) == "double-bass")
        #expect(try match(soundID: contrabass, hint: .exact(makeTransposition("-P8"))) == "double-bass")
    }

    @Test
    func soundID_unknownFallsBackToName() throws {
        let unknown = try #require(Instrument.SoundID(stringValue: "wind.reed.kazoo"))

        #expect(match("Oboe", soundID: unknown) == "oboe")
    }

    @Test
    func voices_byNameWhenChoral() {
        #expect(match("Soprano", isChoral: true) == "soprano")
        #expect(match("T.", isChoral: true) == "tenor")
        #expect(match("Bass", isChoral: true) == "bass")
    }

    @Test
    func voices_byNameWithAVoiceSound() throws {
        let vocals = try #require(Instrument.SoundID(stringValue: "voice.vocals"))

        #expect(match("Soprano", soundID: vocals) == "soprano")
        #expect(match("Mezzo", soundID: vocals) == "mezzo-soprano")
        #expect(match("Voice", soundID: vocals) == nil)
        #expect(match("Grand Piano", soundID: vocals) == nil)
        #expect(match("Grand Piano", "Alto", soundID: vocals) == "alto")
    }

    @Test
    func voices_looksChoral() {
        #expect(InstrumentCatalog.looksChoral(["Soprano", "Alto", "Tenor", "Bass"]))
        #expect(InstrumentCatalog.looksChoral(["S.", "A.", "Piano"]))
        #expect(InstrumentCatalog.looksChoral(["Soprano 1", "Soprano 2", "Alto"]))
        #expect(!InstrumentCatalog.looksChoral(["Soprano 1", "Soprano 2"]))
        #expect(!InstrumentCatalog.looksChoral(["Tenor", "Bass", "Guitar"]))
        #expect(!InstrumentCatalog.looksChoral(["Alto Sax", "Tenor Sax"]))
        #expect(!InstrumentCatalog.looksChoral([]))
    }

    @Test
    func voices_onlyBySoundID() throws {
        let tenor = try #require(Instrument.SoundID(stringValue: "voice.tenor"))

        #expect(match("Tenor") == nil)
        #expect(match("Bass") == nil)
        #expect(match(soundID: tenor) == "tenor")
    }
}
