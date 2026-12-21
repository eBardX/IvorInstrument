// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Bass Trombone (`bass-trombone`), sounding as General MIDI program 58 (Trombone) by default.
    public static let bassTrombone = Self(catalogID: "bass-trombone",
                                          name: "Bass Trombone",
                                          shortName: "B. Tbn.",
                                          alternativeNames: ["B. Trb.", "Bass Trb."],
                                          family: .brass,
                                          soundID: "brass.trombone.bass",
                                          program: 58,
                                          ranges: "C1...C5 | B♭1...G4 | C2...F4",
                                          clefs: [.bass, .tenor])

    /// Horn in F (`horn-in-f`), sounding as General MIDI program 61 (French Horn) by default.
    ///
    /// The ranges are in treble-clef written pitch throughout.
    public static let hornInF = Self(catalogID: "horn-in-f",
                                     name: "Horn in F",
                                     shortName: "Hn.",
                                     alternativeNames: ["French Horn", "Hrn."],
                                     family: .brass,
                                     soundID: "brass.french-horn",
                                     program: 61,
                                     transposition: "-P5",
                                     ranges: "F♯2...C6 | C3...A5 | G3...F5",
                                     clefs: [.treble, .bass],
                                     isPrimary: true)

    /// Trombone (`trombone`), sounding as General MIDI program 58 (Trombone) by default.
    ///
    /// The possible range has pedal tones below a gap at B1. C2 to E♭2 need the F attachment.
    public static let trombone = Self(catalogID: "trombone",
                                      name: "Trombone",
                                      shortName: "Tbn.",
                                      alternativeNames: ["Trb.", "Trbn."],
                                      family: .brass,
                                      soundID: "brass.trombone.tenor",
                                      program: 58,
                                      ranges: "E1...B♭1, C2...F5 | E2...D5 | F2...B♭4",
                                      clefs: [.bass, .tenor, .alto])

    /// Trumpet in B♭ (`trumpet-in-b-flat`), sounding as General MIDI program 57 (Trumpet) by default.
    ///
    /// Above written C6 is lead-trumpet territory.
    public static let trumpetInBFlat = Self(catalogID: "trumpet-in-b-flat",
                                            name: "Trumpet in B♭",
                                            shortName: "Tpt.",
                                            alternativeNames: ["Trp."],
                                            family: .brass,
                                            soundID: "brass.trumpet.bflat",
                                            program: 57,
                                            transposition: "-M2",
                                            ranges: "F♯3...F6 | F♯3...C6 | F♯3...G5",
                                            clefs: [.treble],
                                            isPrimary: true)

    /// Trumpet in C (`trumpet-in-c`), sounding as General MIDI program 57 (Trumpet) by default.
    public static let trumpetInC = Self(catalogID: "trumpet-in-c",
                                        name: "Trumpet in C",
                                        shortName: "Tpt.",
                                        alternativeNames: ["Trp."],
                                        family: .brass,
                                        soundID: "brass.trumpet.c",
                                        program: 57,
                                        ranges: "F♯3...E6 | F♯3...C6 | F♯3...G5",
                                        clefs: [.treble])

    /// Tuba (`tuba`), sounding as General MIDI program 59 (Tuba) by default.
    public static let tuba = Self(catalogID: "tuba",
                                  name: "Tuba",
                                  shortName: "Tba.",
                                  family: .brass,
                                  soundID: "brass.tuba",
                                  program: 59,
                                  ranges: "D1...G4 | E1...F4 | G1...C4",
                                  clefs: [.bass])

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let brass: [Self] = [hornInF,
                                         trumpetInC,
                                         trumpetInBFlat,
                                         trombone,
                                         bassTrombone,
                                         tuba]
}
