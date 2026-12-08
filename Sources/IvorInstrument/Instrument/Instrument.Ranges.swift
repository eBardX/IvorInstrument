// © 2026 John Gary Pusey (see LICENSE.md)

internal import IvorTuning

extension Instrument {

    // MARK: Public Nested Types

    /// The written pitches an instrument can play, in three nested grades: what it can play at
    /// all, what a professional player can be expected to play, and what an amateur can.
    ///
    /// Each grade is a list of ``Span``s, in ascending order with gaps between them, such as a
    /// trombone’s pedal tones below a gap. The possible range is required; the professional
    /// and amateur ranges are optional, and a missing one is the same as the next wider grade
    /// (see ``spans(for:)``). Each grade lies within the next wider one.
    ///
    /// Ranges are written pitches, as the player reads them; a transposing instrument’s
    /// sounding ranges come from ``sounding(through:)``. Pitches are compared by their height
    /// in 12-tone equal temperament.
    public struct Ranges {

        // MARK: Public Initializers

        /// Creates ranges, checking that they’re valid.
        ///
        /// - Parameter possible:       The spans the instrument can play at all.
        /// - Parameter professional:   The spans a professional player can be expected to play,
        ///                             or `nil` for the same as `possible`. Defaults to `nil`.
        /// - Parameter amateur:        The spans an amateur player can be expected to play, or
        ///                             `nil` for the same as the professional range. Defaults to
        ///                             `nil`.
        ///
        /// - Throws:   ``ValidationError/noSpans(_:)`` for a grade given with no spans,
        ///             ``ValidationError/spansNotSeparated(_:)`` for a grade whose spans aren’t
        ///             in ascending order with a gap between each, or
        ///             ``ValidationError/notNested(_:)`` for a grade that isn’t within the next
        ///             wider one.
        public init(possible: [Span],
                    professional: [Span]? = nil,
                    amateur: [Span]? = nil) throws(ValidationError) {
            try Self._validate(possible,
                               grade: .possible,
                               within: nil)
            try Self._validate(professional,
                               grade: .professional,
                               within: possible)
            try Self._validate(amateur,
                               grade: .amateur,
                               within: professional ?? possible)

            self.amateur = amateur
            self.possible = possible
            self.professional = professional
        }

        // MARK: Public Instance Properties

        /// The spans an amateur player can be expected to play, or `nil` for the same as the
        /// professional range.
        public let amateur: [Span]?

        /// The spans the instrument can play at all.
        public let possible: [Span]

        /// The spans a professional player can be expected to play, or `nil` for the same as
        /// the possible range.
        public let professional: [Span]?
    }
}

// MARK: -

extension Instrument.Ranges {

    // MARK: Public Instance Methods

    /// Returns these written ranges moved to sounding pitch through the given transposition.
    ///
    /// - Parameter transposition:  The instrument’s transposition, or `nil` if it sounds as
    ///                             written.
    ///
    /// - Returns:  The sounding ranges; `self` if `transposition` is `nil`; or `nil` if a
    ///             bound can’t be moved (it would fall outside the representable octaves).
    public func sounding(through transposition: Instrument.Transposition?) -> Self? {
        guard let transposition
        else { return self }

        return _transposed(by: transposition.interval)
    }

    /// Returns the spans of the given grade, falling back to the next wider grade where it
    /// isn’t given.
    ///
    /// - Parameter grade:  The grade.
    ///
    /// - Returns:  The grade’s spans.
    public func spans(for grade: Instrument.Grade) -> [Span] {
        switch grade {
        case .amateur:
            amateur ?? professional ?? possible

        case .possible:
            possible

        case .professional:
            professional ?? possible
        }
    }

    /// Returns the written ranges whose sounding ranges, through the given transposition, are
    /// these: the inverse of ``sounding(through:)``.
    ///
    /// - Parameter transposition:  The instrument’s transposition, or `nil` if it sounds as
    ///                             written.
    ///
    /// - Returns:  The written ranges; `self` if `transposition` is `nil`; or `nil` if a bound
    ///             can’t be moved.
    public func written(fromSounding transposition: Instrument.Transposition?) -> Self? {
        guard let transposition
        else { return self }

        return _transposed(by: transposition.inverse)
    }

    // MARK: Private Type Methods

    private static func _validate(_ spans: [Span]?,
                                  grade: Instrument.Grade,
                                  within wider: [Span]?) throws(ValidationError) {
        guard let spans
        else { return }

        guard !spans.isEmpty
        else { throw .noSpans(grade) }

        for (lower, upper) in zip(spans, spans.dropFirst())
        where upper.lowestHeight - lower.highestHeight < 2 {
            throw .spansNotSeparated(grade)
        }

        guard let wider
        else { return }

        for span in spans
        where !wider.contains(where: { $0.contains(span) }) {
            throw .notNested(grade)
        }
    }

    // MARK: Private Instance Methods

    private func _transposed(by interval: DirectedInterval<Interval>) -> Self? {
        func move(_ spans: [Span]) -> [Span]? {
            let moved = spans.compactMap { $0.transposed(by: interval) }

            return moved.count == spans.count ? moved : nil
        }

        guard let possible = move(possible)
        else { return nil }

        var professional: [Span]?
        var amateur: [Span]?

        if let spans = self.professional {
            guard let moved = move(spans)
            else { return nil }

            professional = moved
        }

        if let spans = self.amateur {
            guard let moved = move(spans)
            else { return nil }

            amateur = moved
        }

        return try? Self(possible: possible,
                         professional: professional,
                         amateur: amateur)
    }
}

// MARK: - Codable

extension Instrument.Ranges: Codable {

    // MARK: Public Initializers

    /// Creates ranges by decoding from the provided decoder: a span list for each grade given,
    /// keyed by the grade’s name.
    ///
    /// - Parameter decoder:    The decoder to read from.
    ///
    /// - Throws:   `DecodingError` if the encoded data is invalid or the ranges aren’t valid.
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let possible = try container.decode([Span].self,
                                            forKey: .possible)
        let professional = try container.decodeIfPresent([Span].self,
                                                         forKey: .professional)
        let amateur = try container.decodeIfPresent([Span].self,
                                                    forKey: .amateur)

        do {
            try self.init(possible: possible,
                          professional: professional,
                          amateur: amateur)
        } catch {
            throw DecodingError.dataCorrupted(DecodingError.Context(codingPath: container.codingPath,
                                                                    debugDescription: error.message))
        }
    }

    // MARK: Public Instance Methods

    /// Encodes these ranges into the provided encoder, leaving out the grades that fall back
    /// to the next wider one.
    ///
    /// - Parameter encoder:    The encoder to write to.
    ///
    /// - Throws:   `EncodingError` if the value cannot be encoded.
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        //
        // Maintain order:
        //
        try container.encode(possible,
                             forKey: .possible)

        try container.encodeIfPresent(professional,
                                      forKey: .professional)

        try container.encodeIfPresent(amateur,
                                      forKey: .amateur)
    }

    // MARK: Private Nested Types

    private enum CodingKeys: String, CodingKey {
        case amateur
        case possible
        case professional
    }
}

// MARK: - Hashable

extension Instrument.Ranges: Hashable {
}

// MARK: - Sendable

extension Instrument.Ranges: Sendable {
}
