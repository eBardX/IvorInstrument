// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing

struct InstrumentProfileFieldTests {
}

// MARK: -

extension InstrumentProfileFieldTests {
    @Test
    func allCases() {
        #expect(Instrument.Profile.Field.allCases == [.clefs,
                                                      .defaultProgram,
                                                      .family,
                                                      .harpPedalRules,
                                                      .isPedalHarp,
                                                      .pedals,
                                                      .ranges,
                                                      .soundID,
                                                      .transposition])
    }

    @Test
    func hashable() {
        #expect(Set(Instrument.Profile.Field.allCases + Instrument.Profile.Field.allCases).count == 9)
    }
}
