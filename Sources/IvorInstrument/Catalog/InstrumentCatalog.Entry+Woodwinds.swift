// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Alto Clarinet (`alto-clarinet`), sounding as General MIDI program 72 (Clarinet) by default.
    public static let altoClarinet = Self(catalogID: "alto-clarinet",
                                          name: "Alto Clarinet",
                                          shortName: "A. Cl.",
                                          family: .woodwind,
                                          soundID: "wind.reed.clarinet.alto",
                                          program: 72,
                                          transposition: "-M6")

    /// Alto Flute (`alto-flute`), sounding as General MIDI program 74 (Flute) by default.
    public static let altoFlute = Self(catalogID: "alto-flute",
                                       name: "Alto Flute",
                                       shortName: "A. Fl.",
                                       family: .woodwind,
                                       soundID: "wind.flutes.flute.alto",
                                       program: 74,
                                       transposition: "-P4")

    /// Alto Recorder (`alto-recorder`), sounding as General MIDI program 75 (Recorder) by default.
    public static let altoRecorder = Self(catalogID: "alto-recorder",
                                          name: "Alto Recorder",
                                          shortName: "A. Rec.",
                                          family: .woodwind,
                                          soundID: "wind.flutes.recorder.alto",
                                          program: 75)

    /// Alto Saxophone (`alto-saxophone`), sounding as General MIDI program 66 (Alto Sax) by default.
    public static let altoSaxophone = Self(catalogID: "alto-saxophone",
                                           name: "Alto Saxophone",
                                           shortName: "A. Sax.",
                                           family: .woodwind,
                                           soundID: "wind.reed.saxophone.alto",
                                           program: 66,
                                           transposition: "-M6")

    /// Baritone Saxophone (`baritone-saxophone`), sounding as General MIDI program 68 (Baritone Sax) by default.
    public static let baritoneSaxophone = Self(catalogID: "baritone-saxophone",
                                               name: "Baritone Saxophone",
                                               shortName: "Bar. Sax.",
                                               family: .woodwind,
                                               soundID: "wind.reed.saxophone.baritone",
                                               program: 68,
                                               transposition: "-M13")

    /// Bass Clarinet (`bass-clarinet`), sounding as General MIDI program 72 (Clarinet) by default.
    public static let bassClarinet = Self(catalogID: "bass-clarinet",
                                          name: "Bass Clarinet",
                                          shortName: "B. Cl.",
                                          family: .woodwind,
                                          soundID: "wind.reed.clarinet.bass",
                                          program: 72,
                                          transposition: "-M9")

    /// Basset Horn (`basset-horn`), sounding as General MIDI program 72 (Clarinet) by default.
    public static let bassetHorn = Self(catalogID: "basset-horn",
                                        name: "Basset Horn",
                                        shortName: "Bst. Hn.",
                                        family: .woodwind,
                                        soundID: "wind.reed.basset-horn",
                                        program: 72,
                                        transposition: "-P5")

    /// Bass Flute (`bass-flute`), sounding as General MIDI program 74 (Flute) by default.
    public static let bassFlute = Self(catalogID: "bass-flute",
                                       name: "Bass Flute",
                                       shortName: "B. Fl.",
                                       family: .woodwind,
                                       soundID: "wind.flutes.flute.bass",
                                       program: 74,
                                       transposition: "-P8")

    /// Bassoon (`bassoon`), sounding as General MIDI program 71 (Bassoon) by default.
    public static let bassoon = Self(catalogID: "bassoon",
                                     name: "Bassoon",
                                     shortName: "Bsn.",
                                     family: .woodwind,
                                     soundID: "wind.reed.bassoon",
                                     program: 71)

    /// Bass Recorder (`bass-recorder`), sounding as General MIDI program 75 (Recorder) by default.
    public static let bassRecorder = Self(catalogID: "bass-recorder",
                                          name: "Bass Recorder",
                                          shortName: "B. Rec.",
                                          family: .woodwind,
                                          soundID: "wind.flutes.recorder.bass",
                                          program: 75,
                                          transposition: "+P8")

    /// Bass Saxophone (`bass-saxophone`), sounding as General MIDI program 68 (Baritone Sax) by default.
    public static let bassSaxophone = Self(catalogID: "bass-saxophone",
                                           name: "Bass Saxophone",
                                           shortName: "B. Sax.",
                                           family: .woodwind,
                                           soundID: "wind.reed.saxophone.bass",
                                           program: 68,
                                           transposition: "-M16")

    /// Clarinet in A (`clarinet-in-a`), sounding as General MIDI program 72 (Clarinet) by default.
    public static let clarinetInA = Self(catalogID: "clarinet-in-a",
                                         name: "Clarinet in A",
                                         shortName: "Cl.",
                                         family: .woodwind,
                                         soundID: "wind.reed.clarinet.a",
                                         program: 72,
                                         transposition: "-m3")

    /// Clarinet in B♭ (`clarinet-in-b-flat`), sounding as General MIDI program 72 (Clarinet) by default.
    public static let clarinetInBFlat = Self(catalogID: "clarinet-in-b-flat",
                                             name: "Clarinet in B♭",
                                             shortName: "Cl.",
                                             family: .woodwind,
                                             soundID: "wind.reed.clarinet.bflat",
                                             program: 72,
                                             transposition: "-M2",
                                             isPrimary: true)

    /// Clarinet in E♭ (`clarinet-in-e-flat`), sounding as General MIDI program 72 (Clarinet) by default.
    public static let clarinetInEFlat = Self(catalogID: "clarinet-in-e-flat",
                                             name: "Clarinet in E♭",
                                             shortName: "E♭ Cl.",
                                             family: .woodwind,
                                             soundID: "wind.reed.clarinet.eflat",
                                             program: 72,
                                             transposition: "+m3")

    /// Contrabass Clarinet (`contrabass-clarinet`), sounding as General MIDI program 72 (Clarinet) by default.
    public static let contrabassClarinet = Self(catalogID: "contrabass-clarinet",
                                                name: "Contrabass Clarinet",
                                                shortName: "Cb. Cl.",
                                                family: .woodwind,
                                                soundID: "wind.reed.clarinet.contrabass",
                                                program: 72,
                                                transposition: "-M16")

    /// Contrabassoon (`contrabassoon`), sounding as General MIDI program 71 (Bassoon) by default.
    public static let contrabassoon = Self(catalogID: "contrabassoon",
                                           name: "Contrabassoon",
                                           shortName: "Cbsn.",
                                           family: .woodwind,
                                           soundID: "wind.reed.contrabassoon",
                                           program: 71,
                                           transposition: "-P8")

    /// English Horn (`english-horn`), sounding as General MIDI program 70 (English Horn) by default.
    public static let englishHorn = Self(catalogID: "english-horn",
                                         name: "English Horn",
                                         shortName: "E. H.",
                                         family: .woodwind,
                                         soundID: "wind.reed.english-horn",
                                         program: 70,
                                         transposition: "-P5")

    /// Flute (`flute`), sounding as General MIDI program 74 (Flute) by default.
    public static let flute = Self(catalogID: "flute",
                                   name: "Flute",
                                   shortName: "Fl.",
                                   family: .woodwind,
                                   soundID: "wind.flutes.flute",
                                   program: 74)

    /// Harmonica (`harmonica`), sounding as General MIDI program 23 (Harmonica) by default.
    public static let harmonica = Self(catalogID: "harmonica",
                                       name: "Harmonica",
                                       shortName: "Hmca.",
                                       family: .woodwind,
                                       soundID: "wind.reed.harmonica",
                                       program: 23)

    /// Oboe (`oboe`), sounding as General MIDI program 69 (Oboe) by default.
    public static let oboe = Self(catalogID: "oboe",
                                  name: "Oboe",
                                  shortName: "Ob.",
                                  family: .woodwind,
                                  soundID: "wind.reed.oboe",
                                  program: 69)

    /// Oboe d’Amore (`oboe-d-amore`), sounding as General MIDI program 69 (Oboe) by default.
    public static let oboeDAmore = Self(catalogID: "oboe-d-amore",
                                        name: "Oboe d’Amore",
                                        shortName: "Ob. d’am.",
                                        family: .woodwind,
                                        soundID: "wind.reed.oboe-damore",
                                        program: 69,
                                        transposition: "-m3")

    /// Piccolo (`piccolo`), sounding as General MIDI program 73 (Piccolo) by default.
    public static let piccolo = Self(catalogID: "piccolo",
                                     name: "Piccolo",
                                     shortName: "Picc.",
                                     family: .woodwind,
                                     soundID: "wind.flutes.flute.piccolo",
                                     program: 73,
                                     transposition: "+P8")

    /// Soprano Recorder (`soprano-recorder`), sounding as General MIDI program 75 (Recorder) by default.
    public static let sopranoRecorder = Self(catalogID: "soprano-recorder",
                                             name: "Soprano Recorder",
                                             shortName: "S. Rec.",
                                             family: .woodwind,
                                             soundID: "wind.flutes.recorder.soprano",
                                             program: 75,
                                             transposition: "+P8")

    /// Soprano Saxophone (`soprano-saxophone`), sounding as General MIDI program 65 (Soprano Sax) by default.
    public static let sopranoSaxophone = Self(catalogID: "soprano-saxophone",
                                              name: "Soprano Saxophone",
                                              shortName: "S. Sax.",
                                              family: .woodwind,
                                              soundID: "wind.reed.saxophone.soprano",
                                              program: 65,
                                              transposition: "-M2")

    /// Tenor Recorder (`tenor-recorder`), sounding as General MIDI program 75 (Recorder) by default.
    public static let tenorRecorder = Self(catalogID: "tenor-recorder",
                                           name: "Tenor Recorder",
                                           shortName: "T. Rec.",
                                           family: .woodwind,
                                           soundID: "wind.flutes.recorder.tenor",
                                           program: 75)

    /// Tenor Saxophone (`tenor-saxophone`), sounding as General MIDI program 67 (Tenor Sax) by default.
    public static let tenorSaxophone = Self(catalogID: "tenor-saxophone",
                                            name: "Tenor Saxophone",
                                            shortName: "T. Sax.",
                                            family: .woodwind,
                                            soundID: "wind.reed.saxophone.tenor",
                                            program: 67,
                                            transposition: "-M9")

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let woodwinds: [Self] = [piccolo,
                                             flute,
                                             altoFlute,
                                             bassFlute,
                                             sopranoRecorder,
                                             altoRecorder,
                                             tenorRecorder,
                                             bassRecorder,
                                             oboe,
                                             oboeDAmore,
                                             englishHorn,
                                             clarinetInEFlat,
                                             clarinetInBFlat,
                                             clarinetInA,
                                             bassetHorn,
                                             altoClarinet,
                                             bassClarinet,
                                             contrabassClarinet,
                                             bassoon,
                                             contrabassoon,
                                             sopranoSaxophone,
                                             altoSaxophone,
                                             tenorSaxophone,
                                             baritoneSaxophone,
                                             bassSaxophone,
                                             harmonica]
}
