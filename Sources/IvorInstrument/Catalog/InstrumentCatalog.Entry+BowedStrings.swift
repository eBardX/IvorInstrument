// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Cello (`cello`), sounding as General MIDI program 43 (Cello) by default.
    ///
    /// The possible range’s top, C6, is deliberate, though it flags notes in Beethoven’s op. 133.
    public static let cello = Self(catalogID: "cello",
                                   name: "Cello",
                                   shortName: "Vc.",
                                   alternativeNames: ["Violoncello", "Vlc."],
                                   family: .bowedString,
                                   soundID: "strings.cello",
                                   program: 43,
                                   ranges: "C2...C6 | C2...A5 | C2...A4",
                                   clefs: [.bass, .tenor, .treble])

    /// Double Bass (`double-bass`), sounding as General MIDI program 44 (Contrabass) by default.
    public static let doubleBass = Self(catalogID: "double-bass",
                                        name: "Double Bass",
                                        shortName: "Cb.",
                                        alternativeNames: ["Contrabass", "D. B."],
                                        family: .bowedString,
                                        soundID: "strings.contrabass",
                                        program: 44,
                                        transposition: "-P8",
                                        ranges: "E2...G5 | E2...D5 | E2...E4",
                                        clefs: [.bass, .tenor, .treble],
                                        isPrimary: true)

    /// Viola (`viola`), sounding as General MIDI program 42 (Viola) by default.
    public static let viola = Self(catalogID: "viola",
                                   name: "Viola",
                                   shortName: "Vla.",
                                   alternativeNames: ["Va."],
                                   family: .bowedString,
                                   soundID: "strings.viola",
                                   program: 42,
                                   ranges: "C3...A6 | C3...E6 | C3...G5",
                                   clefs: [.alto, .treble])

    /// Violin (`violin`), sounding as General MIDI program 41 (Violin) by default.
    ///
    /// Above E7 the possible range is mostly harmonics.
    public static let violin = Self(catalogID: "violin",
                                    name: "Violin",
                                    shortName: "Vln.",
                                    alternativeNames: ["Vn.", "Vl."],
                                    family: .bowedString,
                                    soundID: "strings.violin",
                                    program: 41,
                                    ranges: "G3...A7 | G3...C7 | G3...D6",
                                    clefs: [.treble])

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let bowedStrings: [Self] = [violin,
                                                viola,
                                                cello,
                                                doubleBass]
}
