// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import IvorTiming
import IvorTuning
import Testing

struct HarpPedalRulesTests {
}

// MARK: -

extension HarpPedalRulesTests {
    @Test
    func codingRoundTrip() throws {
        let rules = HarpPedalRules(changeTime: positiveSeconds(4),
                                   samePedalTime: positiveSeconds(1, 2),
                                   midLowRingTime: positiveSeconds(5),
                                   midRingTime: positiveSeconds(3),
                                   highRingTime: positiveSeconds(2),
                                   wireRingTime: positiveSeconds(8),
                                   wireStringTop: .c3)

        #expect(try IvorInstrumentTests.codingRoundTrip(rules) == rules)
    }

    @Test
    func defaultChangeTime() {
        #expect(HarpPedalRules.defaultChangeTime == positiveSeconds(3))
    }

    @Test
    func defaultHighRingTime() {
        #expect(HarpPedalRules.defaultHighRingTime == positiveSeconds(1))
    }

    @Test
    func defaultMidLowRingTime() {
        #expect(HarpPedalRules.defaultMidLowRingTime == positiveSeconds(4))
    }

    @Test
    func defaultMidRingTime() {
        #expect(HarpPedalRules.defaultMidRingTime == positiveSeconds(2))
    }

    @Test
    func defaultSamePedalTime() {
        #expect(HarpPedalRules.defaultSamePedalTime == positiveSeconds(1))
    }

    @Test
    func defaultWireRingTime() {
        #expect(HarpPedalRules.defaultWireRingTime == positiveSeconds(11))
    }

    @Test
    func defaultWireStringTop() {
        #expect(HarpPedalRules.defaultWireStringTop == .g2)
    }

    @Test
    func equality() {
        let rules = HarpPedalRules()

        #expect(rules == HarpPedalRules(changeTime: positiveSeconds(3)))
    }

    @Test
    func hashable() {
        let rules: Set = [HarpPedalRules(), HarpPedalRules(), HarpPedalRules(wireStringTop: .c3)]

        #expect(rules.count == 2)
    }

    @Test
    func inequality() {
        #expect(HarpPedalRules() != HarpPedalRules(changeTime: positiveSeconds(2)))
    }

    @Test
    func init_customValues() {
        let rules = HarpPedalRules(changeTime: positiveSeconds(4),
                                   samePedalTime: positiveSeconds(1, 2),
                                   midLowRingTime: positiveSeconds(5),
                                   midRingTime: positiveSeconds(3),
                                   highRingTime: positiveSeconds(2),
                                   wireRingTime: positiveSeconds(8),
                                   wireStringTop: .c3)

        #expect(rules.changeTime == positiveSeconds(4))
        #expect(rules.samePedalTime == positiveSeconds(1, 2))
        #expect(rules.midLowRingTime == positiveSeconds(5))
        #expect(rules.midRingTime == positiveSeconds(3))
        #expect(rules.highRingTime == positiveSeconds(2))
        #expect(rules.wireRingTime == positiveSeconds(8))
        #expect(rules.wireStringTop == .c3)
    }

    @Test
    func init_defaults() {
        let rules = HarpPedalRules()

        #expect(rules.changeTime == HarpPedalRules.defaultChangeTime)
        #expect(rules.samePedalTime == HarpPedalRules.defaultSamePedalTime)
        #expect(rules.midLowRingTime == HarpPedalRules.defaultMidLowRingTime)
        #expect(rules.midRingTime == HarpPedalRules.defaultMidRingTime)
        #expect(rules.highRingTime == HarpPedalRules.defaultHighRingTime)
        #expect(rules.wireRingTime == HarpPedalRules.defaultWireRingTime)
        #expect(rules.wireStringTop == HarpPedalRules.defaultWireStringTop)
    }

    @Test
    func properties_areSettable() {
        var rules = HarpPedalRules()

        rules.changeTime = positiveSeconds(5)
        rules.wireStringTop = .e2

        #expect(rules.changeTime == positiveSeconds(5))
        #expect(rules.wireStringTop == .e2)
    }

    @Test
    func register_limitsGoByLetterAndOctave() {
        let rules = HarpPedalRules()

        #expect(rules.register(of: HarpString("G♯2")) == .wire)
        #expect(rules.register(of: HarpString("A♭2")) == .midLow)
        #expect(rules.register(of: HarpString("C♯4")) == .midLow)
        #expect(rules.register(of: HarpString("D♭4")) == .mid)
        #expect(rules.register(of: HarpString("C♯6")) == .mid)
        #expect(rules.register(of: HarpString("D♭6")) == .high)
        #expect(rules.register(of: HarpString("G7")) == .high)
    }

    @Test
    func register_wireStringsComeFirst() {
        let rules = HarpPedalRules(wireStringTop: "E4")

        #expect(rules.register(of: HarpString("C4")) == .wire)
        #expect(rules.register(of: HarpString("E4")) == .wire)
        #expect(rules.register(of: HarpString("F4")) == .mid)
    }

    @Test
    func ringTime_isItsRegisters() {
        let rules = HarpPedalRules(midLowRingTime: positiveSeconds(5),
                                   midRingTime: positiveSeconds(3),
                                   highRingTime: positiveSeconds(2),
                                   wireRingTime: positiveSeconds(8))

        #expect(rules.ringTime(of: HarpString("G2")) == positiveSeconds(8))
        #expect(rules.ringTime(of: HarpString("A2")) == positiveSeconds(5))
        #expect(rules.ringTime(of: HarpString("D4")) == positiveSeconds(3))
        #expect(rules.ringTime(of: HarpString("D6")) == positiveSeconds(2))
        #expect(HarpPedalRules.Register.allCases.map(rules.ringTime(in:)) == [positiveSeconds(8),
                                                                              positiveSeconds(5),
                                                                              positiveSeconds(3),
                                                                              positiveSeconds(2)])
    }
}
