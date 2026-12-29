// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentPolyphonyTests {
}

// MARK: -

extension InstrumentPolyphonyTests {
    @Test
    func codable_encodesNumber() throws {
        #expect(try encodedJSON([Instrument.Polyphony(6)]) == "[6]")
        #expect(try JSONDecoder().decode([Instrument.Polyphony].self, from: Data("[6]".utf8)) == [6])
    }

    @Test
    func codable_rejectsZero() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode([Instrument.Polyphony].self, from: Data("[0]".utf8))
        }
    }

    @Test
    func init_atLeastOne() {
        #expect(Instrument.Polyphony(uintValue: 0) == nil)
        #expect(Instrument.Polyphony(uintValue: 1)?.uintValue == 1)
    }

    @Test
    func isValid() {
        #expect(!Instrument.Polyphony.isValid(0))
        #expect(Instrument.Polyphony.isValid(1))
        #expect(Instrument.Polyphony.isValid(.max))
    }
}
