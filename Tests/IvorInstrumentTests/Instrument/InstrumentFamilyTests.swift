// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentFamilyTests {
}

// MARK: -

extension InstrumentFamilyTests {
    @Test
    func allCases_scoreOrder() {
        #expect(Instrument.Family.allCases == [.woodwind,
                                               .brass,
                                               .percussion,
                                               .keyboard,
                                               .pluckedString,
                                               .bowedString,
                                               .voice,
                                               .electronic])
    }

    @Test
    func codingRoundTrip() throws {
        for family in Instrument.Family.allCases {
            #expect(try IvorInstrumentTests.codingRoundTrip(family) == family)
        }
    }

    @Test
    func decode_unknownThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Family.self, #""strings""#)
        }
    }

    @Test
    func encode() throws {
        #expect(try encodedJSON(Instrument.Family.pluckedString) == #""pluckedString""#)
    }
}
