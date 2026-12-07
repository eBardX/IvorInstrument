// © 2026 John Gary Pusey (see LICENSE.md)

public import IvorTuning

extension Instrument {

    // MARK: Public Nested Types

    /// The interval a transposing instrument sounds from its written pitch, such as down a major
    /// second for a clarinet in B♭.
    ///
    /// A transposition is never a unison: an instrument that sounds as written has no
    /// transposition at all. Pitches in a work are always stored at sounding (concert) pitch; a
    /// transposition only decides how they’re written (see
    /// ``writtenPitch(forConcert:concertKey:)``).
    ///
    /// Its string value is the interval with a sign for its direction, such as `"-M2"` for a
    /// clarinet in B♭, `"+P8"` for a piccolo or `"-M9"` for a tenor saxophone.
    public struct Transposition {

        // MARK: Public Initializers

        /// Creates a transposition from a directed interval, returning `nil` for a unison.
        ///
        /// - Parameter interval:   The interval from written to sounding pitch.
        public init?(_ interval: DirectedInterval<Interval>) {
            guard interval.direction != .same
            else { return nil }

            self.interval = interval
        }

        /// Creates a transposition by parsing its string value, such as `"-M2"` or `"+P8"`.
        ///
        /// The sign may also be written as a minus sign (`−`).
        ///
        /// - Parameter stringValue:    The string value to parse.
        ///
        /// - Throws:   ``ParseError`` if `stringValue` is empty, has no sign, has no valid
        ///             interval after its sign, or is a unison.
        public init(stringValue: String) throws(ParseError) {
            guard let sign = stringValue.first
            else { throw .empty }

            let direction: PitchDirection

            switch sign {
            case "+":
                direction = .ascending

            case "-",
                 "−":
                direction = .descending

            default:
                throw .missingSign(stringValue)
            }

            guard let interval = Interval(plain: String(stringValue.dropFirst()))
            else { throw .invalidInterval(stringValue) }

            guard !interval.isUnison
            else { throw .unison(stringValue) }

            self.interval = DirectedInterval(interval: interval,
                                             direction: direction)
        }

        // MARK: Public Instance Properties

        /// The interval from written to sounding pitch.
        public let interval: DirectedInterval<Interval>
    }
}

// MARK: -

extension Instrument.Transposition {

    // MARK: Public Instance Properties

    /// The interval from sounding to written pitch: ``interval`` in the opposite direction.
    public var inverse: DirectedInterval<Interval> {
        DirectedInterval(interval: interval.interval,
                         direction: interval.direction == .ascending ? .descending : .ascending)
    }

    /// The number of semitones from written to sounding pitch, negative when the instrument
    /// sounds lower than written: −2 for a clarinet in B♭, +12 for a piccolo.
    public var semitones: Int {
        let size = interval.interval.size.intValue
        let degree = (size - 1) % 7
        let octaves = (size - 1) / 7
        let isPerfectType = [0, 3, 4].contains(degree)
        let offset = Self._semitoneOffset(of: interval.interval.quality,
                                          isPerfectType: isPerfectType)
        let magnitude = Self.majorScaleSemitones[degree] + (12 * octaves) + offset

        return interval.direction == .descending ? -magnitude : magnitude
    }

    /// The string value of this transposition: its interval with a sign for its direction,
    /// such as `"-M2"`.
    public var stringValue: String {
        (interval.direction == .descending ? "-" : "+") + interval.interval.description
    }

    // MARK: Private Type Properties

    private static let majorScaleSemitones = [0, 2, 4, 5, 7, 9, 11]

    // MARK: Private Type Methods

    //
    // Semitones above (or below) the major or perfect interval of the same size.
    //
    private static func _semitoneOffset(of quality: Interval.Quality,
                                        isPerfectType: Bool) -> Int {
        let flatBase = isPerfectType ? 0 : -1

        return switch quality {
        case .augmented:
            1

        case .diminished:
            flatBase - 1

        case .doublyAugmented:
            2

        case .doublyDiminished:
            flatBase - 2

        case .major,
                .perfect:
            0

        case .minor:
            -1

        case .quadruplyAugmented:
            4

        case .quadruplyDiminished:
            flatBase - 4

        case .triplyAugmented:
            3

        case .triplyDiminished:
            flatBase - 3
        }
    }
}

// MARK: - Codable

extension Instrument.Transposition: Codable {

    // MARK: Public Initializers

    /// Creates a transposition by decoding its string value from the provided decoder.
    ///
    /// - Parameter decoder:    The decoder to read from.
    ///
    /// - Throws:   `DecodingError` if the encoded value isn’t a valid transposition.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        let stringValue = try container.decode(String.self)

        do {
            try self.init(stringValue: stringValue)
        } catch {
            throw DecodingError.dataCorruptedError(in: container,
                                                   debugDescription: error.message)
        }
    }

    // MARK: Public Instance Methods

    /// Encodes this transposition’s string value into the provided encoder.
    ///
    /// - Parameter encoder:    The encoder to write to.
    ///
    /// - Throws:   `EncodingError` if the value cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()

        try container.encode(stringValue)
    }
}

// MARK: - CustomStringConvertible

extension Instrument.Transposition: CustomStringConvertible {

    // MARK: Public Instance Properties

    /// The string value of this transposition (see ``stringValue``).
    public var description: String {
        stringValue
    }
}

// MARK: - Hashable

extension Instrument.Transposition: Hashable {
}

// MARK: - Sendable

extension Instrument.Transposition: Sendable {
}
