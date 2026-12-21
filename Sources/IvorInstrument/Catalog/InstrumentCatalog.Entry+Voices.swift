// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Alto (`alto`), sounding as General MIDI program 54 (Voice Oohs) by default.
    public static let alto = Self(catalogID: "alto",
                                  name: "Alto",
                                  shortName: "A.",
                                  family: .voice,
                                  soundID: "voice.alto",
                                  program: 54,
                                  ranges: "E3...A5 | F3...F5 | G3...D5",
                                  clefs: [.treble])

    /// Baritone (`baritone`), sounding as General MIDI program 54 (Voice Oohs) by default.
    public static let baritone = Self(catalogID: "baritone",
                                      name: "Baritone",
                                      shortName: "Bar.",
                                      family: .voice,
                                      soundID: "voice.baritone",
                                      program: 54,
                                      ranges: "F2...A4 | A2...G4 | A2...E4",
                                      clefs: [.bass])

    /// Bass (`bass`), sounding as General MIDI program 54 (Voice Oohs) by default.
    ///
    /// The professional range’s bottom, E2, is deliberate, though it flags the D2s in Bach’s
    /// chorales.
    public static let bass = Self(catalogID: "bass",
                                  name: "Bass",
                                  shortName: "B.",
                                  family: .voice,
                                  soundID: "voice.bass",
                                  program: 54,
                                  ranges: "C2...F4 | E2...E4 | F2...C4",
                                  clefs: [.bass])

    /// Mezzo-soprano (`mezzo-soprano`), sounding as General MIDI program 54 (Voice Oohs) by default.
    public static let mezzoSoprano = Self(catalogID: "mezzo-soprano",
                                          name: "Mezzo-soprano",
                                          shortName: "Mz.",
                                          alternativeNames: ["Mezzo"],
                                          family: .voice,
                                          soundID: "voice.mezzo-soprano",
                                          program: 54,
                                          ranges: "G3...C6 | A3...A5 | A3...F5",
                                          clefs: [.treble])

    /// Soprano (`soprano`), sounding as General MIDI program 54 (Voice Oohs) by default.
    public static let soprano = Self(catalogID: "soprano",
                                     name: "Soprano",
                                     shortName: "S.",
                                     alternativeNames: ["Sop."],
                                     family: .voice,
                                     soundID: "voice.soprano",
                                     program: 54,
                                     ranges: "B♭3...F6 | C4...C6 | C4...G5",
                                     clefs: [.treble])

    /// Tenor (`tenor`), sounding as General MIDI program 54 (Voice Oohs) by default.
    public static let tenor = Self(catalogID: "tenor",
                                   name: "Tenor",
                                   shortName: "T.",
                                   alternativeNames: ["Ten."],
                                   family: .voice,
                                   soundID: "voice.tenor",
                                   program: 54,
                                   transposition: "-P8",
                                   ranges: "B♭3...D6 | C4...C6 | D4...G5",
                                   clefs: [.treble8vb])

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let voices: [Self] = [soprano,
                                          mezzoSoprano,
                                          alto,
                                          tenor,
                                          baritone,
                                          bass]
}
