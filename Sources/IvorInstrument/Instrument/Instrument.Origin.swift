// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument {

    // MARK: Public Nested Types

    /// Where a copy of a catalog entry came from: the entry’s ID, and the entry’s profile as it
    /// was when copied.
    ///
    /// Comparing the snapshot with the copy’s profile tells whether the copy has been edited
    /// (``Instrument/isEdited``); comparing it with the entry’s current profile tells whether the
    /// catalog has changed since (``InstrumentCatalog/hasChanged(_:)``). Names aren’t part of
    /// the snapshot, since they never count.
    ///
    /// There is deliberately no public initializer: origins come only from
    /// ``InstrumentCatalog/Entry/instrument()``, and from decoding.
    public struct Origin {

        // MARK: Public Instance Properties

        /// The ID of the catalog entry the definition was copied from.
        public let catalogID: CatalogID

        /// The catalog entry’s profile as it was when copied.
        public let snapshot: Profile

        // MARK: Internal Initializers

        internal init(catalogID: CatalogID,
                      snapshot: Profile) {
            self.catalogID = catalogID
            self.snapshot = snapshot
        }
    }
}

// MARK: - Codable

extension Instrument.Origin: Codable {

    // MARK: Public Initializers

    /// Creates an origin by decoding from the provided decoder.
    ///
    /// - Parameter decoder:    The decoder to read from.
    ///
    /// - Throws:   `DecodingError` if the encoded data is invalid or corrupted.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        try self.init(catalogID: container.decode(Instrument.CatalogID.self,
                                                  forKey: .catalogID),
                      snapshot: container.decode(Instrument.Profile.self,
                                                 forKey: .snapshot))
    }

    // MARK: Public Instance Methods

    /// Encodes this origin into the provided encoder.
    ///
    /// - Parameter encoder:    The encoder to write to.
    ///
    /// - Throws:   `EncodingError` if the value cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        //
        // Maintain order:
        //
        try container.encode(catalogID,
                             forKey: .catalogID)

        try container.encode(snapshot,
                             forKey: .snapshot)
    }

    // MARK: Private Nested Types

    private enum CodingKeys: String, CodingKey {
        case catalogID
        case snapshot
    }
}

// MARK: - Hashable

extension Instrument.Origin: Hashable {
}

// MARK: - Sendable

extension Instrument.Origin: Sendable {
}
