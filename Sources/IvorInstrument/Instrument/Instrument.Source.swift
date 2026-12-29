// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument {

    // MARK: Public Nested Types

    /// Something a definition can be a copy of, as it is now: an entry in the catalog, or one in
    /// the user’s own library.
    ///
    /// The definition’s ``Instrument/origin`` records which, and what it was like then.
    public enum Source {
        /// A catalog entry.
        case catalog(InstrumentCatalog.Entry)

        /// A library entry.
        case library(LibraryEntry)
    }
}

// MARK: -

extension Instrument.Source {

    // MARK: Public Instance Properties

    /// The source’s current profile.
    public var profile: Instrument.Profile {
        switch self {
        case let .catalog(entry):
            entry.profile

        case let .library(entry):
            entry.definition.profile
        }
    }

    // MARK: Internal Instance Properties

    //
    // The origin of a copy made now.
    //
    internal var origin: Instrument.Origin {
        switch self {
        case let .catalog(entry):
            Instrument.Origin(catalogID: entry.catalogID,
                              snapshot: entry.profile)

        case let .library(entry):
            entry.origin
        }
    }

    // MARK: Internal Instance Methods

    //
    // Whether a definition with `origin` is a copy of this. A copy of a library entry isn't one
    // of the catalog entry behind it: it follows the library.
    //
    internal func isSource(of origin: Instrument.Origin) -> Bool {
        switch self {
        case let .catalog(entry):
            origin.libraryID == nil && origin.catalogID == entry.catalogID

        case let .library(entry):
            origin.libraryID == entry.libraryID
        }
    }
}

// MARK: - Hashable

extension Instrument.Source: Hashable {
}

// MARK: - Sendable

extension Instrument.Source: Sendable {
}
