// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import IvorTuning
import Testing

struct InstrumentTranspositionTests {
}

// MARK: -

extension InstrumentTranspositionTests {
    @Test
    func coding_roundTrip() throws {
        let transposition = try makeTransposition("-M9")

        #expect(try codingRoundTrip(transposition) == transposition)
    }

    @Test
    func decode_invalidThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Transposition.self, #""M2""#)
        }
    }

    @Test
    func description() throws {
        #expect(try makeTransposition("+P8").description == "+P8")
    }

    @Test
    func encode() throws {
        #expect(try encodedJSON(makeTransposition("-M2")) == #""-M2""#)
    }

    @Test
    func initDirectedInterval() throws {
        let interval = try #require(Interval(plain: "M2"))
        let down = DirectedInterval(interval: interval,
                                    direction: .descending)

        #expect(Instrument.Transposition(down)?.stringValue == "-M2")
    }

    @Test
    func initDirectedInterval_unisonIsNil() {
        let unison = DirectedInterval(interval: Interval.unison,
                                      direction: .same)

        #expect(Instrument.Transposition(unison) == nil)
    }

    @Test(arguments: [("-M2", "-M2"),
                      ("+P8", "+P8"),
                      ("−M9", "-M9"),
                      ("-M16", "-M16"),
                      ("+P15", "+P15"),
                      ("+A1", "+A1")])
    func initStringValue(text: String,
                         expected: String) throws {
        #expect(try makeTransposition(text).stringValue == expected)
    }

    @Test(arguments: [("", Instrument.Transposition.ParseError.empty),
                      ("M2", .missingSign("M2")),
                      ("+X2", .invalidInterval("+X2")),
                      ("-", .invalidInterval("-")),
                      ("+P1", .unison("+P1"))])
    func initStringValue_throws(text: String,
                                error: Instrument.Transposition.ParseError) {
        #expect(throws: error) {
            try Instrument.Transposition(stringValue: text)
        }
    }

    @Test
    func inverse() throws {
        let transposition = try makeTransposition("-M2")

        #expect(transposition.inverse.direction == .ascending)
        #expect(transposition.inverse.interval == transposition.interval.interval)
    }

    @Test(arguments: [("-M2", -2),
                      ("+P8", 12),
                      ("-P4", -5),
                      ("+m3", 3),
                      ("-m3", -3),
                      ("-P5", -7),
                      ("-M6", -9),
                      ("-M9", -14),
                      ("-M13", -21),
                      ("-M16", -26),
                      ("+m7", 10),
                      ("+P15", 24),
                      ("+A4", 6),
                      ("-d5", -6),
                      ("+A1", 1),
                      ("+d8", 11),
                      ("+AA4", 7),
                      ("-dd5", -5),
                      ("+dd3", 1),
                      ("+AAA4", 8),
                      ("-ddd5", -4),
                      ("+AAAA4", 9),
                      ("-dddd5", -3)])
    func semitones(text: String,
                   expected: Int) throws {
        #expect(try makeTransposition(text).semitones == expected)
    }
}
