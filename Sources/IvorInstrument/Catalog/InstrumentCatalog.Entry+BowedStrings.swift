// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Bass Viol (`bass-viol`), sounding as General MIDI program 43 (Cello) by default.
    public static let bassViol = Self(catalogID: "bass-viol",
                                      name: "Bass Viol",
                                      shortName: "B. Viol",
                                      family: .bowedString,
                                      soundID: "strings.viol.bass",
                                      program: 43)

    /// Cello (`cello`), sounding as General MIDI program 43 (Cello) by default.
    public static let cello = Self(catalogID: "cello",
                                   name: "Cello",
                                   shortName: "Vc.",
                                   family: .bowedString,
                                   soundID: "strings.cello",
                                   program: 43)

    /// Double Bass (`double-bass`), sounding as General MIDI program 44 (Contrabass) by default.
    public static let doubleBass = Self(catalogID: "double-bass",
                                        name: "Double Bass",
                                        shortName: "Cb.",
                                        family: .bowedString,
                                        soundID: "strings.contrabass",
                                        program: 44,
                                        transposition: "-P8",
                                        isPrimary: true)

    /// Erhu (`erhu`), sounding as General MIDI program 111 (Fiddle) by default.
    public static let erhu = Self(catalogID: "erhu",
                                  name: "Erhu",
                                  shortName: "Erhu",
                                  family: .bowedString,
                                  soundID: "strings.erhu",
                                  program: 111)

    /// Fiddle (`fiddle`), sounding as General MIDI program 111 (Fiddle) by default.
    public static let fiddle = Self(catalogID: "fiddle",
                                    name: "Fiddle",
                                    shortName: "Fid.",
                                    family: .bowedString,
                                    soundID: "strings.fiddle",
                                    program: 111)

    /// Double Bass (5-string) (`five-string-double-bass`), sounding as General MIDI program 44 (Contrabass) by default.
    public static let fiveStringDoubleBass = Self(catalogID: "five-string-double-bass",
                                                  name: "Double Bass (5-string)",
                                                  shortName: "Cb.",
                                                  family: .bowedString,
                                                  soundID: "strings.contrabass",
                                                  program: 44,
                                                  transposition: "-P8")

    /// Hardanger Fiddle (`hardanger-fiddle`), sounding as General MIDI program 111 (Fiddle) by default.
    public static let hardangerFiddle = Self(catalogID: "hardanger-fiddle",
                                             name: "Hardanger Fiddle",
                                             shortName: "Hfid.",
                                             family: .bowedString,
                                             soundID: "strings.fiddle.hardanger",
                                             program: 111)

    /// Hurdy-Gurdy (`hurdy-gurdy`), sounding as General MIDI program 111 (Fiddle) by default.
    public static let hurdyGurdy = Self(catalogID: "hurdy-gurdy",
                                        name: "Hurdy-Gurdy",
                                        shortName: "H.-g.",
                                        family: .bowedString,
                                        soundID: "strings.hurdy-gurdy",
                                        program: 111)

    /// Tenor Viol (`tenor-viol`), sounding as General MIDI program 42 (Viola) by default.
    public static let tenorViol = Self(catalogID: "tenor-viol",
                                       name: "Tenor Viol",
                                       shortName: "T. Viol",
                                       family: .bowedString,
                                       soundID: "strings.viol.tenor",
                                       program: 42)

    /// Treble Viol (`treble-viol`), sounding as General MIDI program 41 (Violin) by default.
    public static let trebleViol = Self(catalogID: "treble-viol",
                                        name: "Treble Viol",
                                        shortName: "Tr. Viol",
                                        family: .bowedString,
                                        soundID: "strings.viol.treble",
                                        program: 41)

    /// Viola (`viola`), sounding as General MIDI program 42 (Viola) by default.
    public static let viola = Self(catalogID: "viola",
                                   name: "Viola",
                                   shortName: "Vla.",
                                   family: .bowedString,
                                   soundID: "strings.viola",
                                   program: 42)

    /// Viola d’Amore (`viola-d-amore`), sounding as General MIDI program 42 (Viola) by default.
    public static let violaDAmore = Self(catalogID: "viola-d-amore",
                                         name: "Viola d’Amore",
                                         shortName: "Vla. d’am.",
                                         family: .bowedString,
                                         soundID: "strings.viola-damore",
                                         program: 42)

    /// Violin (`violin`), sounding as General MIDI program 41 (Violin) by default.
    public static let violin = Self(catalogID: "violin",
                                    name: "Violin",
                                    shortName: "Vln.",
                                    family: .bowedString,
                                    soundID: "strings.violin",
                                    program: 41)

    /// Violone (`violone`), sounding as General MIDI program 44 (Contrabass) by default.
    public static let violone = Self(catalogID: "violone",
                                     name: "Violone",
                                     shortName: "Vne.",
                                     family: .bowedString,
                                     soundID: "strings.viol.violone",
                                     program: 44,
                                     transposition: "-P8")

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let bowedStrings: [Self] = [violin,
                                                viola,
                                                cello,
                                                doubleBass,
                                                fiveStringDoubleBass,
                                                violaDAmore,
                                                trebleViol,
                                                tenorViol,
                                                bassViol,
                                                violone,
                                                fiddle,
                                                hardangerFiddle,
                                                hurdyGurdy,
                                                erhu]
}
