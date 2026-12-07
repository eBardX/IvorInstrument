// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentProfileTests {
}

// MARK: -

extension InstrumentProfileTests {
    @Test
    func codingRoundTrip_full() throws {
        let profile = try Instrument.Profile(family: .brass,
                                             soundID: "brass.french-horn",
                                             defaultProgram: makeProgram(61, bank: 3))

        #expect(try codingRoundTrip(profile) == profile)
    }

    @Test
    func codingRoundTrip_withTransposition() throws {
        let profile = try Instrument.Profile(family: .woodwind,
                                             soundID: "wind.reed.clarinet.bflat",
                                             defaultProgram: makeProgram(72),
                                             transposition: makeTransposition("-M2"))

        #expect(try codingRoundTrip(profile) == profile)
    }

    @Test
    func decode_invalidSoundIDThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Profile.self, #"{"soundID":"Brass French Horn"}"#)
        }
    }

    @Test
    func decode_invalidTranspositionThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Profile.self, #"{"transposition":"+P1"}"#)
        }
    }

    @Test
    func decode_withoutTransposition() throws {
        let profile = try decodeJSON(Instrument.Profile.self, #"{"family":"woodwind"}"#)

        #expect(profile.transposition == nil)
    }

    @Test
    func differingFields() throws {
        let base = try Instrument.Profile(family: .brass,
                                          soundID: "brass.french-horn",
                                          defaultProgram: makeProgram(61),
                                          transposition: makeTransposition("-P5"))

        var other = base

        #expect(base.differingFields(from: other).isEmpty)

        other.transposition = try makeTransposition("-M6")
        other.defaultProgram = nil

        #expect(base.differingFields(from: other) == [.transposition, .defaultProgram])

        #expect(base.differingFields(from: Instrument.Profile()) == Set(Instrument.Profile.Field.allCases))
    }

    @Test
    func encode_empty() throws {
        #expect(try encodedJSON(Instrument.Profile()) == "{}")
    }

    @Test
    func encode_full() throws {
        let profile = try Instrument.Profile(family: .bowedString,
                                             soundID: "strings.violin",
                                             defaultProgram: makeProgram(41))

        #expect(try encodedJSON(profile) == #"{"defaultProgram":{"program":41},"family":"bowedString","soundID":"strings.violin"}"#)
    }

    @Test
    func encode_withTransposition() throws {
        let profile = try Instrument.Profile(family: .pluckedString,
                                             transposition: makeTransposition("-P8"))

        #expect(try encodedJSON(profile) == #"{"family":"pluckedString","transposition":"-P8"}"#)
    }

    @Test
    func equality_differsByEachField() throws {
        let base = try Instrument.Profile(family: .brass,
                                          soundID: "brass.tuba",
                                          defaultProgram: makeProgram(59))

        var other = base

        other.family = .woodwind

        #expect(other != base)

        other = base
        other.soundID = "brass.euphonium"

        #expect(other != base)

        other = base
        other.defaultProgram = try makeProgram(59, bank: 1)

        #expect(other != base)

        other = base
        other.transposition = try makeTransposition("-P8")

        #expect(other != base)
    }

    @Test
    func isEmpty() throws {
        #expect(Instrument.Profile().isEmpty)
        #expect(!Instrument.Profile(family: .voice).isEmpty)
        #expect(!Instrument.Profile(soundID: "voice.alto").isEmpty)
        #expect(try !Instrument.Profile(defaultProgram: makeProgram(54)).isEmpty)
        #expect(try !Instrument.Profile(transposition: makeTransposition("+P8")).isEmpty)
    }
}
