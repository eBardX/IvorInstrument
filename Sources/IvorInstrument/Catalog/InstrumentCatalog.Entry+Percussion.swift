// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Cimbalom (`cimbalom`), sounding as General MIDI program 16 (Dulcimer) by default.
    public static let cimbalom = Self(catalogID: "cimbalom",
                                      name: "Cimbalom",
                                      shortName: "Cimb.",
                                      family: .percussion,
                                      soundID: "pitched-percussion.cimbalom",
                                      program: 16)

    /// Crotales (`crotales`), sounding as General MIDI program 10 (Glockenspiel) by default.
    public static let crotales = Self(catalogID: "crotales",
                                      name: "Crotales",
                                      shortName: "Crot.",
                                      family: .percussion,
                                      soundID: "metal.crotales",
                                      program: 10,
                                      transposition: "+P15")

    /// Glockenspiel (`glockenspiel`), sounding as General MIDI program 10 (Glockenspiel) by default.
    public static let glockenspiel = Self(catalogID: "glockenspiel",
                                          name: "Glockenspiel",
                                          shortName: "Glk.",
                                          family: .percussion,
                                          soundID: "pitched-percussion.glockenspiel",
                                          program: 10,
                                          transposition: "+P15")

    /// Kalimba (`kalimba`), sounding as General MIDI program 109 (Kalimba) by default.
    public static let kalimba = Self(catalogID: "kalimba",
                                     name: "Kalimba",
                                     shortName: "Kal.",
                                     family: .percussion,
                                     soundID: "pitched-percussion.kalimba",
                                     program: 109)

    /// Marimba (`marimba`), sounding as General MIDI program 13 (Marimba) by default.
    public static let marimba = Self(catalogID: "marimba",
                                     name: "Marimba",
                                     shortName: "Mar.",
                                     family: .percussion,
                                     soundID: "pitched-percussion.marimba",
                                     program: 13)

    /// Steel Drums (`steel-drums`), sounding as General MIDI program 115 (Steel Drums) by default.
    public static let steelDrums = Self(catalogID: "steel-drums",
                                        name: "Steel Drums",
                                        shortName: "St. Dr.",
                                        family: .percussion,
                                        soundID: "metal.steel-drums",
                                        program: 115)

    /// Timpani (`timpani`), sounding as General MIDI program 48 (Timpani) by default.
    public static let timpani = Self(catalogID: "timpani",
                                     name: "Timpani",
                                     shortName: "Timp.",
                                     family: .percussion,
                                     soundID: "drum.timpani",
                                     program: 48)

    /// Tubular Bells (`tubular-bells`), sounding as General MIDI program 15 (Tubular Bells) by default.
    public static let tubularBells = Self(catalogID: "tubular-bells",
                                          name: "Tubular Bells",
                                          shortName: "T. Bells",
                                          family: .percussion,
                                          soundID: "pitched-percussion.tubular-bells",
                                          program: 15)

    /// Vibraphone (`vibraphone`), sounding as General MIDI program 12 (Vibraphone) by default.
    public static let vibraphone = Self(catalogID: "vibraphone",
                                        name: "Vibraphone",
                                        shortName: "Vib.",
                                        family: .percussion,
                                        soundID: "pitched-percussion.vibraphone",
                                        program: 12)

    /// Xylophone (`xylophone`), sounding as General MIDI program 14 (Xylophone) by default.
    public static let xylophone = Self(catalogID: "xylophone",
                                       name: "Xylophone",
                                       shortName: "Xyl.",
                                       family: .percussion,
                                       soundID: "pitched-percussion.xylophone",
                                       program: 14,
                                       transposition: "+P8")

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let percussion: [Self] = [timpani,
                                              glockenspiel,
                                              crotales,
                                              xylophone,
                                              marimba,
                                              vibraphone,
                                              tubularBells,
                                              steelDrums,
                                              cimbalom,
                                              kalimba]
}
