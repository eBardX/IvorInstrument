// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Alto (`alto`), sounding as General MIDI program 54 (Voice Oohs) by default.
    public static let alto = Self(catalogID: "alto",
                                  name: "Alto",
                                  shortName: "A.",
                                  family: .voice,
                                  soundID: "voice.alto",
                                  program: 54)

    /// Baritone (`baritone`), sounding as General MIDI program 54 (Voice Oohs) by default.
    public static let baritone = Self(catalogID: "baritone",
                                      name: "Baritone",
                                      shortName: "Bar.",
                                      family: .voice,
                                      soundID: "voice.baritone",
                                      program: 54)

    /// Bass (`bass`), sounding as General MIDI program 54 (Voice Oohs) by default.
    public static let bass = Self(catalogID: "bass",
                                  name: "Bass",
                                  shortName: "B.",
                                  family: .voice,
                                  soundID: "voice.bass",
                                  program: 54)

    /// Countertenor (`countertenor`), sounding as General MIDI program 54 (Voice Oohs) by default.
    public static let countertenor = Self(catalogID: "countertenor",
                                          name: "Countertenor",
                                          shortName: "Ct.",
                                          family: .voice,
                                          soundID: "voice.countertenor",
                                          program: 54)

    /// Mezzo-soprano (`mezzo-soprano`), sounding as General MIDI program 54 (Voice Oohs) by default.
    public static let mezzoSoprano = Self(catalogID: "mezzo-soprano",
                                          name: "Mezzo-soprano",
                                          shortName: "Mz.",
                                          family: .voice,
                                          soundID: "voice.mezzo-soprano",
                                          program: 54)

    /// Soprano (`soprano`), sounding as General MIDI program 54 (Voice Oohs) by default.
    public static let soprano = Self(catalogID: "soprano",
                                     name: "Soprano",
                                     shortName: "S.",
                                     family: .voice,
                                     soundID: "voice.soprano",
                                     program: 54)

    /// Tenor (`tenor`), sounding as General MIDI program 54 (Voice Oohs) by default.
    public static let tenor = Self(catalogID: "tenor",
                                   name: "Tenor",
                                   shortName: "T.",
                                   family: .voice,
                                   soundID: "voice.tenor",
                                   program: 54,
                                   transposition: "-P8")

    /// Treble (`treble`), sounding as General MIDI program 54 (Voice Oohs) by default.
    public static let treble = Self(catalogID: "treble",
                                    name: "Treble",
                                    shortName: "Tr.",
                                    family: .voice,
                                    soundID: "voice.child",
                                    program: 54)

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let voices: [Self] = [soprano,
                                          mezzoSoprano,
                                          alto,
                                          countertenor,
                                          tenor,
                                          baritone,
                                          bass,
                                          treble]
}
