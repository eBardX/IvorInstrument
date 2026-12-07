// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Alto Trombone (`alto-trombone`), sounding as General MIDI program 58 (Trombone) by default.
    public static let altoTrombone = Self(catalogID: "alto-trombone",
                                          name: "Alto Trombone",
                                          shortName: "A. Tbn.",
                                          family: .brass,
                                          soundID: "brass.trombone.alto",
                                          program: 58)

    /// Baritone Horn (`baritone-horn`), sounding as General MIDI program 59 (Tuba) by default.
    public static let baritoneHorn = Self(catalogID: "baritone-horn",
                                          name: "Baritone Horn",
                                          shortName: "Bar. Hn.",
                                          family: .brass,
                                          soundID: "brass.baritone-horn",
                                          program: 59)

    /// Bass Trombone (`bass-trombone`), sounding as General MIDI program 58 (Trombone) by default.
    public static let bassTrombone = Self(catalogID: "bass-trombone",
                                          name: "Bass Trombone",
                                          shortName: "B. Tbn.",
                                          family: .brass,
                                          soundID: "brass.trombone.bass",
                                          program: 58)

    /// Cornet in B♭ (`cornet-in-b-flat`), sounding as General MIDI program 57 (Trumpet) by default.
    public static let cornetInBFlat = Self(catalogID: "cornet-in-b-flat",
                                           name: "Cornet in B♭",
                                           shortName: "Cnt.",
                                           family: .brass,
                                           soundID: "brass.cornet",
                                           program: 57,
                                           transposition: "-M2")

    /// Euphonium (`euphonium`), sounding as General MIDI program 59 (Tuba) by default.
    public static let euphonium = Self(catalogID: "euphonium",
                                       name: "Euphonium",
                                       shortName: "Euph.",
                                       family: .brass,
                                       soundID: "brass.euphonium",
                                       program: 59)

    /// Flügelhorn (`flugelhorn`), sounding as General MIDI program 57 (Trumpet) by default.
    public static let flugelhorn = Self(catalogID: "flugelhorn",
                                        name: "Flügelhorn",
                                        shortName: "Flghn.",
                                        family: .brass,
                                        soundID: "brass.flugelhorn",
                                        program: 57,
                                        transposition: "-M2")

    /// Horn in E♭ (`horn-in-e-flat`), sounding as General MIDI program 61 (French Horn) by default.
    public static let hornInEFlat = Self(catalogID: "horn-in-e-flat",
                                         name: "Horn in E♭",
                                         shortName: "Hn.",
                                         family: .brass,
                                         soundID: "brass.french-horn",
                                         program: 61,
                                         transposition: "-M6")

    /// Horn in F (`horn-in-f`), sounding as General MIDI program 61 (French Horn) by default.
    public static let hornInF = Self(catalogID: "horn-in-f",
                                     name: "Horn in F",
                                     shortName: "Hn.",
                                     family: .brass,
                                     soundID: "brass.french-horn",
                                     program: 61,
                                     transposition: "-P5",
                                     isPrimary: true)

    /// Mellophone (`mellophone`), sounding as General MIDI program 61 (French Horn) by default.
    public static let mellophone = Self(catalogID: "mellophone",
                                        name: "Mellophone",
                                        shortName: "Mell.",
                                        family: .brass,
                                        soundID: "brass.mellophone",
                                        program: 61,
                                        transposition: "-P5")

    /// Piccolo Trumpet in B♭ (`piccolo-trumpet-in-b-flat`), sounding as General MIDI program 57 (Trumpet) by default.
    public static let piccoloTrumpetInBFlat = Self(catalogID: "piccolo-trumpet-in-b-flat",
                                                   name: "Piccolo Trumpet in B♭",
                                                   shortName: "Picc. Tpt.",
                                                   family: .brass,
                                                   soundID: "brass.trumpet.piccolo",
                                                   program: 57,
                                                   transposition: "+m7")

    /// Trombone (`trombone`), sounding as General MIDI program 58 (Trombone) by default.
    public static let trombone = Self(catalogID: "trombone",
                                      name: "Trombone",
                                      shortName: "Tbn.",
                                      family: .brass,
                                      soundID: "brass.trombone.tenor",
                                      program: 58)

    /// Trumpet in B♭ (`trumpet-in-b-flat`), sounding as General MIDI program 57 (Trumpet) by default.
    public static let trumpetInBFlat = Self(catalogID: "trumpet-in-b-flat",
                                            name: "Trumpet in B♭",
                                            shortName: "Tpt.",
                                            family: .brass,
                                            soundID: "brass.trumpet.bflat",
                                            program: 57,
                                            transposition: "-M2",
                                            isPrimary: true)

    /// Trumpet in C (`trumpet-in-c`), sounding as General MIDI program 57 (Trumpet) by default.
    public static let trumpetInC = Self(catalogID: "trumpet-in-c",
                                        name: "Trumpet in C",
                                        shortName: "Tpt.",
                                        family: .brass,
                                        soundID: "brass.trumpet.c",
                                        program: 57)

    /// Trumpet in D (`trumpet-in-d`), sounding as General MIDI program 57 (Trumpet) by default.
    public static let trumpetInD = Self(catalogID: "trumpet-in-d",
                                        name: "Trumpet in D",
                                        shortName: "Tpt.",
                                        family: .brass,
                                        soundID: "brass.trumpet.d",
                                        program: 57,
                                        transposition: "+M2")

    /// Tuba (`tuba`), sounding as General MIDI program 59 (Tuba) by default.
    public static let tuba = Self(catalogID: "tuba",
                                  name: "Tuba",
                                  shortName: "Tba.",
                                  family: .brass,
                                  soundID: "brass.tuba",
                                  program: 59)

    /// Wagner Tuba in B♭ (`wagner-tuba-in-b-flat`), sounding as General MIDI program 61 (French Horn) by default.
    public static let wagnerTubaInBFlat = Self(catalogID: "wagner-tuba-in-b-flat",
                                               name: "Wagner Tuba in B♭",
                                               shortName: "W. Tba.",
                                               family: .brass,
                                               soundID: "brass.wagner-tuba",
                                               program: 61,
                                               transposition: "-M2",
                                               isPrimary: true)

    /// Wagner Tuba in F (`wagner-tuba-in-f`), sounding as General MIDI program 61 (French Horn) by default.
    public static let wagnerTubaInF = Self(catalogID: "wagner-tuba-in-f",
                                           name: "Wagner Tuba in F",
                                           shortName: "W. Tba.",
                                           family: .brass,
                                           soundID: "brass.wagner-tuba",
                                           program: 61,
                                           transposition: "-P5")

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let brass: [Self] = [hornInF,
                                         hornInEFlat,
                                         piccoloTrumpetInBFlat,
                                         trumpetInD,
                                         trumpetInC,
                                         trumpetInBFlat,
                                         cornetInBFlat,
                                         flugelhorn,
                                         mellophone,
                                         wagnerTubaInBFlat,
                                         wagnerTubaInF,
                                         altoTrombone,
                                         trombone,
                                         bassTrombone,
                                         euphonium,
                                         baritoneHorn,
                                         tuba]
}
