// © 2026 John Gary Pusey (see LICENSE.md)

public import IvorTuning

extension InstrumentCatalog {

    // MARK: Public Nested Types

    /// What an imported file says about an instrument’s transposition, for matching it to the
    /// catalog (see ``InstrumentCatalog/match(name:soundID:transposition:)``).
    ///
    /// A file that says nothing about transposition gives no hint at all (`nil`), which is not
    /// the same as `.exact(nil)`: most files leave transposition out for an instrument that
    /// sounds as written, so silence can’t rule out a transposing entry.
    public enum TranspositionHint {
        /// The file states the transposition exactly, as MusicXML and ABC do; `nil` if it
        /// states that the instrument sounds as written.
        case exact(Instrument.Transposition?)

        /// The file names only the pitch class a written C sounds as, as Guido does (`B♭` for
        /// a clarinet in B♭).
        case pitchClass(PitchClass)
    }
}

// MARK: - Hashable

extension InstrumentCatalog.TranspositionHint: Hashable {
}

// MARK: - Sendable

extension InstrumentCatalog.TranspositionHint: Sendable {
}
