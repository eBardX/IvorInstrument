// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument {

    // MARK: Public Nested Types

    /// The facts about an instrument: everything in its definition except its name and short
    /// name.
    ///
    /// These are the fields that count when deciding whether a copy of a catalog entry has been
    /// edited, or whether the catalog entry has changed since it was copied (see
    /// ``Instrument/isEdited`` and ``InstrumentCatalog/hasChanged(_:)``). An empty profile
    /// describes an unconstrained instrument, such as ``Instrument/vanilla``.
    public struct Profile {

        // MARK: Public Initializers

        /// Creates a profile.
        ///
        /// - Parameter family:         The family the instrument belongs to, or `nil` for none.
        ///                             Defaults to `nil`.
        /// - Parameter soundID:        The MusicXML standard sound the instrument corresponds
        ///                             to, or `nil` for none. Defaults to `nil`.
        /// - Parameter defaultProgram: The General MIDI program the instrument sounds as when
        ///                             nothing else assigns it a sound, or `nil` for none.
        ///                             Defaults to `nil`.
        /// - Parameter transposition:  The interval the instrument sounds from its written
        ///                             pitch, or `nil` if it sounds as written. Defaults to
        ///                             `nil`.
        public init(family: Family? = nil,
                    soundID: SoundID? = nil,
                    defaultProgram: DefaultProgram? = nil,
                    transposition: Transposition? = nil) {
            self.defaultProgram = defaultProgram
            self.family = family
            self.soundID = soundID
            self.transposition = transposition
        }

        // MARK: Public Instance Properties

        /// The General MIDI program the instrument sounds as when nothing else assigns it a
        /// sound, or `nil` for none.
        public var defaultProgram: DefaultProgram?

        /// The family the instrument belongs to, or `nil` for none.
        public var family: Family?

        /// The MusicXML standard sound the instrument corresponds to, or `nil` for none.
        public var soundID: SoundID?

        /// The interval the instrument sounds from its written pitch, or `nil` if it sounds as
        /// written.
        public var transposition: Transposition?
    }
}

// MARK: -

extension Instrument.Profile {

    // MARK: Public Instance Properties

    /// A Boolean value indicating whether this profile holds no facts at all, as an
    /// unconstrained instrument’s does.
    public var isEmpty: Bool {
        defaultProgram == nil && family == nil && soundID == nil && transposition == nil
    }

    // MARK: Public Instance Methods

    /// Returns the facts that differ between this profile and another.
    ///
    /// - Parameter other:  The profile to compare with.
    ///
    /// - Returns:  The fields whose values differ; empty if the profiles are equal.
    public func differingFields(from other: Self) -> Set<Field> {
        var fields: Set<Field> = []

        if defaultProgram != other.defaultProgram {
            fields.insert(.defaultProgram)
        }

        if family != other.family {
            fields.insert(.family)
        }

        if soundID != other.soundID {
            fields.insert(.soundID)
        }

        if transposition != other.transposition {
            fields.insert(.transposition)
        }

        return fields
    }
}

// MARK: - Codable

extension Instrument.Profile: Codable {

    // MARK: Public Initializers

    /// Creates a profile by decoding from the provided decoder.
    ///
    /// - Parameter decoder:    The decoder to read from.
    ///
    /// - Throws:   `DecodingError` if the encoded data is invalid or corrupted.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        try self.init(family: container.decodeIfPresent(Instrument.Family.self,
                                                        forKey: .family),
                      soundID: container.decodeIfPresent(Instrument.SoundID.self,
                                                         forKey: .soundID),
                      defaultProgram: container.decodeIfPresent(Instrument.DefaultProgram.self,
                                                                forKey: .defaultProgram),
                      transposition: container.decodeIfPresent(Instrument.Transposition.self,
                                                               forKey: .transposition))
    }

    // MARK: Public Instance Methods

    /// Encodes this profile into the provided encoder, leaving out the facts it doesn’t hold.
    ///
    /// - Parameter encoder:    The encoder to write to.
    ///
    /// - Throws:   `EncodingError` if the value cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        //
        // Maintain order:
        //
        try container.encodeIfPresent(family,
                                      forKey: .family)

        try container.encodeIfPresent(soundID,
                                      forKey: .soundID)

        try container.encodeIfPresent(defaultProgram,
                                      forKey: .defaultProgram)

        try container.encodeIfPresent(transposition,
                                      forKey: .transposition)
    }

    // MARK: Private Nested Types

    private enum CodingKeys: String, CodingKey {
        case defaultProgram
        case family
        case soundID
        case transposition
    }
}

// MARK: - Hashable

extension Instrument.Profile: Hashable {
}

// MARK: - Sendable

extension Instrument.Profile: Sendable {
}
