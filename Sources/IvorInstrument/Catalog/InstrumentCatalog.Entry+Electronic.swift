// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Ondes Martenot (`ondes-martenot`), sounding as General MIDI program 81 (Lead 1 (square)) by default.
    public static let ondesMartenot = Self(catalogID: "ondes-martenot",
                                           name: "Ondes Martenot",
                                           shortName: "O. M.",
                                           family: .electronic,
                                           soundID: "keyboard.ondes-martenot",
                                           program: 81)

    /// Synthesizer (`synthesizer`), sounding as General MIDI program 82 (Lead 2 (sawtooth)) by default.
    public static let synthesizer = Self(catalogID: "synthesizer",
                                         name: "Synthesizer",
                                         shortName: "Synth.",
                                         family: .electronic,
                                         soundID: "synth.tone.sawtooth",
                                         program: 82)

    /// Theremin (`theremin`), sounding as General MIDI program 81 (Lead 1 (square)) by default.
    public static let theremin = Self(catalogID: "theremin",
                                      name: "Theremin",
                                      shortName: "Thm.",
                                      family: .electronic,
                                      soundID: "synth.theremin",
                                      program: 81)

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let electronic: [Self] = [theremin,
                                              ondesMartenot,
                                              synthesizer]
}
