// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentLibraryIDTests {
}

// MARK: -

extension InstrumentLibraryIDTests {
    @Test(arguments: ["", "two words", "é", "tab\tbed", String(repeating: "x", count: 41)])
    func invalid(_ stringValue: String) {
        #expect(Instrument.LibraryID(stringValue: stringValue) == nil)
    }

    @Test(arguments: ["I$0123456789abcdefABCDEF", "x", String(repeating: "x", count: 40)])
    func valid(_ stringValue: String) {
        #expect(Instrument.LibraryID(stringValue: stringValue)?.stringValue == stringValue)
    }
}
