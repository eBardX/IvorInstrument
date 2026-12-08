// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import IvorTuning
import Testing

struct InstrumentRangesSpanTests {
}

// MARK: -

extension InstrumentRangesSpanTests {
    @Test
    func codingRoundTrip() throws {
        for text in ["E3...C7", "B♭1", "C-1...G9"] {
            let value = try span(text)

            #expect(try IvorInstrumentTests.codingRoundTrip(value) == value)
        }
    }

    @Test
    func decode_invalidThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Ranges.Span.self, #""C7...E3""#)
        }
    }

    @Test
    func description() throws {
        #expect(try span("E3...C7").description == "E3...C7")
    }

    @Test
    func encode() throws {
        #expect(try encodedJSON(span("E3...C7")) == #""E3...C7""#)
        #expect(try encodedJSON(span("B♭1")) == #""B♭1""#)
    }

    @Test
    func initLowestHighest() throws {
        let value = try Instrument.Ranges.Span(lowest: pitch("E3"),
                                               highest: pitch("C7"))

        #expect(value.lowest == pitch("E3"))
        #expect(value.highest == pitch("C7"))
        #expect(!value.isSinglePitch)
    }

    @Test
    func initLowestHighest_comparesByHeight() throws {
        // C𝄪4 sorts before D♭4 by notation, but sounds higher.
        #expect(throws: Instrument.Ranges.ValidationError.self) {
            try Instrument.Ranges.Span(lowest: pitch("Cx4"),
                                       highest: pitch("Db4"))
        }

        let value = try Instrument.Ranges.Span(lowest: pitch("Db4"),
                                               highest: pitch("Cx4"))

        #expect(value.lowest == pitch("Db4"))
    }

    @Test
    func initLowestHighest_enharmonicEndsThrows() {
        #expect(throws: Instrument.Ranges.ValidationError.enharmonicEnds(lowest: pitch("B#3"), highest: pitch("C4"))) {
            try Instrument.Ranges.Span(lowest: pitch("B#3"),
                                       highest: pitch("C4"))
        }
    }

    @Test
    func initLowestHighest_equalIsSinglePitch() throws {
        let value = try Instrument.Ranges.Span(lowest: pitch("Bb1"),
                                               highest: pitch("Bb1"))

        #expect(value.isSinglePitch)
        #expect(value.stringValue == "B♭1")
    }

    @Test
    func initLowestHighest_invertedThrows() {
        #expect(throws: Instrument.Ranges.ValidationError.invertedSpan(lowest: pitch("C7"), highest: pitch("E3"))) {
            try Instrument.Ranges.Span(lowest: pitch("C7"),
                                       highest: pitch("E3"))
        }
    }

    @Test
    func initPitch() {
        let value = Instrument.Ranges.Span(pitch("E1"))

        #expect(value.lowest == pitch("E1"))
        #expect(value.highest == pitch("E1"))
        #expect(value.isSinglePitch)
    }

    @Test
    func initStringValue_invalidSpanThrows() {
        #expect(throws: Instrument.Ranges.ValidationError.enharmonicEnds(lowest: pitch("B#3"), highest: pitch("C4"))) {
            try span("B♯3...C4")
        }
    }

    @Test(arguments: ["",
                      "E3-C7",
                      "E3–C7",
                      "E3..C7",
                      "E3...",
                      "...C7",
                      "E3...C7...D7",
                      "B♭1...B♭1",
                      "Bb1",
                      "E♮3",
                      "H3"])
    func initStringValue_invalidThrows(text: String) {
        #expect(throws: Instrument.Ranges.ValidationError.invalidSpan(text)) {
            try span(text)
        }
    }

    @Test(arguments: ["E3...C7", "B♭1", "F♯2...C6", "C𝄫4...C𝄪4", "C-1...C0"])
    func initStringValue_roundTrip(text: String) throws {
        #expect(try span(text).stringValue == text)
    }
}
