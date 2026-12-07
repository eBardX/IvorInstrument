// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import IvorTuning
import Testing

struct InstrumentCatalogTranspositionHintTests {
}

// MARK: -

extension InstrumentCatalogTranspositionHintTests {
    @Test
    func equality() throws {
        let clarinet = try makeTransposition("-M2")
        let bFlat = PitchClass(letter: .b,
                               accidental: .flat)

        #expect(InstrumentCatalog.TranspositionHint.exact(clarinet) == .exact(clarinet))
        #expect(InstrumentCatalog.TranspositionHint.pitchClass(bFlat) == .pitchClass(bFlat))
    }

    @Test
    func exactNil_differsFromExact() throws {
        #expect(try InstrumentCatalog.TranspositionHint.exact(nil) != .exact(makeTransposition("-M2")))
    }

    @Test
    func hashable() throws {
        let bFlat = PitchClass(letter: .b,
                               accidental: .flat)
        let hints: Set<InstrumentCatalog.TranspositionHint> = try [.exact(nil),
                                                                   .exact(nil),
                                                                   .exact(makeTransposition("-M2")),
                                                                   .pitchClass(bFlat),
                                                                   .pitchClass(bFlat)]

        #expect(hints.count == 3)
    }

    @Test
    func inequality_differentCases() throws {
        let hint = try InstrumentCatalog.TranspositionHint.exact(makeTransposition("-M2"))
        let cNatural = PitchClass(letter: .c,
                                  accidental: .natural)

        #expect(hint != .pitchClass(cNatural))
    }
}
