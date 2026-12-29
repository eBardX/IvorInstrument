// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import IvorTuning
import Testing
import XestiTools

struct InstrumentMatcherTests {
}

// MARK: -

extension InstrumentMatcherTests {
    @Test
    func emptyLibrary() {
        #expect(match("Violin", in: []) == nil)
    }

    @Test
    func hint_appliesBeforeNames() throws {
        let library = try [makeInstrument("Clarinet"),
                           makeInstrument("Clarinet in A",
                                          profile: Instrument.Profile(transposition: makeTransposition("-m3")))]

        #expect(try match("Clarinet", in: library, hint: .exact(makeTransposition("-m3"))) == "Clarinet in A")
        #expect(match("Clarinet", in: library, hint: .exact(nil)) == "Clarinet")
        #expect(try match("Clarinet", in: library, hint: .pitchClass(PitchClass(stringValue: "A"))) == "Clarinet in A")
    }

    @Test
    func hint_breaksTie() throws {
        let library = try [makeInstrument("Clarinet in A",
                                          profile: Instrument.Profile(transposition: makeTransposition("-m3"))),
                           makeInstrument("Clarinet in B♭",
                                          profile: Instrument.Profile(transposition: makeTransposition("-M2")))]

        #expect(match("Clarinet", in: library) == nil)
        #expect(try match("Clarinet", in: library, hint: .exact(makeTransposition("-M2"))) == "Clarinet in B♭")
        #expect(try match("Clarinet", in: library, hint: .pitchClass(PitchClass(stringValue: "A"))) == "Clarinet in A")
    }

    @Test
    func hint_rulesOut() throws {
        let library = try [makeInstrument("Violin")]

        #expect(try match("Violin", in: library, hint: .exact(makeTransposition("-M2"))) == nil)
    }

    @Test
    func match_keepsOrigin() {
        var violin = InstrumentCatalog.Entry.violin.instrument()

        violin.rename(to: "Baroque Violin")

        let matched = InstrumentMatcher(library: [libraryEntry(violin)]).match(names: ["baroque violin 2"],
                                                                               soundID: nil,
                                                                               transposition: nil)

        #expect(matched?.definition == violin)
        #expect(matched?.libraryID == "library-1")
    }

    @Test
    func matches_listsEveryTie() throws {
        let library = try [makeInstrument("Clarinet in B♭"),
                           makeInstrument("Serpent"),
                           makeInstrument("Clarinet in A")]

        #expect(matchingNames("Clarinet", in: library) == ["Clarinet in B♭", "Clarinet in A"])
        #expect(matchingNames("Serpent", in: library) == ["Serpent"])
        #expect(matchingNames("Kazoo", in: library).isEmpty)
    }

    @Test
    func name_exactBeatsNormalized() throws {
        let library = try [makeInstrument("Synth 1"), makeInstrument("Synth 2")]

        #expect(match("Synth 2", in: library) == "Synth 2")
        #expect(match("Synth", in: library) == nil)
    }

    @Test
    func name_firstThatMatchesDecides() throws {
        let library = try [makeInstrument("Serpent"), makeInstrument("Shawm")]

        #expect(match("Kazoo", "Shawm", in: library) == "Shawm")
        #expect(match("Serpent", "Shawm", in: library) == "Serpent")
        #expect(match("Kazoo", in: library) == nil)
        #expect(match("", in: library) == nil)
        #expect(match(in: library) == nil)
    }

    @Test(arguments: ["Viola d'amore",
                      "viola D'Amore",
                      "Viola d'amore 2",
                      "Viola d'amore II",
                      "Viola d'amore (solo)",
                      "Violas d'amore",
                      "Va. d'am.",
                      "Va. d'am. 1"])
    func name_normalized(name: String) throws {
        let library = try [makeInstrument("Viola d'amore", shortName: "Va. d'am."),
                           makeInstrument("Serpent")]

        #expect(match(name, in: library) == "Viola d'amore")
    }

    @Test
    func name_tieStopsAtFirstThatMatches() throws {
        let library = try [makeInstrument("Clarinet in A"),
                           makeInstrument("Clarinet in B♭"),
                           makeInstrument("Serpent")]

        #expect(match("Clarinet", "Serpent", in: library) == nil)
    }

    @Test
    func name_withoutPitch() throws {
        let aClarinet = try makeInstrument("Clarinet in A")

        #expect(match("Clarinet", in: [aClarinet]) == "Clarinet in A")
        #expect(match("Clarinet in Bb", in: [aClarinet]) == nil)
        #expect(try match("Clarinet", in: [aClarinet, makeInstrument("Clarinet")]) == "Clarinet")
        #expect(try match("Violin", in: [makeInstrument("Violin in scordatura")]) == nil)
    }

    @Test
    func name_withoutPitchOrParentheses() throws {
        let library = try [makeInstrument("Clarinet in A")]

        #expect(match("Clarinet (solo)", in: library) == "Clarinet in A")
        #expect(match("Clarinets", in: library) == "Clarinet in A")
    }

    @Test
    func soundID_neverMatches() throws {
        let soundID = try #require(Instrument.SoundID(stringValue: "strings.violin"))
        let library = [InstrumentCatalog.Entry.violin.instrument()]

        #expect(match("Fiddle", in: library, soundID: soundID) == nil)
    }

    @Test
    func tie() throws {
        #expect(try match("Clarinet", in: [makeInstrument("Clarinet in A"), makeInstrument("Clarinet in B♭")]) == nil)
        #expect(try match("VIOLIN", in: [makeInstrument("Violin"), makeInstrument("violin")]) == nil)
        #expect(try match("Vln.", in: [makeInstrument("Violin", shortName: "Vln."), makeInstrument("Violino", shortName: "Vln.")]) == nil)
    }

    @Test
    func voices() throws {
        let vocals = try #require(Instrument.SoundID(stringValue: "voice.vocals"))
        let library = try [makeInstrument("Bass",
                                          profile: Instrument.Profile(family: .voice)),
                           makeInstrument("Organ")]

        #expect(match("Bass", in: library) == nil)
        #expect(match("Bass", in: library, isChoral: true) == "Bass")
        #expect(match("Bass", in: library, soundID: vocals) == "Bass")
        #expect(match("Organ", in: library, soundID: vocals) == nil)
        #expect(match("Organ", in: library, isChoral: true) == "Organ")
    }
}
