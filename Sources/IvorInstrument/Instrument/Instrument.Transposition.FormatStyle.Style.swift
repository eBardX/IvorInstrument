// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument.Transposition.FormatStyle {

    // MARK: Public Nested Types

    /// The forms a transposition can be formatted in.
    public enum Style {
        /// The transposition in words, such as “Down a major 2nd” or “Up an octave.”
        case descriptive

        /// The interval with a sign for its direction, such as “−M2” or “+P8.”
        case signed
    }
}

// MARK: - Codable

extension Instrument.Transposition.FormatStyle.Style: Codable {
}

// MARK: - Hashable

extension Instrument.Transposition.FormatStyle.Style: Hashable {
}

// MARK: - Sendable

extension Instrument.Transposition.FormatStyle.Style: Sendable {
}
