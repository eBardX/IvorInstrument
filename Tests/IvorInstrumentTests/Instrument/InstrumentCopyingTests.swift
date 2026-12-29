// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentCopyingTests {
}

// MARK: -

extension InstrumentCopyingTests {
    @Test
    func forLibrary_catalogCopyOrPlainIsUnchanged() throws {
        let viola = InstrumentCatalog.Entry.viola.instrument()
        let shawm = try makeInstrument("Shawm")

        #expect(viola.forLibrary(copiedFrom: nil) == viola)
        #expect(shawm.forLibrary(copiedFrom: libraryEntry(viola)) == shawm)
    }

    @Test
    func forLibrary_entryGoneTakesCatalogEntryAsItIs() throws {
        let copy = try libraryEntry(staleCopy(edited: false)).instrument()
        let plainCopy = try libraryEntry(makeInstrument("Shawm")).instrument()
        let otherEntry = try Instrument.LibraryEntry(libraryID: "library-2",
                                                     definition: makeInstrument("Shawm"))

        #expect(copy.forLibrary(copiedFrom: nil).origin == InstrumentCatalog.Entry.clarinetInBFlat.instrument().origin)
        #expect(copy.forLibrary(copiedFrom: otherEntry).origin == InstrumentCatalog.Entry.clarinetInBFlat.instrument().origin)
        #expect(plainCopy.forLibrary(copiedFrom: nil).origin == nil)
    }

    @Test
    func forLibrary_libraryCopyTakesEntrysOrigin() throws {
        let entry = try libraryEntry(staleCopy(edited: false))
        var copy = entry.instrument()

        copy.rename(to: "Mine")

        let saved = copy.forLibrary(copiedFrom: entry)

        #expect(saved.name == "Mine")
        #expect(saved.origin == entry.definition.origin)
        #expect(InstrumentCatalog.pendingUpdate(for: saved) != nil)
    }

    @Test
    func initCopying_defaultsToEntryLabels() {
        let entry = InstrumentCatalog.Entry.hornInF
        let copy = Instrument(copying: entry, name: nil, shortName: "ignored")

        #expect(copy == entry.instrument())
    }

    @Test
    func initCopying_emptyNameUsesEntryLabels() {
        let entry = InstrumentCatalog.Entry.hornInF

        #expect(Instrument(copying: entry, name: "  ", shortName: nil) == entry.instrument())
    }

    @Test
    func initCopying_fileLabels() {
        let entry = InstrumentCatalog.Entry.hornInF
        let copy = Instrument(copying: entry, name: "Horn 1", shortName: nil)

        #expect(copy.name == "Horn 1")
        #expect(copy.shortName == nil)
        #expect(copy.profile == entry.profile)
        #expect(copy.origin?.catalogID == entry.catalogID)
        #expect(!copy.isEdited)
    }

    @Test
    func link_leavesLabelsAndProfile() {
        let entry = InstrumentCatalog.Entry.viola
        var instrument = entry.instrument()

        instrument.rename(to: "Viola 1")
        instrument.link(to: libraryEntry(entry.instrument()))

        #expect(instrument.name == "Viola 1")
        #expect(instrument.profile == entry.profile)
        #expect(instrument.origin?.libraryID == "library-1")
        #expect(instrument.origin?.catalogID == entry.catalogID)
    }

    @Test
    func refreshSnapshot_fromLibrary() throws {
        let copy = try libraryEntry(makeInstrument("Shawm")).instrument()
        let changed = try libraryEntry(makeInstrument("Bass Shawm",
                                                      profile: Instrument.Profile(family: .woodwind)))
        var kept = copy

        let isKept = kept.refreshSnapshot(from: .library(changed))

        #expect(isKept)
        #expect(kept.profile == copy.profile)
        #expect(kept.isEdited)
        #expect(changed.pendingUpdate(for: kept) == nil)
    }

    @Test
    func refreshSnapshot_keepsProfile() throws {
        var copy = try staleCopy(edited: true)
        let profile = copy.profile

        let changed = copy.refreshSnapshot(from: .catalog(.clarinetInBFlat))

        #expect(changed)
        #expect(copy.profile == profile)
        #expect(copy.origin?.snapshot == InstrumentCatalog.Entry.clarinetInBFlat.profile)
        #expect(copy.isEdited)
        #expect(InstrumentCatalog.pendingUpdate(for: copy) == nil)
    }

    @Test
    func refreshSnapshot_libraryCopyRefusesCatalogEntry() throws {
        var copy = try libraryEntry(staleCopy(edited: false)).instrument()
        let before = copy

        let changed = copy.refreshSnapshot(from: .catalog(.clarinetInBFlat))

        #expect(!changed)
        #expect(copy == before)
    }

    @Test
    func refreshSnapshot_wrongEntryChangesNothing() throws {
        var copy = try staleCopy(edited: false)
        let before = copy

        let changed = copy.refreshSnapshot(from: .catalog(.hornInF))

        #expect(!changed)
        #expect(copy == before)
    }

    @Test
    func replaceProfile_fromLibrary() throws {
        var copy = try libraryEntry(makeInstrument("Shawm")).instrument()
        let changed = try libraryEntry(makeInstrument("Bass Shawm",
                                                      profile: Instrument.Profile(family: .woodwind)))

        let isReplaced = copy.replaceProfile(from: .library(changed))

        #expect(isReplaced)
        #expect(copy.profile.family == .woodwind)
        #expect(copy.name == "Shawm")
        #expect(!copy.isEdited)
        #expect(changed.pendingUpdate(for: copy) == nil)
    }

    @Test
    func replaceProfile_libraryCopyRefusesCatalogEntry() throws {
        var copy = try libraryEntry(staleCopy(edited: false)).instrument()
        let before = copy

        let changed = copy.replaceProfile(from: .catalog(.clarinetInBFlat))

        #expect(!changed)
        #expect(copy == before)
    }

    @Test
    func replaceProfile_takesEntryProfile() throws {
        var copy = try staleCopy(edited: true)

        copy.rename(to: "Clarinet 1")

        let changed = copy.replaceProfile(from: .catalog(.clarinetInBFlat))

        #expect(changed)
        #expect(copy.profile == InstrumentCatalog.Entry.clarinetInBFlat.profile)
        #expect(copy.name == "Clarinet 1")
        #expect(!copy.isEdited)
        #expect(InstrumentCatalog.pendingUpdate(for: copy) == nil)
    }

    @Test
    func replaceProfile_wrongEntryChangesNothing() throws {
        var copy = try makeInstrument("Plain")
        let before = copy

        let changed = copy.replaceProfile(from: .catalog(.hornInF))

        #expect(!changed)
        #expect(copy == before)
    }
}
