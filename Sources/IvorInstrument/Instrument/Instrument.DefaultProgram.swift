// © 2026 John Gary Pusey (see LICENSE.md)

extension Instrument {

    // MARK: Public Nested Types

    /// The General MIDI program, and optionally the bank, an instrument sounds as when nothing
    /// else assigns it a sound.
    ///
    /// Both are plain numbers. The program counts from 1, as General MIDI’s instrument list
    /// does. The bank is the combined 14-bit Bank Select value (MSB × 128 + LSB), the value sent.
    public struct DefaultProgram {

        // MARK: Public Initializers

        /// Creates a default program, returning `nil` if the program or bank is out of range.
        ///
        /// - Parameter program:    The program, 1–128.
        /// - Parameter bank:       The bank, 0–16,383, or `nil` to select none. Defaults to
        ///                         `nil`.
        public init?(program: Int,
                     bank: Int? = nil) {
            guard Self.programRange.contains(program),
                  bank.map(Self.bankRange.contains) ?? true
            else { return nil }

            self.bank = bank
            self.program = program
        }

        // MARK: Public Instance Properties

        /// The bank, 0–16,383, or `nil` to select none.
        public let bank: Int?

        /// The program, 1–128.
        public let program: Int
    }
}

// MARK: -

extension Instrument.DefaultProgram {

    // MARK: Public Type Properties

    /// The valid banks: 0–16,383.
    public static let bankRange = 0...16_383

    /// The valid programs: 1–128.
    public static let programRange = 1...128
}

// MARK: - Codable

extension Instrument.DefaultProgram: Codable {

    // MARK: Public Initializers

    /// Creates a default program by decoding from the provided decoder.
    ///
    /// - Parameter decoder:    The decoder to read from.
    ///
    /// - Throws:   `DecodingError` if the encoded data is invalid or corrupted, or if the program
    ///             or bank is out of range.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        let program = try container.decode(Int.self,
                                           forKey: .program)

        let bank = try container.decodeIfPresent(Int.self,
                                                 forKey: .bank)

        guard let value = Self(program: program,
                               bank: bank)
        else { throw DecodingError.dataCorruptedError(forKey: .program,
                                                      in: container,
                                                      debugDescription: "Invalid program or bank: \(program), \(bank.map(String.init) ?? "none")") }

        self = value
    }

    // MARK: Public Instance Methods

    /// Encodes this default program into the provided encoder.
    ///
    /// - Parameter encoder:    The encoder to write to.
    ///
    /// - Throws:   `EncodingError` if the value cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        //
        // Maintain order:
        //
        try container.encode(program,
                             forKey: .program)

        try container.encodeIfPresent(bank,
                                      forKey: .bank)
    }

    // MARK: Private Nested Types

    private enum CodingKeys: String, CodingKey {
        case bank
        case program
    }
}

// MARK: - Hashable

extension Instrument.DefaultProgram: Hashable {
}

// MARK: - Sendable

extension Instrument.DefaultProgram: Sendable {
}
