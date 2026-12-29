// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing

struct HarpPedalRulesRegisterTests {
}

// MARK: -

extension HarpPedalRulesRegisterTests {
    @Test
    func allCases_lowestFirst() {
        #expect(HarpPedalRules.Register.allCases == [.wire, .midLow, .mid, .high])
    }

    @Test
    func hashable() {
        #expect(Set(HarpPedalRules.Register.allCases + HarpPedalRules.Register.allCases).count == 4)
    }
}
