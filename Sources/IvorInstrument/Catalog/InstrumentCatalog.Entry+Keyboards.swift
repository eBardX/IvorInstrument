// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Celesta (`celesta`), sounding as General MIDI program 9 (Celesta) by default.
    public static let celesta = Self(catalogID: "celesta",
                                     name: "Celesta",
                                     shortName: "Cel.",
                                     family: .keyboard,
                                     soundID: "keyboard.celesta",
                                     program: 9,
                                     transposition: "+P8",
                                     ranges: "C3...C7")

    /// Organ (`organ`), sounding as General MIDI program 20 (Church Organ) by default.
    ///
    /// The range is that of the manuals at 8′ pitch; the pedals’ written range lies within it.
    public static let organ = Self(catalogID: "organ",
                                   name: "Organ",
                                   shortName: "Org.",
                                   family: .keyboard,
                                   soundID: "keyboard.organ.pipe",
                                   program: 20,
                                   ranges: "C2...C7")

    /// Piano (`piano`), sounding as General MIDI program 1 (Acoustic Grand Piano) by default.
    public static let piano = Self(catalogID: "piano",
                                   name: "Piano",
                                   shortName: "Pno.",
                                   family: .keyboard,
                                   soundID: "keyboard.piano",
                                   program: 1,
                                   ranges: "A0...C8")

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let keyboards: [Self] = [piano,
                                             celesta,
                                             organ]
}
