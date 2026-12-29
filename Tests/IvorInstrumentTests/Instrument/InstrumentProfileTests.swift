// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import IvorTuning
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
    func codingRoundTrip_withChangeTime() throws {
        let profile = Instrument.Profile(changeTime: positiveSeconds(8))

        #expect(try codingRoundTrip(profile) == profile)
        #expect(profile.changeTime != nil)
    }

    @Test
    func codingRoundTrip_withClefs() throws {
        let profile = Instrument.Profile(family: .bowedString,
                                         clefs: [.bass, .tenor, .treble])

        #expect(try codingRoundTrip(profile) == profile)
    }

    @Test
    func codingRoundTrip_withHarpPedalRules() throws {
        let profile = Instrument.Profile(family: .pluckedString,
                                         isPedalHarp: true,
                                         harpPedalRules: HarpPedalRules(changeTime: positiveSeconds(4),
                                                                        samePedalTime: positiveSeconds(1, 2),
                                                                        wireRingTime: positiveSeconds(8),
                                                                        wireStringTop: .c3))

        #expect(try codingRoundTrip(profile) == profile)
    }

    @Test
    func codingRoundTrip_withMaximumPolyphony() throws {
        let profile = Instrument.Profile(maximumPolyphony: 2)

        #expect(try encodedJSON(profile) == #"{"maximumPolyphony":2}"#)
        #expect(try codingRoundTrip(profile) == profile)
    }

    @Test
    func codingRoundTrip_withPedals() throws {
        for pedals: Set<Pedal> in [[], [.sustain], [.portamento, .sustain, .soft]] {
            let profile = Instrument.Profile(family: .keyboard,
                                             pedals: pedals)

            #expect(try codingRoundTrip(profile) == profile)
        }
    }

    @Test
    func codingRoundTrip_withRangesAndPedalHarp() throws {
        let profile = try Instrument.Profile(family: .pluckedString,
                                             soundID: "pluck.harp",
                                             defaultProgram: makeProgram(47),
                                             ranges: makeRanges("C♭1...G♯7"),
                                             isPedalHarp: true)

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
    func decode_invalidRangesThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Profile.self, #"{"ranges":{"possible":["C7...E3"]}}"#)
        }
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
    func decode_unknownClefThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Profile.self, #"{"clefs":["soprano"]}"#)
        }
    }

    @Test
    func decode_unknownPedalThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Profile.self, #"{"pedals":["damper"]}"#)
        }
    }

    @Test
    func decode_withoutClefsHasNone() throws {
        let profile = try decodeJSON(Instrument.Profile.self, #"{"family":"voice"}"#)

        #expect(profile.clefs.isEmpty)
    }

    @Test
    func decode_withoutPedalsHasAll() throws {
        let profile = try decodeJSON(Instrument.Profile.self, #"{"family":"keyboard"}"#)

        #expect(profile.pedals == Set(Pedal.allCases))
    }

    @Test
    func decode_withoutRangesOrPedalHarp() throws {
        let profile = try decodeJSON(Instrument.Profile.self, #"{"family":"pluckedString"}"#)

        #expect(profile.ranges == nil)
        #expect(!profile.isPedalHarp)
        #expect(profile.harpPedalRules == nil)
        #expect(profile.maximumPolyphony == nil)
        #expect(profile.changeTime == nil)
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
                                          transposition: makeTransposition("-P5"),
                                          ranges: makeRanges("F♯2...C6"),
                                          clefs: [.treble, .bass],
                                          pedals: [.sustain],
                                          isPedalHarp: true,
                                          harpPedalRules: HarpPedalRules(changeTime: positiveSeconds(4)),
                                          maximumPolyphony: 8,
                                          changeTime: positiveSeconds(8))

        var other = base

        #expect(base.differingFields(from: other).isEmpty)

        other.transposition = try makeTransposition("-M6")
        other.defaultProgram = nil

        #expect(base.differingFields(from: other) == [.transposition, .defaultProgram])

        other = base
        other.ranges = try makeRanges("F♯2...C6 | C3...A5")
        other.isPedalHarp = false

        #expect(base.differingFields(from: other) == [.ranges, .isPedalHarp])

        other = base
        other.harpPedalRules = nil

        #expect(base.differingFields(from: other) == [.harpPedalRules])

        other = base
        other.pedals = [.sustain, .soft]

        #expect(base.differingFields(from: other) == [.pedals])

        other = base
        other.clefs = [.bass, .treble]

        #expect(base.differingFields(from: other) == [.clefs])

        other = base
        other.maximumPolyphony = 6

        #expect(base.differingFields(from: other) == [.maximumPolyphony])

        other = base
        other.changeTime = nil

        #expect(base.differingFields(from: other) == [.changeTime])

        #expect(base.differingFields(from: Instrument.Profile()) == Set(Instrument.Profile.Field.allCases))
    }

    @Test
    func encode_clefsInPreferenceOrder() throws {
        let profile = Instrument.Profile(clefs: [.alto, .treble8vb, .percussion])

        #expect(try encodedJSON(profile) == #"{"clefs":["alto","treble8vb","percussion"]}"#)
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
    func encode_harpPedalRulesNilLeftOut() throws {
        let profile = Instrument.Profile(isPedalHarp: true)

        #expect(try encodedJSON(profile) == #"{"isPedalHarp":true}"#)
    }

    @Test
    func encode_noPedals() throws {
        #expect(try encodedJSON(Instrument.Profile(pedals: [])) == #"{"pedals":[]}"#)
    }

    @Test
    func encode_pedalHarpFalseLeftOut() throws {
        let profile = try Instrument.Profile(family: .pluckedString,
                                             ranges: makeRanges("E3...B5"))

        #expect(try encodedJSON(profile) == #"{"family":"pluckedString","ranges":{"possible":["E3...B5"]}}"#)
    }

    @Test
    func encode_pedalsInCaseOrder() throws {
        let profile = Instrument.Profile(pedals: [.portamento, .soft, .sostenuto, .sustain])

        #expect(try encodedJSON(profile) == #"{"pedals":["sustain","sostenuto","soft","portamento"]}"#)
    }

    @Test
    func encode_withChangeTime() throws {
        #expect(try encodedJSON(Instrument.Profile(changeTime: positiveSeconds(8))) == #"{"changeTime":8000000}"#)
    }

    @Test
    func encode_withHarpPedalRules() throws {
        let profile = Instrument.Profile(isPedalHarp: true,
                                         harpPedalRules: HarpPedalRules(wireStringTop: .c3))
        let times = #""changeTime":3000000,"highRingTime":1000000,"midLowRingTime":4000000,"midRingTime":2000000,"samePedalTime":1000000"#
        let rules = "{" + times + #","wireRingTime":11000000,"wireStringTop":"C♮3"}"#
        let json = #"{"harpPedalRules":"# + rules + #","isPedalHarp":true}"#

        #expect(try encodedJSON(profile) == json)
    }

    @Test
    func encode_withRangesAndPedalHarp() throws {
        let profile = try Instrument.Profile(family: .pluckedString,
                                             ranges: makeRanges("C♭1...G♯7"),
                                             isPedalHarp: true)

        #expect(try encodedJSON(profile) == #"{"family":"pluckedString","isPedalHarp":true,"ranges":{"possible":["C♭1...G♯7"]}}"#)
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

        other = base
        other.ranges = try makeRanges("D1...G4")

        #expect(other != base)

        other = base
        other.isPedalHarp = true

        #expect(other != base)

        other = base
        other.pedals = [.sustain]

        #expect(other != base)

        other = base
        other.clefs = [.bass]

        #expect(other != base)

        other = base
        other.harpPedalRules = HarpPedalRules()

        #expect(other != base)

        other = base
        other.maximumPolyphony = 1

        #expect(other != base)

        other = base
        other.changeTime = positiveSeconds(8)

        #expect(other != base)
    }

    @Test
    func isEmpty() throws {
        #expect(Instrument.Profile().isEmpty)
        #expect(!Instrument.Profile(family: .voice).isEmpty)
        #expect(!Instrument.Profile(soundID: "voice.alto").isEmpty)
        #expect(try !Instrument.Profile(defaultProgram: makeProgram(54)).isEmpty)
        #expect(try !Instrument.Profile(transposition: makeTransposition("+P8")).isEmpty)
        #expect(try !Instrument.Profile(ranges: makeRanges("A0...C8")).isEmpty)
        #expect(!Instrument.Profile(clefs: [.treble]).isEmpty)
        #expect(!Instrument.Profile(pedals: []).isEmpty)
        #expect(!Instrument.Profile(pedals: [.sustain]).isEmpty)
        #expect(Instrument.Profile(pedals: Set(Pedal.allCases)).isEmpty)
        #expect(!Instrument.Profile(isPedalHarp: true).isEmpty)
        #expect(!Instrument.Profile(maximumPolyphony: 1).isEmpty)
        #expect(!Instrument.Profile(changeTime: positiveSeconds(8)).isEmpty)
        #expect(!Instrument.Profile(harpPedalRules: HarpPedalRules()).isEmpty)
    }
}
