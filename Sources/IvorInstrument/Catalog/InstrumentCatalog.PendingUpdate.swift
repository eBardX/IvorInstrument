// © 2026 John Gary Pusey (see LICENSE.md)

extension InstrumentCatalog {

    // MARK: Public Nested Types

    /// A change to a catalog entry that a copy of it hasn’t taken up yet (see
    /// ``InstrumentCatalog/pendingUpdate(for:)``).
    public struct PendingUpdate {

        // MARK: Public Instance Properties

        /// The facts the entry changed since the copy was made (or last updated): the fields in
        /// which the copy’s snapshot differs from the entry’s current profile.
        public let changedFields: Set<Instrument.Profile.Field>

        /// The catalog entry, as it is now.
        public let entry: Entry

        /// A Boolean value indicating whether the copy has been edited, in which case updating
        /// it would replace the edits (see ``Instrument/isEdited``).
        public let isEdited: Bool
    }
}

// MARK: - Hashable

extension InstrumentCatalog.PendingUpdate: Hashable {
}

// MARK: - Sendable

extension InstrumentCatalog.PendingUpdate: Sendable {
}
