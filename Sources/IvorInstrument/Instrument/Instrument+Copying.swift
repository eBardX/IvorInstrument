// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument {

    // MARK: Public Initializers

    /// Creates a copy of a catalog entry under the given labels, recording the entry and its
    /// current profile as the copy’s origin, as an importer does for an instrument it matched
    /// to the catalog.
    ///
    /// The labels never count as an edit, so the copy isn’t edited (see ``isEdited``).
    ///
    /// - Parameter entry:      The catalog entry to copy.
    /// - Parameter name:       The display name, or `nil` (or a name with nothing in it) for
    ///                         the entry’s.
    /// - Parameter shortName:  The short name, or `nil` for none. Ignored, in favor of the
    ///                         entry’s, when `name` is `nil` or has nothing in it.
    public init(copying entry: InstrumentCatalog.Entry,
                name: String?,
                shortName: String?) {
        let origin = Origin(catalogID: entry.catalogID,
                            snapshot: entry.profile)

        if let name,
           let copy = Self(name: name,
                           shortName: shortName,
                           profile: entry.profile,
                           origin: origin) {
            self = copy
        } else {
            self = entry.instrument()
        }
    }

    // MARK: Public Instance Methods

    /// Returns this definition as the library should keep it: the same, but following the
    /// catalog rather than the library.
    ///
    /// A copy of a library entry holds no snapshot of the catalog entry behind it, so it takes
    /// the origin of the library definition it was copied from. If the library no longer has
    /// that, it takes the catalog entry’s current profile as its snapshot. Any other definition
    /// is returned unchanged.
    ///
    /// - Parameter entry:  The library entry this definition was copied from, or `nil` if it
    ///                     wasn’t copied from one or the library no longer has it.
    ///
    /// - Returns:  The definition, whose origin, if any, has no library ID.
    public func forLibrary(copiedFrom entry: LibraryEntry?) -> Self {
        guard let libraryID = origin?.libraryID
        else { return self }

        var definition = self

        if let entry,
           entry.libraryID == libraryID {
            definition.origin = entry.definition.origin
        } else {
            definition.origin = origin?.catalogID.flatMap(InstrumentCatalog.entry).map { Source.catalog($0).origin }
        }

        return definition
    }

    /// Makes this definition a copy of a library entry, as when it has just been saved there,
    /// leaving its labels and profile alone.
    ///
    /// - Parameter entry:  The library entry.
    public mutating func link(to entry: LibraryEntry) {
        origin = entry.origin
    }

    /// Records the source’s current profile as this copy’s snapshot, leaving the profile itself
    /// alone: the copy keeps its own facts and is no longer reported as having a pending update
    /// until the source changes again.
    ///
    /// - Parameter source: The catalog or library entry this instrument was copied from.
    ///
    /// - Returns:  `true` if the snapshot was refreshed; `false`, changing nothing, if this
    ///             instrument wasn’t copied from `source`.
    @discardableResult
    public mutating func refreshSnapshot(from source: Source) -> Bool {
        guard let origin,
              source.isSource(of: origin)
        else { return false }

        self.origin = source.origin

        return true
    }

    /// Replaces this copy’s profile with the source’s current one, and records that profile as
    /// the snapshot, so the copy is no longer edited. The name and short name are kept.
    ///
    /// - Parameter source: The catalog or library entry this instrument was copied from.
    ///
    /// - Returns:  `true` if the profile was replaced; `false`, changing nothing, if this
    ///             instrument wasn’t copied from `source`.
    @discardableResult
    public mutating func replaceProfile(from source: Source) -> Bool {
        guard refreshSnapshot(from: source)
        else { return false }

        profile = source.profile

        return true
    }
}
