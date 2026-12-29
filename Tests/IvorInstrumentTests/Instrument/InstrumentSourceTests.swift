// © 2026 John Gary Pusey (see LICENSE.md)

@testable import IvorInstrument
import Testing
import XestiTools

struct InstrumentSourceTests {
}

// MARK: -

extension InstrumentSourceTests {
    @Test
    func hashable() {
        let entry = libraryEntry(InstrumentCatalog.Entry.viola.instrument())
        let sources: Set<Instrument.Source> = [.catalog(.viola),
                                               .catalog(.viola),
                                               .catalog(.violin),
                                               .library(entry),
                                               .library(entry)]

        #expect(sources.count == 3)
    }

    @Test
    func isSource_catalog() throws {
        let source = Instrument.Source.catalog(.viola)
        let direct = try #require(InstrumentCatalog.Entry.viola.instrument().origin)
        let other = try #require(InstrumentCatalog.Entry.violin.instrument().origin)

        #expect(source.isSource(of: direct))
        #expect(!source.isSource(of: other))
    }

    @Test
    func isSource_catalogEntryBehindLibraryCopy() {
        let entry = libraryEntry(InstrumentCatalog.Entry.viola.instrument())

        #expect(entry.origin.catalogID == "viola")
        #expect(!Instrument.Source.catalog(.viola).isSource(of: entry.origin))
    }

    @Test
    func isSource_library() throws {
        let definition = InstrumentCatalog.Entry.viola.instrument()
        let entry = libraryEntry(definition)
        let otherEntry = Instrument.LibraryEntry(libraryID: "library-2",
                                                 definition: definition)
        let source = Instrument.Source.library(entry)

        #expect(source.isSource(of: entry.origin))
        #expect(!source.isSource(of: otherEntry.origin))
        #expect(try !source.isSource(of: #require(definition.origin)))
    }

    @Test
    func origin_catalog() {
        let origin = Instrument.Source.catalog(.viola).origin

        #expect(origin.libraryID == nil)
        #expect(origin.catalogID == "viola")
        #expect(origin.snapshot == InstrumentCatalog.Entry.viola.profile)
    }

    @Test
    func origin_library() throws {
        let entry = try libraryEntry(staleCopy(edited: true))
        let origin = Instrument.Source.library(entry).origin

        #expect(origin.libraryID == "library-1")
        #expect(origin.catalogID == "clarinet-in-b-flat")
        #expect(origin.snapshot == entry.definition.profile)
    }

    @Test
    func profile() throws {
        let entry = try libraryEntry(staleCopy(edited: true))

        #expect(Instrument.Source.catalog(.viola).profile == InstrumentCatalog.Entry.viola.profile)
        #expect(Instrument.Source.library(entry).profile == entry.definition.profile)
    }
}
