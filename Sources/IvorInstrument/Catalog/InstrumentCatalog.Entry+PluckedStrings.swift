// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Banjo (`banjo`), sounding as General MIDI program 106 (Banjo) by default.
    public static let banjo = Self(catalogID: "banjo",
                                   name: "Banjo",
                                   shortName: "Bjo.",
                                   family: .pluckedString,
                                   soundID: "pluck.banjo",
                                   program: 106,
                                   transposition: "-P8")

    /// Bass Guitar (`bass-guitar`), sounding as General MIDI program 34 (Fingered Bass) by default.
    public static let bassGuitar = Self(catalogID: "bass-guitar",
                                        name: "Bass Guitar",
                                        shortName: "B. Gtr.",
                                        family: .pluckedString,
                                        soundID: "pluck.bass.electric",
                                        program: 34,
                                        transposition: "-P8")

    /// Electric Guitar (`electric-guitar`), sounding as General MIDI program 28 (Clean Electric Guitar) by default.
    public static let electricGuitar = Self(catalogID: "electric-guitar",
                                            name: "Electric Guitar",
                                            shortName: "E. Gtr.",
                                            family: .pluckedString,
                                            soundID: "pluck.guitar.electric",
                                            program: 28,
                                            transposition: "-P8")

    /// Fretless Bass Guitar (`fretless-bass-guitar`), sounding as General MIDI program 36 (Fretless Bass) by default.
    public static let fretlessBassGuitar = Self(catalogID: "fretless-bass-guitar",
                                                name: "Fretless Bass Guitar",
                                                shortName: "Fl. B. Gtr.",
                                                family: .pluckedString,
                                                soundID: "pluck.bass.fretless",
                                                program: 36,
                                                transposition: "-P8")

    /// Guitar (`guitar`), sounding as General MIDI program 25 (Nylon Guitar) by default.
    public static let guitar = Self(catalogID: "guitar",
                                    name: "Guitar",
                                    shortName: "Gtr.",
                                    family: .pluckedString,
                                    soundID: "pluck.guitar.nylon-string",
                                    program: 25,
                                    transposition: "-P8")

    /// Harp (`harp`), sounding as General MIDI program 47 (Orchestral Harp) by default.
    public static let harp = Self(catalogID: "harp",
                                  name: "Harp",
                                  shortName: "Hp.",
                                  family: .pluckedString,
                                  soundID: "pluck.harp",
                                  program: 47)

    /// Koto (`koto`), sounding as General MIDI program 108 (Koto) by default.
    public static let koto = Self(catalogID: "koto",
                                  name: "Koto",
                                  shortName: "Koto",
                                  family: .pluckedString,
                                  soundID: "pluck.koto",
                                  program: 108)

    /// Lever Harp (`lever-harp`), sounding as General MIDI program 47 (Orchestral Harp) by default.
    public static let leverHarp = Self(catalogID: "lever-harp",
                                       name: "Lever Harp",
                                       shortName: "Hp.",
                                       family: .pluckedString,
                                       soundID: "pluck.celtic-harp",
                                       program: 47)

    /// Lute (`lute`), sounding as General MIDI program 25 (Nylon Guitar) by default.
    public static let lute = Self(catalogID: "lute",
                                  name: "Lute",
                                  shortName: "Lt.",
                                  family: .pluckedString,
                                  soundID: "pluck.lute",
                                  program: 25)

    /// Mandolin (`mandolin`), sounding as General MIDI program 26 (Steel Guitar) by default.
    public static let mandolin = Self(catalogID: "mandolin",
                                      name: "Mandolin",
                                      shortName: "Mand.",
                                      family: .pluckedString,
                                      soundID: "pluck.mandolin",
                                      program: 26)

    /// Shamisen (`shamisen`), sounding as General MIDI program 107 (Shamisen) by default.
    public static let shamisen = Self(catalogID: "shamisen",
                                      name: "Shamisen",
                                      shortName: "Sham.",
                                      family: .pluckedString,
                                      soundID: "pluck.shamisen",
                                      program: 107)

    /// Sitar (`sitar`), sounding as General MIDI program 105 (Sitar) by default.
    public static let sitar = Self(catalogID: "sitar",
                                   name: "Sitar",
                                   shortName: "Sit.",
                                   family: .pluckedString,
                                   soundID: "pluck.sitar",
                                   program: 105)

    /// Steel-String Guitar (`steel-string-guitar`), sounding as General MIDI program 26 (Steel Guitar) by default.
    public static let steelStringGuitar = Self(catalogID: "steel-string-guitar",
                                               name: "Steel-String Guitar",
                                               shortName: "Gtr.",
                                               family: .pluckedString,
                                               soundID: "pluck.guitar.steel-string",
                                               program: 26,
                                               transposition: "-P8")

    /// Theorbo (`theorbo`), sounding as General MIDI program 25 (Nylon Guitar) by default.
    public static let theorbo = Self(catalogID: "theorbo",
                                     name: "Theorbo",
                                     shortName: "Thb.",
                                     family: .pluckedString,
                                     soundID: "pluck.theorbo",
                                     program: 25)

    /// Ukulele (`ukulele`), sounding as General MIDI program 25 (Nylon Guitar) by default.
    public static let ukulele = Self(catalogID: "ukulele",
                                     name: "Ukulele",
                                     shortName: "Uke.",
                                     family: .pluckedString,
                                     soundID: "pluck.ukulele",
                                     program: 25)

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let pluckedStrings: [Self] = [harp,
                                                  leverHarp,
                                                  guitar,
                                                  steelStringGuitar,
                                                  electricGuitar,
                                                  bassGuitar,
                                                  fretlessBassGuitar,
                                                  mandolin,
                                                  banjo,
                                                  ukulele,
                                                  lute,
                                                  theorbo,
                                                  sitar,
                                                  koto,
                                                  shamisen]
}
