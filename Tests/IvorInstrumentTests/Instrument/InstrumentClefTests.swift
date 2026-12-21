// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import IvorTuning
import Testing

struct InstrumentClefTests {
}

// MARK: -

extension InstrumentClefTests {
    @Test
    func allCases_order() {
        #expect(Instrument.Clef.allCases == [.treble, .treble8vb, .alto, .tenor, .bass, .percussion])
    }

    @Test
    func codable() throws {
        for clef in Instrument.Clef.allCases {
            #expect(try codingRoundTrip(clef) == clef)
        }
    }

    @Test
    func decode_unknownRawValueThrows() {
        #expect(throws: DecodingError.self) {
            try decodeJSON(Instrument.Clef.self, #""soprano""#)
        }
    }

    @Test
    func rawValues() {
        #expect(Instrument.Clef.allCases.map(\.rawValue) == ["treble", "treble8vb", "alto", "tenor", "bass", "percussion"])
    }

    @Test
    func staffPosition_everyLetter() throws {
        let positions = try ["C4", "D4", "E4", "F4", "G4", "A4", "B4", "C5"].map {
            try Instrument.Clef.treble.staffPosition(of: Pitch(stringValue: $0))
        }

        #expect(positions == [-2, -1, 0, 1, 2, 3, 4, 5])
    }

    @Test
    func staffPosition_ledgerLinesAndSpelling() throws {
        #expect(Instrument.Clef.treble.staffPosition(of: .c4) == -2)
        #expect(Instrument.Clef.treble.staffPosition(of: .c6) == 12)
        #expect(Instrument.Clef.bass.staffPosition(of: .c4) == 10)
        #expect(Instrument.Clef.alto.staffPosition(of: .c4) == 4)

        let bSharp3 = try Pitch(stringValue: "B♯3")

        #expect(Instrument.Clef.treble.staffPosition(of: bSharp3) == -3)
    }

    @Test(arguments: [(Instrument.Clef.treble, Pitch.e4, Pitch.f5),
                      (.treble8vb, .e3, .f4),
                      (.alto, .f3, .g4),
                      (.tenor, .d3, .e4),
                      (.bass, .g2, .a3),
                      (.percussion, .e4, .f5)])
    func staffPosition_linesAtBottomAndTop(clef: Instrument.Clef,
                                           bottom: Pitch,
                                           top: Pitch) {
        #expect(clef.staffPosition(of: bottom) == 0)
        #expect(clef.staffPosition(of: top) == 8)
    }
}
