// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument {

    // MARK: Public Nested Types

    /// A definition in the user’s own library of instruments, with its ID there: what
    /// ``InstrumentCatalog/Entry`` is to the catalog.
    public struct LibraryEntry {

        // MARK: Public Initializers

        /// Creates a library entry.
        ///
        /// - Parameter libraryID:  The ID of the definition in the library.
        /// - Parameter definition: The definition, as the library has it now.
        public init(libraryID: LibraryID,
                    definition: Instrument) {
            self.definition = definition
            self.libraryID = libraryID
        }

        // MARK: Public Instance Properties

        /// The definition, as the library has it now.
        public let definition: Instrument

        /// The ID of the definition in the library.
        public let libraryID: LibraryID
    }
}

// MARK: -

extension Instrument.LibraryEntry {

    // MARK: Public Instance Methods

    /// Returns a copy of this entry’s definition, recording this entry and its current profile
    /// as the copy’s origin.
    ///
    /// The origin also names the catalog entry behind the definition, if there is one.
    ///
    /// - Returns:  The copy, which isn’t edited (see ``Instrument/isEdited``).
    public func instrument() -> Instrument {
        var instrument = definition

        instrument.origin = origin

        return instrument
    }

    /// Returns what updating a copy of this entry would take up from the library.
    ///
    /// - Parameter instrument: The instrument definition.
    ///
    /// - Returns:  The pending update, or `nil` if `instrument` isn’t a copy of this entry, or
    ///             the entry’s profile hasn’t changed since the copy was made or last updated.
    public func pendingUpdate(for instrument: Instrument) -> Instrument.PendingUpdate? {
        Instrument.PendingUpdate(of: instrument,
                                 from: .library(self))
    }

    // MARK: Internal Instance Properties

    //
    // The origin of a copy made now.
    //
    internal var origin: Instrument.Origin {
        Instrument.Origin(libraryID: libraryID,
                          catalogID: definition.origin?.catalogID,
                          snapshot: definition.profile)
    }
}

// MARK: - Hashable

extension Instrument.LibraryEntry: Hashable {
}

// MARK: - Sendable

extension Instrument.LibraryEntry: Sendable {
}
