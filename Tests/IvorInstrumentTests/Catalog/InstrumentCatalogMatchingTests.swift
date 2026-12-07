// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import IvorTuning
import Testing

struct InstrumentCatalogMatchingTests {
}

// MARK: -

extension InstrumentCatalogMatchingTests {
    @Test
    func exactHint_filters() throws {
        let aClarinet = try makeTransposition("-m3")

        #expect(match("Clarinet", hint: .exact(aClarinet)) == "clarinet-in-a")
        #expect(try match("Horn", hint: .exact(makeTransposition("-M6"))) == "horn-in-e-flat")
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

    @Test
    func name_exact() {
        #expect(match("Clarinet in Bb") == "clarinet-in-b-flat")
        #expect(match("Clarinet in A 2") == "clarinet-in-a")
        #expect(match("Violin I") == "violin")
        #expect(match("Trumpet in C") == "trumpet-in-c")
    }

    @Test
    func name_noMatch() {
        #expect(match("Kazoo") == nil)
        #expect(match("") == nil)
        #expect(InstrumentCatalog.match(name: nil, soundID: nil, transposition: nil) == nil)
    }

    @Test
    func name_shortName() {
        #expect(match("Vln.") == "violin")
        #expect(match("Hn.") == "horn-in-f")
    }

    @Test
    func name_tiesWithoutPrimaryAreNil() {
        #expect(match("Gtr.") == nil)
    }

    @Test
    func name_withoutKeyTakesPrimary() {
        #expect(match("Clarinet") == "clarinet-in-b-flat")
        #expect(match("Horn 1") == "horn-in-f")
        #expect(match("Trumpet") == "trumpet-in-b-flat")
        #expect(match("Wagner Tuba") == "wagner-tuba-in-b-flat")
    }

    @Test
    func pitchClassHint() throws {
        #expect(try match("Trumpet", hint: .pitchClass(PitchClass(stringValue: "D"))) == "trumpet-in-d")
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
    func soundID_tieTakesPrimary() throws {
        let contrabass = try #require(Instrument.SoundID(stringValue: "strings.contrabass"))

        #expect(match(nil, soundID: contrabass) == "double-bass")
        #expect(try match(nil, soundID: contrabass, hint: .exact(makeTransposition("-P8"))) == "double-bass")
    }

    @Test
    func soundID_unknownFallsBackToName() throws {
        let unknown = try #require(Instrument.SoundID(stringValue: "wind.reed.kazoo"))

        #expect(match("Oboe", soundID: unknown) == "oboe")
    }

    @Test
    func voices_onlyBySoundID() throws {
        let tenor = try #require(Instrument.SoundID(stringValue: "voice.tenor"))

        #expect(match("Tenor") == nil)
        #expect(match("Bass") == nil)
        #expect(match(nil, soundID: tenor) == "tenor")
    }
}
