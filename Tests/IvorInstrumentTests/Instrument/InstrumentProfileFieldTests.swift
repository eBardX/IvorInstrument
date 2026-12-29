// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing

struct InstrumentProfileFieldTests {
}

// MARK: -

extension InstrumentProfileFieldTests {
    @Test
    func allCases() {
        #expect(Instrument.Profile.Field.allCases == [.changeTime,
                                                      .clefs,
                                                      .defaultProgram,
                                                      .family,
                                                      .harpPedalRules,
                                                      .isPedalHarp,
                                                      .maximumPolyphony,
                                                      .pedals,
                                                      .ranges,
                                                      .soundID,
                                                      .transposition])
    }

    @Test
    func hashable() {
        #expect(Set(Instrument.Profile.Field.allCases + Instrument.Profile.Field.allCases).count == 11)
    }
}
