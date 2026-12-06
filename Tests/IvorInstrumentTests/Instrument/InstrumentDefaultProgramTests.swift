// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentDefaultProgramTests {
}

// MARK: -

extension InstrumentDefaultProgramTests {
    @Test
    func codingRoundTrip() throws {
        let withBank = try makeProgram(128, bank: 16_383)
        let withoutBank = try makeProgram(1)

        #expect(try IvorInstrumentTests.codingRoundTrip(withBank) == withBank)
        #expect(try IvorInstrumentTests.codingRoundTrip(withoutBank) == withoutBank)
    }

    @Test(arguments: [#"{"program":0}"#,
                      #"{"program":129}"#,
                      #"{"program":1,"bank":-1}"#,
                      #"{"program":1,"bank":16384}"#])
    func decode_outOfRangeThrows(json: String) {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.DefaultProgram.self, json)
        }
    }

    @Test
    func encode() throws {
        #expect(try encodedJSON(makeProgram(72)) == #"{"program":72}"#)
        #expect(try encodedJSON(makeProgram(72, bank: 130)) == #"{"bank":130,"program":72}"#)
    }

    @Test
    func init_bankBounds() {
        #expect(Instrument.DefaultProgram(program: 1, bank: 0)?.bank == 0)
        #expect(Instrument.DefaultProgram(program: 1, bank: 16_383)?.bank == 16_383)
        #expect(Instrument.DefaultProgram(program: 1, bank: -1) == nil)
        #expect(Instrument.DefaultProgram(program: 1, bank: 16_384) == nil)
    }

    @Test
    func init_noBank() {
        let program = Instrument.DefaultProgram(program: 41)

        #expect(program?.program == 41)
        #expect(program?.bank == nil)
    }

    @Test
    func init_programBounds() {
        #expect(Instrument.DefaultProgram(program: 1)?.program == 1)
        #expect(Instrument.DefaultProgram(program: 128)?.program == 128)
        #expect(Instrument.DefaultProgram(program: 0) == nil)
        #expect(Instrument.DefaultProgram(program: 129) == nil)
    }
}
