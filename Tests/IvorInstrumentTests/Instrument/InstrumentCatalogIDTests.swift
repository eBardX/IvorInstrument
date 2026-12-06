// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCatalogIDTests {
}

// MARK: -

extension InstrumentCatalogIDTests {
    @Test
    func codingRoundTrip() throws {
        let catalogID: Instrument.CatalogID = "clarinet-in-b-flat"

        #expect(try IvorInstrumentTests.codingRoundTrip(catalogID) == catalogID)
        #expect(try encodedJSON(catalogID) == #""clarinet-in-b-flat""#)
    }

    @Test(arguments: ["flute",
                      "clarinet-in-b-flat",
                      "five-string-double-bass",
                      "a1",
                      "horn-in-f",
                      String(repeating: "a", count: 40)])
    func isValid_accepts(stringValue: String) {
        #expect(Instrument.CatalogID.isValid(stringValue))
        #expect(Instrument.CatalogID(stringValue: stringValue)?.stringValue == stringValue)
    }

    @Test(arguments: ["",
                      "Flute",
                      "5-string-bass",
                      "-flute",
                      "flute-",
                      "alto--flute",
                      "alto flute",
                      "alto.flute",
                      "alto_flute",
                      String(repeating: "a", count: 41)])
    func isValid_rejects(stringValue: String) {
        #expect(!Instrument.CatalogID.isValid(stringValue))
        #expect(Instrument.CatalogID(stringValue: stringValue) == nil)
    }

    @Test
    func maximumLength() {
        #expect(Instrument.CatalogID.maximumLength == 40)
    }
}
