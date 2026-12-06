// © 2026 John Gary Pusey (see LICENSE.md)

import Foundation
@testable import IvorInstrument
import IvorTiming
import IvorTuning
import Testing

// MARK: -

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

// The pitch of this letter and accidental in octave 4.
internal func octave4Pitch(_ letter: Pitch.Letter,
                           _ accidental: Pitch.Accidental) -> Pitch {
    Pitch(pitchClass: PitchClass(letter: letter,
                                 accidental: accidental),
          octave: .init(intValue: 4)!)        // swiftlint:disable:this force_unwrapping
}

// A positive wall duration of `numerator / denominator` seconds, which must be exact as a
// `Double`.
internal func positiveSeconds(_ numerator: Int,
                              _ denominator: Int = 1) -> PositiveDuration<WallDuration> {
    // swiftlint:disable:next force_unwrapping
    PositiveDuration(WallDuration(doubleValue: Double(numerator) / Double(denominator))!)!
}
