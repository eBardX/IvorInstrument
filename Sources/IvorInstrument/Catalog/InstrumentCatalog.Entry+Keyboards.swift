// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Accordion (`accordion`), sounding as General MIDI program 22 (Accordion) by default.
    public static let accordion = Self(catalogID: "accordion",
                                       name: "Accordion",
                                       shortName: "Acc.",
                                       family: .keyboard,
                                       soundID: "keyboard.accordion",
                                       program: 22)

    /// Bandoneón (`bandoneon`), sounding as General MIDI program 24 (Tango Accordion) by default.
    public static let bandoneon = Self(catalogID: "bandoneon",
                                       name: "Bandoneón",
                                       shortName: "Band.",
                                       family: .keyboard,
                                       soundID: "keyboard.bandoneon",
                                       program: 24)

    /// Celesta (`celesta`), sounding as General MIDI program 9 (Celesta) by default.
    public static let celesta = Self(catalogID: "celesta",
                                     name: "Celesta",
                                     shortName: "Cel.",
                                     family: .keyboard,
                                     soundID: "keyboard.celesta",
                                     program: 9,
                                     transposition: "+P8")

    /// Clavichord (`clavichord`), sounding as General MIDI program 7 (Harpsichord) by default.
    public static let clavichord = Self(catalogID: "clavichord",
                                        name: "Clavichord",
                                        shortName: "Clvd.",
                                        family: .keyboard,
                                        soundID: "keyboard.clavichord",
                                        program: 7)

    /// Electric Organ (`electric-organ`), sounding as General MIDI program 17 (Drawbar Organ) by default.
    public static let electricOrgan = Self(catalogID: "electric-organ",
                                           name: "Electric Organ",
                                           shortName: "E. Org.",
                                           family: .keyboard,
                                           soundID: "keyboard.organ.drawbar",
                                           program: 17)

    /// Electric Piano (`electric-piano`), sounding as General MIDI program 5 (Electric Piano 1) by default.
    public static let electricPiano = Self(catalogID: "electric-piano",
                                           name: "Electric Piano",
                                           shortName: "E. Pno.",
                                           family: .keyboard,
                                           soundID: "keyboard.piano.electric",
                                           program: 5)

    /// Fortepiano (`fortepiano`), sounding as General MIDI program 1 (Acoustic Grand Piano) by default.
    public static let fortepiano = Self(catalogID: "fortepiano",
                                        name: "Fortepiano",
                                        shortName: "Fp.",
                                        family: .keyboard,
                                        soundID: "keyboard.fortepiano",
                                        program: 1)

    /// Harmonium (`harmonium`), sounding as General MIDI program 21 (Reed Organ) by default.
    public static let harmonium = Self(catalogID: "harmonium",
                                       name: "Harmonium",
                                       shortName: "Harm.",
                                       family: .keyboard,
                                       soundID: "keyboard.harmonium",
                                       program: 21)

    /// Harpsichord (`harpsichord`), sounding as General MIDI program 7 (Harpsichord) by default.
    public static let harpsichord = Self(catalogID: "harpsichord",
                                         name: "Harpsichord",
                                         shortName: "Hpsd.",
                                         family: .keyboard,
                                         soundID: "keyboard.harpsichord",
                                         program: 7)

    /// Organ (`organ`), sounding as General MIDI program 20 (Church Organ) by default.
    public static let organ = Self(catalogID: "organ",
                                   name: "Organ",
                                   shortName: "Org.",
                                   family: .keyboard,
                                   soundID: "keyboard.organ.pipe",
                                   program: 20)

    /// Piano (`piano`), sounding as General MIDI program 1 (Acoustic Grand Piano) by default.
    public static let piano = Self(catalogID: "piano",
                                   name: "Piano",
                                   shortName: "Pno.",
                                   family: .keyboard,
                                   soundID: "keyboard.piano",
                                   program: 1)

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let keyboards: [Self] = [piano,
                                             fortepiano,
                                             harpsichord,
                                             clavichord,
                                             celesta,
                                             organ,
                                             harmonium,
                                             electricPiano,
                                             electricOrgan,
                                             accordion,
                                             bandoneon]
}
