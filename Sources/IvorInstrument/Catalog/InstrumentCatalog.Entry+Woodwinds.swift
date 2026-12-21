// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Alto Flute (`alto-flute`), sounding as General MIDI program 74 (Flute) by default.
    public static let altoFlute = Self(catalogID: "alto-flute",
                                       name: "Alto Flute",
                                       shortName: "A. Fl.",
                                       family: .woodwind,
                                       soundID: "wind.flutes.flute.alto",
                                       program: 74,
                                       transposition: "-P4",
                                       ranges: "C4...C7 | C4...A6 | C4...F6",
                                       clefs: [.treble])

    /// Alto Saxophone (`alto-saxophone`), sounding as General MIDI program 66 (Alto Sax) by default.
    ///
    /// The professional range stops at written F♯6, above which lies the altissimo register.
    public static let altoSaxophone = Self(catalogID: "alto-saxophone",
                                           name: "Alto Saxophone",
                                           shortName: "A. Sax.",
                                           alternativeNames: ["Alto Sax"],
                                           family: .woodwind,
                                           soundID: "wind.reed.saxophone.alto",
                                           program: 66,
                                           transposition: "-M6",
                                           ranges: "B♭3...C7 | B♭3...F♯6 | B♭3...D6",
                                           clefs: [.treble])

    /// Baritone Saxophone (`baritone-saxophone`), sounding as General MIDI program 68 (Baritone Sax) by default.
    ///
    /// The professional range stops at written F♯6, above which lies the altissimo register.
    /// It also assumes a low A instrument; the amateur range starts at B♭.
    public static let baritoneSaxophone = Self(catalogID: "baritone-saxophone",
                                               name: "Baritone Saxophone",
                                               shortName: "Bar. Sax.",
                                               alternativeNames: ["Baritone Sax", "Bari. Sax."],
                                               family: .woodwind,
                                               soundID: "wind.reed.saxophone.baritone",
                                               program: 68,
                                               transposition: "-M13",
                                               ranges: "A3...C7 | A3...F♯6 | B♭3...D6",
                                               clefs: [.treble])

    /// Bass Clarinet (`bass-clarinet`), sounding as General MIDI program 72 (Clarinet) by default.
    ///
    /// The professional range assumes a low C instrument; many amateur ones stop at E♭.
    public static let bassClarinet = Self(catalogID: "bass-clarinet",
                                          name: "Bass Clarinet",
                                          shortName: "B. Cl.",
                                          alternativeNames: ["B. Clar.", "Bass Clar."],
                                          family: .woodwind,
                                          soundID: "wind.reed.clarinet.bass",
                                          program: 72,
                                          transposition: "-M9",
                                          ranges: "C3...G6 | C3...E6 | E♭3...C6",
                                          clefs: [.treble])

    /// Bass Flute (`bass-flute`), sounding as General MIDI program 74 (Flute) by default.
    public static let bassFlute = Self(catalogID: "bass-flute",
                                       name: "Bass Flute",
                                       shortName: "B. Fl.",
                                       family: .woodwind,
                                       soundID: "wind.flutes.flute.bass",
                                       program: 74,
                                       transposition: "-P8",
                                       ranges: "C4...C7 | C4...F6 | C4...D6",
                                       clefs: [.treble])

    /// Bassoon (`bassoon`), sounding as General MIDI program 71 (Bassoon) by default.
    public static let bassoon = Self(catalogID: "bassoon",
                                     name: "Bassoon",
                                     shortName: "Bsn.",
                                     alternativeNames: ["Bn."],
                                     family: .woodwind,
                                     soundID: "wind.reed.bassoon",
                                     program: 71,
                                     ranges: "B♭1...E5 | B♭1...D5 | B♭1...A4",
                                     clefs: [.bass, .tenor, .treble])

    /// Clarinet in A (`clarinet-in-a`), sounding as General MIDI program 72 (Clarinet) by default.
    public static let clarinetInA = Self(catalogID: "clarinet-in-a",
                                         name: "Clarinet in A",
                                         shortName: "Cl.",
                                         alternativeNames: ["Clar."],
                                         family: .woodwind,
                                         soundID: "wind.reed.clarinet.a",
                                         program: 72,
                                         transposition: "-m3",
                                         ranges: "E3...C7 | E3...A6 | E3...C6",
                                         clefs: [.treble])

    /// Clarinet in B♭ (`clarinet-in-b-flat`), sounding as General MIDI program 72 (Clarinet) by default.
    public static let clarinetInBFlat = Self(catalogID: "clarinet-in-b-flat",
                                             name: "Clarinet in B♭",
                                             shortName: "Cl.",
                                             alternativeNames: ["Clar."],
                                             family: .woodwind,
                                             soundID: "wind.reed.clarinet.bflat",
                                             program: 72,
                                             transposition: "-M2",
                                             ranges: "E3...C7 | E3...A6 | E3...C6",
                                             clefs: [.treble],
                                             isPrimary: true)

    /// Contrabassoon (`contrabassoon`), sounding as General MIDI program 71 (Bassoon) by default.
    public static let contrabassoon = Self(catalogID: "contrabassoon",
                                           name: "Contrabassoon",
                                           shortName: "Cbsn.",
                                           alternativeNames: ["Cbn."],
                                           family: .woodwind,
                                           soundID: "wind.reed.contrabassoon",
                                           program: 71,
                                           transposition: "-P8",
                                           ranges: "B♭1...C5 | B♭1...G4 | B♭1...D4",
                                           clefs: [.bass])

    /// English Horn (`english-horn`), sounding as General MIDI program 70 (English Horn) by default.
    public static let englishHorn = Self(catalogID: "english-horn",
                                         name: "English Horn",
                                         shortName: "E. H.",
                                         alternativeNames: ["Cor Anglais", "Eng. Hn."],
                                         family: .woodwind,
                                         soundID: "wind.reed.english-horn",
                                         program: 70,
                                         transposition: "-P5",
                                         ranges: "B3...G6 | B3...E6 | C4...C6",
                                         clefs: [.treble])

    /// Flute (`flute`), sounding as General MIDI program 74 (Flute) by default.
    ///
    /// The possible range assumes a B foot.
    public static let flute = Self(catalogID: "flute",
                                   name: "Flute",
                                   shortName: "Fl.",
                                   family: .woodwind,
                                   soundID: "wind.flutes.flute",
                                   program: 74,
                                   ranges: "B3...D7 | C4...C7 | C4...G6",
                                   clefs: [.treble])

    /// Oboe (`oboe`), sounding as General MIDI program 69 (Oboe) by default.
    public static let oboe = Self(catalogID: "oboe",
                                  name: "Oboe",
                                  shortName: "Ob.",
                                  family: .woodwind,
                                  soundID: "wind.reed.oboe",
                                  program: 69,
                                  ranges: "B♭3...A6 | B♭3...F6 | C4...D6",
                                  clefs: [.treble])

    /// Piccolo (`piccolo`), sounding as General MIDI program 73 (Piccolo) by default.
    public static let piccolo = Self(catalogID: "piccolo",
                                     name: "Piccolo",
                                     shortName: "Picc.",
                                     alternativeNames: ["Pic."],
                                     family: .woodwind,
                                     soundID: "wind.flutes.flute.piccolo",
                                     program: 73,
                                     transposition: "+P8",
                                     ranges: "D4...C7 | D4...B♭6 | D4...E6",
                                     clefs: [.treble])

    /// Soprano Saxophone (`soprano-saxophone`), sounding as General MIDI program 65 (Soprano Sax) by default.
    ///
    /// The professional range stops at written F♯6, above which lies the altissimo register.
    public static let sopranoSaxophone = Self(catalogID: "soprano-saxophone",
                                              name: "Soprano Saxophone",
                                              shortName: "S. Sax.",
                                              alternativeNames: ["Soprano Sax", "Sop. Sax."],
                                              family: .woodwind,
                                              soundID: "wind.reed.saxophone.soprano",
                                              program: 65,
                                              transposition: "-M2",
                                              ranges: "B♭3...C7 | B♭3...F♯6 | B♭3...D6",
                                              clefs: [.treble])

    /// Tenor Saxophone (`tenor-saxophone`), sounding as General MIDI program 67 (Tenor Sax) by default.
    ///
    /// The professional range stops at written F♯6, above which lies the altissimo register.
    public static let tenorSaxophone = Self(catalogID: "tenor-saxophone",
                                            name: "Tenor Saxophone",
                                            shortName: "T. Sax.",
                                            alternativeNames: ["Tenor Sax"],
                                            family: .woodwind,
                                            soundID: "wind.reed.saxophone.tenor",
                                            program: 67,
                                            transposition: "-M9",
                                            ranges: "B♭3...C7 | B♭3...F♯6 | B♭3...D6",
                                            clefs: [.treble])

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let woodwinds: [Self] = [piccolo,
                                             flute,
                                             altoFlute,
                                             bassFlute,
                                             oboe,
                                             englishHorn,
                                             clarinetInBFlat,
                                             clarinetInA,
                                             bassClarinet,
                                             bassoon,
                                             contrabassoon,
                                             sopranoSaxophone,
                                             altoSaxophone,
                                             tenorSaxophone,
                                             baritoneSaxophone]
}
