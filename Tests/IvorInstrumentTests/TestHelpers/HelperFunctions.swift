// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import IvorTiming
import IvorTuning
import Testing
import XestiTools

// MARK: -

internal func catalogIDs(maximumPolyphony: Instrument.Polyphony?) -> Set<String> {
    Set(InstrumentCatalog.entries
        .filter { $0.profile.maximumPolyphony == maximumPolyphony }
        .map(\.catalogID.stringValue))
}

internal func codingRoundTrip<Value: Codable>(_ value: Value) throws -> Value {
    try JSONDecoder().decode(Value.self, from: JSONEncoder().encode(value))
}

internal func decodeJSON<Value: Decodable>(_ type: Value.Type,
                                           _ json: String) throws -> Value {
    try JSONDecoder().decode(type, from: Data(json.utf8))
}

internal func encodedJSON(_ value: some Encodable) throws -> String {
    let encoder = JSONEncoder()

    encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]

    return try #require(String(bytes: encoder.encode(value), encoding: .utf8))
}

internal func libraryEntry(_ instrument: Instrument) -> Instrument.LibraryEntry {
    Instrument.LibraryEntry(libraryID: "library-1",
                            definition: instrument)
}

internal func major(_ fifths: Int) throws -> Key {
    try #require(Key.diatonic(fifths: fifths, mode: .major))
}

internal func makeInstrument(_ name: String,
                             shortName: String? = nil,
                             profile: Instrument.Profile = Instrument.Profile()) throws -> Instrument {
    try #require(Instrument(name: name,
                            shortName: shortName,
                            profile: profile))
}

internal func makeProgram(_ program: Int,
                          bank: Int? = nil) throws -> Instrument.DefaultProgram {
    try #require(Instrument.DefaultProgram(program: program,
                                           bank: bank))
}

//
// Ranges in the catalog's compact form: grades separated by `|`, spans by `,`.
//
internal func makeRanges(_ text: String) throws -> Instrument.Ranges {
    let grades = try text.split(separator: "|").map { grade in
        try grade.split(separator: ",").map { try span(String($0.filter { $0 != " " })) }
    }

    return try Instrument.Ranges(possible: grades.first ?? [],
                                 professional: grades.count > 1 ? grades[1] : nil,
                                 amateur: grades.count > 2 ? grades[2] : nil)
}

internal func makeTransposition(_ stringValue: String) throws -> Instrument.Transposition {
    try Instrument.Transposition(stringValue: stringValue)
}

internal func match(_ names: String...,
                    in library: [Instrument],
                    soundID: Instrument.SoundID? = nil,
                    hint: InstrumentCatalog.TranspositionHint? = nil,
                    isChoral: Bool = false) -> String? {
    InstrumentMatcher(library: library.map(libraryEntry)).match(names: names,
                                                                soundID: soundID,
                                                                transposition: hint,
                                                                isChoral: isChoral)?.definition.name
}

internal func match(_ names: String...,
                    soundID: Instrument.SoundID? = nil,
                    hint: InstrumentCatalog.TranspositionHint? = nil,
                    isChoral: Bool = false) -> String? {
    InstrumentCatalog.match(names: names,
                            soundID: soundID,
                            transposition: hint,
                            isChoral: isChoral)?.catalogID.stringValue
}

internal func matchingNames(_ name: String,
                            in library: [Instrument]) -> [String] {
    InstrumentMatcher(library: library.map(libraryEntry)).matches(names: [name],
                                                                  soundID: nil,
                                                                  transposition: nil).map(\.definition.name)
}

// The pitch of this letter and accidental in octave 4.
internal func octave4Pitch(_ letter: Pitch.Letter,
                           _ accidental: Pitch.Accidental) -> Pitch {
    Pitch(pitchClass: PitchClass(letter: letter,
                                 accidental: accidental),
          octave: .init(intValue: 4)!)        // swiftlint:disable:this force_unwrapping
}

internal func pitch(_ plain: String) -> Pitch {
    Pitch(plain: plain)!        // swiftlint:disable:this force_unwrapping
}

// A positive wall duration of `numerator / denominator` seconds, which must be exact as a
// `Double`.
internal func positiveSeconds(_ numerator: Int,
                              _ denominator: Int = 1) -> PositiveDuration<WallDuration> {
    // swiftlint:disable:next force_unwrapping
    PositiveDuration(WallDuration(doubleValue: Double(numerator) / Double(denominator))!)!
}

internal func span(_ stringValue: String) throws -> Instrument.Ranges.Span {
    try Instrument.Ranges.Span(stringValue: stringValue)
}

// The number of semitones from C0 to this pitch, for comparing pitches by how they sound.
internal func semitones(_ pitch: Pitch) -> Int {
    let letter = [Pitch.Letter.c: 0, .d: 2, .e: 4, .f: 5, .g: 7, .a: 9, .b: 11][pitch.letter] ?? 0

    return (12 * pitch.octave.intValue) + letter + pitch.accidental.order
}

//
// A copy of the clarinet in B♭ made before the catalog entry had a transposition; edited,
// if asked, by a changed program.
//
internal func staleCopy(edited: Bool) throws -> Instrument {
    var old = InstrumentCatalog.Entry.clarinetInBFlat.profile

    old.transposition = nil

    var copy = try makeInstrument("Clarinet in B♭",
                                  shortName: "Cl.",
                                  profile: old)

    copy.origin = Instrument.Origin(catalogID: "clarinet-in-b-flat",
                                    snapshot: old)

    if edited {
        copy.profile.defaultProgram = try makeProgram(71)
    }

    return copy
}
