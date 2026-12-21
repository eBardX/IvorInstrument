// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Glockenspiel (`glockenspiel`), sounding as General MIDI program 10 (Glockenspiel) by default.
    public static let glockenspiel = Self(catalogID: "glockenspiel",
                                          name: "Glockenspiel",
                                          shortName: "Glk.",
                                          alternativeNames: ["Glock."],
                                          family: .percussion,
                                          soundID: "pitched-percussion.glockenspiel",
                                          program: 10,
                                          transposition: "+P15",
                                          ranges: "G3...C6",
                                          clefs: [.treble])

    /// Marimba (`marimba`), sounding as General MIDI program 13 (Marimba) by default.
    ///
    /// The range is that of a five-octave instrument; many school instruments start at A2.
    public static let marimba = Self(catalogID: "marimba",
                                     name: "Marimba",
                                     shortName: "Mar.",
                                     alternativeNames: ["Mrb."],
                                     family: .percussion,
                                     soundID: "pitched-percussion.marimba",
                                     program: 13,
                                     ranges: "C2...C7",
                                     clefs: [.treble, .bass])

    /// Timpani (`timpani`), sounding as General MIDI program 48 (Timpani) by default.
    ///
    /// The ranges are for a standard set of four drums, with a piccolo drum for the extremes.
    public static let timpani = Self(catalogID: "timpani",
                                     name: "Timpani",
                                     shortName: "Timp.",
                                     family: .percussion,
                                     soundID: "drum.timpani",
                                     program: 48,
                                     ranges: "C2...C4 | D2...A3",
                                     clefs: [.bass])

    /// Tubular Bells (`tubular-bells`), sounding as General MIDI program 15 (Tubular Bells) by default.
    ///
    /// Its damper pedal is the sustain.
    public static let tubularBells = Self(catalogID: "tubular-bells",
                                          name: "Tubular Bells",
                                          shortName: "T. Bells",
                                          alternativeNames: ["Chimes"],
                                          family: .percussion,
                                          soundID: "pitched-percussion.tubular-bells",
                                          program: 15,
                                          ranges: "C4...F5",
                                          clefs: [.treble],
                                          pedals: [.sustain])

    /// Vibraphone (`vibraphone`), sounding as General MIDI program 12 (Vibraphone) by default.
    ///
    /// Its damper pedal is the sustain.
    public static let vibraphone = Self(catalogID: "vibraphone",
                                        name: "Vibraphone",
                                        shortName: "Vib.",
                                        alternativeNames: ["Vibes"],
                                        family: .percussion,
                                        soundID: "pitched-percussion.vibraphone",
                                        program: 12,
                                        ranges: "F3...F6",
                                        clefs: [.treble],
                                        pedals: [.sustain])

    /// Xylophone (`xylophone`), sounding as General MIDI program 14 (Xylophone) by default.
    ///
    /// The range is that of a 3½-octave instrument.
    public static let xylophone = Self(catalogID: "xylophone",
                                       name: "Xylophone",
                                       shortName: "Xyl.",
                                       alternativeNames: ["Xylo."],
                                       family: .percussion,
                                       soundID: "pitched-percussion.xylophone",
                                       program: 14,
                                       transposition: "+P8",
                                       ranges: "F3...C7",
                                       clefs: [.treble])

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let percussion: [Self] = [timpani,
                                              glockenspiel,
                                              xylophone,
                                              marimba,
                                              vibraphone,
                                              tubularBells]
}
