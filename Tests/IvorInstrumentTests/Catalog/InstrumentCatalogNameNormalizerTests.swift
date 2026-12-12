// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing

struct InstrumentCatalogNameNormalizerTests {
}

// MARK: -

extension InstrumentCatalogNameNormalizerTests {
    @Test(arguments: [("Horn in F", "Horn"),
                      ("Piccolo Trumpet in B♭", "Piccolo Trumpet"),
                      ("Violin", "Violin"),
                      ("English Horn", "English Horn")])
    func baseName(name: String,
                  expected: String) {
        #expect(InstrumentCatalog.NameNormalizer.baseName(of: name) == expected)
    }

    @Test(arguments: [("Tpt. (V2k)", ["tpt (v2k)", "tpt"]),
                      ("Clarinets in Bb", ["clarinets b♭", "clarinet b♭"]),
                      ("Double Basses", ["double basses", "double bass"]),
                      ("Oboe", ["oboe"]),
                      ("Bass", ["bass"]),
                      ("(V2k)", ["(v2k)"]),
                      ("", [])])
    func keys(name: String,
              expected: [String]) {
        #expect(InstrumentCatalog.NameNormalizer.keys(for: name) == expected)
    }

    @Test(arguments: [("Clarinet in B♭", "clarinet b♭"),
                      ("Clarinet in Bb", "clarinet b♭"),
                      ("clarinet in B-flat", "clarinet b♭"),
                      ("Clarinet in B flat", "clarinet b♭"),
                      ("CLARINET B♭ 1", "clarinet b♭"),
                      ("Clarinet in Bb 2.", "clarinet b♭"),
                      ("Horn in Eb II", "horn e♭"),
                      ("Horn in F#", "horn f♯"),
                      ("Horn in F sharp", "horn f♯"),
                      ("Flügelhorn", "flugelhorn"),
                      ("Violin I", "violin"),
                      ("Violin", "violin"),
                      ("Cl.", "cl"),
                      ("E♭ Cl.", "e♭ cl"),
                      ("Trumpet in B", "trumpet b"),
                      ("  Oboe   d'Amore ", "oboe d'amore"),
                      ("1", "1"),
                      ("", "")])
    func normalized(name: String,
                    expected: String) {
        #expect(InstrumentCatalog.NameNormalizer.normalized(name) == expected)
    }
}
