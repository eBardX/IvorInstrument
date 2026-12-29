// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument.Profile {

    // MARK: Public Nested Types

    /// The facts a profile holds, for saying which of them differ between two profiles (see
    /// ``Instrument/Profile/differingFields(from:)``).
    public enum Field {
        /// How long a player needs to pick the instrument up.
        case changeTime

        /// The clefs the instrument’s music is written in.
        case clefs

        /// The General MIDI program the instrument sounds as by default.
        case defaultProgram

        /// The family the instrument belongs to.
        case family

        /// The thresholds a pedal harp’s pedaling is checked against.
        case harpPedalRules

        /// Whether the instrument is a pedal harp.
        case isPedalHarp

        /// The most notes one player can sound at once.
        case maximumPolyphony

        /// The pedals and footswitches the instrument has.
        case pedals

        /// The written pitches the instrument can play.
        case ranges

        /// The MusicXML standard sound the instrument corresponds to.
        case soundID

        /// The interval the instrument sounds from its written pitch.
        case transposition
    }
}

// MARK: - CaseIterable

extension Instrument.Profile.Field: CaseIterable {
}

// MARK: - Hashable

extension Instrument.Profile.Field: Hashable {
}

// MARK: - Sendable

extension Instrument.Profile.Field: Sendable {
}
