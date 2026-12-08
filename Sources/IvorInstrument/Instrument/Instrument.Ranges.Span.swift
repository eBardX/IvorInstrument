// © 2026 John Gary Pusey (see LICENSE.md)

public import IvorTuning

extension Instrument.Ranges {

    // MARK: Public Nested Types

    /// A stretch of pitches an instrument can play, from a lowest to a highest pitch, both
    /// included.
    ///
    /// A span can be a single pitch, such as a lone pedal tone below a gap, whose lowest and
    /// highest are the same pitch. Pitches are compared by their height in 12-tone equal
    /// temperament, so a span’s ends at the same height must be spelled the same.
    ///
    /// Its string value is its two pitches joined by `...`, such as `"E3...C7"`, or a
    /// single-pitch span’s pitch alone, such as `"B♭1"`.
    public struct Span {

        // MARK: Public Initializers

        /// Creates a span of a single pitch.
        ///
        /// - Parameter pitch:  The pitch.
        public init(_ pitch: Pitch) {
            self.highest = pitch
            self.lowest = pitch
        }

        /// Creates a span from its lowest and highest pitches.
        ///
        /// - Parameter lowest:     The lowest pitch.
        /// - Parameter highest:    The highest pitch.
        ///
        /// - Throws:   ``Instrument/Ranges/ValidationError/invertedSpan(lowest:highest:)`` if
        ///             `lowest` is higher than `highest`, or
        ///             ``Instrument/Ranges/ValidationError/enharmonicEnds(lowest:highest:)`` if
        ///             they’re at the same height but spelled differently.
        public init(lowest: Pitch,
                    highest: Pitch) throws(ValidationError) {
            let lowestHeight = lowest.edo12Height
            let highestHeight = highest.edo12Height

            guard lowestHeight <= highestHeight
            else { throw .invertedSpan(lowest: lowest, highest: highest) }

            guard lowestHeight < highestHeight || lowest == highest
            else { throw .enharmonicEnds(lowest: lowest, highest: highest) }

            self.highest = highest
            self.lowest = lowest
        }

        /// Creates a span by parsing its string value, such as `"E3...C7"` or `"B♭1"`.
        ///
        /// Only the forms ``stringValue`` produces are accepted, so every span round-trips
        /// exactly: `"B♭1...B♭1"` is rejected, as is a pitch spelled another way, such as
        /// `"Bb1"`.
        ///
        /// - Parameter stringValue:    The string value to parse.
        ///
        /// - Throws:   ``Instrument/Ranges/ValidationError/invalidSpan(_:)`` if `stringValue`
        ///             isn’t in one of those forms, or another ``Instrument/Ranges/ValidationError``
        ///             if its pitches don’t make a span.
        public init(stringValue: String) throws(ValidationError) {
            let parts = stringValue.split(separator: Self.separator,
                                          omittingEmptySubsequences: false)
                .map(String.init)

            switch parts.count {
            case 1:
                guard let pitch = Self._parsePitch(parts[0])
                else { throw .invalidSpan(stringValue) }

                self.init(pitch)

            case 2:
                guard let lowest = Self._parsePitch(parts[0]),
                      let highest = Self._parsePitch(parts[1]),
                      lowest != highest
                else { throw .invalidSpan(stringValue) }

                try self.init(lowest: lowest,
                              highest: highest)

            default:
                throw .invalidSpan(stringValue)
            }
        }

        // MARK: Public Instance Properties

        /// The highest pitch, included in the span.
        public let highest: Pitch

        /// The lowest pitch, included in the span.
        public let lowest: Pitch
    }
}

// MARK: -

extension Instrument.Ranges.Span {

    // MARK: Public Instance Properties

    /// A Boolean value indicating whether this span is a single pitch.
    public var isSinglePitch: Bool {
        lowest == highest
    }

    /// The string value of this span: its two pitches joined by `...`, such as `"E3...C7"`, or
    /// a single-pitch span’s pitch alone, such as `"B♭1"`.
    public var stringValue: String {
        isSinglePitch
            ? Self.text(lowest)
            : Self.text(lowest) + Self.separator + Self.text(highest)
    }

    // MARK: Internal Type Methods

    //
    // A pitch as spans write it: without a natural sign, as "E3" or "B♭1".
    //
    internal static func text(_ pitch: Pitch) -> String {
        pitch.stringValue(omitNatural: true)
    }

    // MARK: Internal Instance Properties

    internal var highestHeight: Int {
        highest.edo12Height
    }

    internal var lowestHeight: Int {
        lowest.edo12Height
    }

    // MARK: Internal Instance Methods

    internal func contains(_ other: Self) -> Bool {
        lowestHeight <= other.lowestHeight && other.highestHeight <= highestHeight
    }

    internal func transposed(by interval: DirectedInterval<Interval>) -> Self? {
        guard let lowest = lowest.transposed(by: interval),
              let highest = highest.transposed(by: interval)
        else { return nil }

        return isSinglePitch ? Self(lowest) : try? Self(lowest: lowest, highest: highest)
    }

    // MARK: Private Type Properties

    private static let separator = "..."

    // MARK: Private Type Methods

    private static func _parsePitch(_ text: String) -> Pitch? {
        guard let pitch = Pitch(plain: text),
              Self.text(pitch) == text
        else { return nil }

        return pitch
    }
}

// MARK: - Codable

extension Instrument.Ranges.Span: Codable {

    // MARK: Public Initializers

    /// Creates a span by decoding its string value from the provided decoder.
    ///
    /// - Parameter decoder:    The decoder to read from.
    ///
    /// - Throws:   `DecodingError` if the encoded value isn’t a valid span.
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

    /// Encodes this span’s string value into the provided encoder.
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

extension Instrument.Ranges.Span: CustomStringConvertible {

    // MARK: Public Instance Properties

    /// The string value of this span (see ``stringValue``).
    public var description: String {
        stringValue
    }
}

// MARK: - Hashable

extension Instrument.Ranges.Span: Hashable {
}

// MARK: - Sendable

extension Instrument.Ranges.Span: Sendable {
}
