// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentLibraryEntryTests {
}

// MARK: -

extension InstrumentLibraryEntryTests {
    @Test
    func hashable() throws {
        let shawm = try makeInstrument("Shawm")
        let entries: Set = [libraryEntry(shawm),
                            libraryEntry(shawm),
                            Instrument.LibraryEntry(libraryID: "library-2",
                                                    definition: shawm)]

        #expect(entries.count == 2)
    }

    @Test
    func instrument_ofCatalogCopy_followsTheLibraryOnly() throws {
        let entry = try libraryEntry(staleCopy(edited: true))
        let copy = entry.instrument()
        let origin = try #require(copy.origin)

        #expect(copy.name == entry.definition.name)
        #expect(copy.profile == entry.definition.profile)
        #expect(origin.libraryID == entry.libraryID)
        #expect(origin.catalogID == "clarinet-in-b-flat")
        #expect(origin.snapshot == entry.definition.profile)
        #expect(!copy.isEdited)
        #expect(!InstrumentCatalog.hasChanged(origin))
        #expect(InstrumentCatalog.pendingUpdate(for: copy) == nil)
        #expect(entry.pendingUpdate(for: copy) == nil)
    }

    @Test
    func instrument_ofPlainDefinition_hasNoCatalogID() throws {
        let copy = try libraryEntry(makeInstrument("Shawm")).instrument()

        #expect(copy.origin?.libraryID == "library-1")
        #expect(copy.origin?.catalogID == nil)
    }

    @Test
    func pendingUpdate_changedEntry() throws {
        let copy = try libraryEntry(makeInstrument("Shawm")).instrument()
        var edited = copy

        edited.profile.family = .keyboard

        let changed = try libraryEntry(makeInstrument("Bass Shawm",
                                                      profile: Instrument.Profile(family: .woodwind)))
        let update = try #require(changed.pendingUpdate(for: copy))

        #expect(update.source == .library(changed))
        #expect(update.changedFields == [.family])
        #expect(!update.isEdited)
        #expect(changed.pendingUpdate(for: edited)?.isEdited == true)
    }

    @Test
    func pendingUpdate_notACopy() throws {
        let entry = try libraryEntry(makeInstrument("Shawm",
                                                    profile: Instrument.Profile(family: .woodwind)))
        let otherCopy = try Instrument.LibraryEntry(libraryID: "library-2",
                                                    definition: makeInstrument("Shawm")).instrument()

        #expect(entry.pendingUpdate(for: otherCopy) == nil)
        #expect(entry.pendingUpdate(for: InstrumentCatalog.Entry.viola.instrument()) == nil)
        #expect(try entry.pendingUpdate(for: makeInstrument("Shawm")) == nil)
    }
}
