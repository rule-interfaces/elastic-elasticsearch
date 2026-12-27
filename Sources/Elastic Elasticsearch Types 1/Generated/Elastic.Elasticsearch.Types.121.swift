public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsBoxPlotAggregate: Hashable, Sendable, JSON.Coded {
        public var min: Double
        public var max: Double
        public var q1: Double
        public var q2: Double
        public var q3: Double
        public var lower: Double
        public var upper: Double
        public var meta: [String: JSON]?
        public var minAsString: String?
        public var maxAsString: String?
        public var q1AsString: String?
        public var q2AsString: String?
        public var q3AsString: String?
        public var lowerAsString: String?
        public var upperAsString: String?

        public init(
            min: Double,
            max: Double,
            q1: Double,
            q2: Double,
            q3: Double,
            lower: Double,
            upper: Double,
            meta: [String: JSON]? = nil,
            minAsString: String? = nil,
            maxAsString: String? = nil,
            q1AsString: String? = nil,
            q2AsString: String? = nil,
            q3AsString: String? = nil,
            lowerAsString: String? = nil,
            upperAsString: String? = nil
        ) {
            self.min = min
            self.max = max
            self.q1 = q1
            self.q2 = q2
            self.q3 = q3
            self.lower = lower
            self.upper = upper
            self.meta = meta
            self.minAsString = minAsString
            self.maxAsString = maxAsString
            self.q1AsString = q1AsString
            self.q2AsString = q2AsString
            self.q3AsString = q3AsString
            self.lowerAsString = lowerAsString
            self.upperAsString = upperAsString
        }
    }
}
