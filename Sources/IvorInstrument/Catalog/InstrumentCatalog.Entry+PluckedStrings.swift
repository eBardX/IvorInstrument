// © 2026 John Gary Pusey (see LICENSE.md)

internal import XestiTools

extension InstrumentCatalog.Entry {

    // MARK: Public Type Properties

    /// Guitar (`guitar`), sounding as General MIDI program 25 (Nylon Guitar) by default.
    ///
    /// The ranges assume standard tuning.
    public static let guitar = Self(catalogID: "guitar",
                                    name: "Guitar",
                                    shortName: "Gtr.",
                                    alternativeNames: ["Acoustic Guitar (nylon)"],
                                    family: .pluckedString,
                                    soundID: "pluck.guitar.nylon-string",
                                    program: 25,
                                    transposition: "-P8",
                                    ranges: "E3...B5 | E3...A5 | E3...E5",
                                    clefs: [.treble],
                                    maximumPolyphony: 6)

    /// Harp (`harp`), sounding as General MIDI program 47 (Orchestral Harp) by default.
    public static let harp = Self(catalogID: "harp",
                                  name: "Harp",
                                  shortName: "Hp.",
                                  alternativeNames: ["Orchestral Harp"],
                                  family: .pluckedString,
                                  soundID: "pluck.harp",
                                  program: 47,
                                  ranges: "C♭1...G♯7",
                                  clefs: [.treble, .bass],
                                  isPedalHarp: true,
                                  maximumPolyphony: 8)

    // MARK: Internal Type Properties

    //
    // In score order.
    //
    internal static let pluckedStrings: [Self] = [harp,
                                                  guitar]
}
