// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument {

    // MARK: Public Nested Types

    /// Where a copy of a catalog or library entry came from: the entry’s ID, and the entry’s
    /// profile as it was when copied.
    ///
    /// A copy of a library entry has a ``libraryID`` and follows the library. Its ``catalogID``
    /// only records the catalog entry behind the library’s definition, if there is one. At least
    /// one of the two is always set.
    ///
    /// Comparing the snapshot with the copy’s profile tells whether the copy has been edited
    /// (``Instrument/isEdited``); comparing it with the entry’s current profile tells whether the
    /// entry has changed since (``Instrument/PendingUpdate``). Names aren’t part of
    /// the snapshot, since they never count.
    ///
    /// There is deliberately no public initializer: origins come only from copying an entry, as
    /// ``InstrumentCatalog/Entry/instrument()`` and ``Instrument/LibraryEntry/instrument()`` do,
    /// from updating or linking a copy (see ``Instrument/refreshSnapshot(from:)`` and
    /// ``Instrument/link(to:)``), and from decoding.
    public struct Origin {

        // MARK: Public Instance Properties

        /// The ID of the catalog entry the definition was copied from, directly or by way of the
        /// library, or `nil` if there’s none behind it.
        public let catalogID: CatalogID?

        /// The ID of the library entry the definition was copied from, or `nil` if it was copied
        /// straight from the catalog.
        public let libraryID: LibraryID?

        /// The entry’s profile as it was when copied.
        public let snapshot: Profile

        // MARK: Internal Initializers

        internal init(catalogID: CatalogID,
                      snapshot: Profile) {
            self.catalogID = catalogID
            self.libraryID = nil
            self.snapshot = snapshot
        }

        internal init(libraryID: LibraryID,
                      catalogID: CatalogID?,
                      snapshot: Profile) {
            self.catalogID = catalogID
            self.libraryID = libraryID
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
    /// - Throws:   `DecodingError` if the encoded data is invalid or corrupted, or if it has
    ///             neither a catalog ID nor a library ID.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        let catalogID = try container.decodeIfPresent(Instrument.CatalogID.self,
                                                      forKey: .catalogID)

        let libraryID = try container.decodeIfPresent(Instrument.LibraryID.self,
                                                      forKey: .libraryID)

        let snapshot = try container.decode(Instrument.Profile.self,
                                            forKey: .snapshot)

        if let libraryID {
            self.init(libraryID: libraryID,
                      catalogID: catalogID,
                      snapshot: snapshot)
        } else if let catalogID {
            self.init(catalogID: catalogID,
                      snapshot: snapshot)
        } else {
            throw DecodingError.dataCorruptedError(forKey: .catalogID,
                                                   in: container,
                                                   debugDescription: "Instrument origin with neither a catalog ID nor a library ID")
        }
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
        try container.encodeIfPresent(libraryID,
                                      forKey: .libraryID)

        try container.encodeIfPresent(catalogID,
                                      forKey: .catalogID)

        try container.encode(snapshot,
                             forKey: .snapshot)
    }

    // MARK: Private Nested Types

    private enum CodingKeys: String, CodingKey {
        case catalogID
        case libraryID
        case snapshot
    }
}

// MARK: - Hashable

extension Instrument.Origin: Hashable {
}

// MARK: - Sendable

extension Instrument.Origin: Sendable {
}
