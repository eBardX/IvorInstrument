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
    ///                         entry’s, when `name` is `nil`.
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

    /// Records the catalog entry’s current profile as this copy’s snapshot, leaving the
    /// profile itself alone: the copy keeps its own facts and is no longer reported as having
    /// a pending update until the entry changes again.
    ///
    /// - Parameter entry:  The catalog entry this instrument was copied from.
    ///
    /// - Returns:  `true` if the snapshot was refreshed; `false`, changing nothing, if this
    ///             instrument wasn’t copied from `entry`.
    @discardableResult
    public mutating func refreshSnapshot(from entry: InstrumentCatalog.Entry) -> Bool {
        guard origin?.catalogID == entry.catalogID
        else { return false }

        origin = Origin(catalogID: entry.catalogID,
                        snapshot: entry.profile)

        return true
    }

    /// Replaces this copy’s profile with the catalog entry’s current one, and records that
    /// profile as the snapshot, so the copy is no longer edited. The name and short name are
    /// kept.
    ///
    /// - Parameter entry:  The catalog entry this instrument was copied from.
    ///
    /// - Returns:  `true` if the profile was replaced; `false`, changing nothing, if this
    ///             instrument wasn’t copied from `entry`.
    @discardableResult
    public mutating func replaceProfile(from entry: InstrumentCatalog.Entry) -> Bool {
        guard origin?.catalogID == entry.catalogID
        else { return false }

        origin = Origin(catalogID: entry.catalogID,
                        snapshot: entry.profile)
        profile = entry.profile

        return true
    }
}
