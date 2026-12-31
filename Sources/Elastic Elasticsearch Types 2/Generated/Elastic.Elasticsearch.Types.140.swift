public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsExtendedStatsBucketAggregate: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var min: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.Min
        public var max: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.Max
        public var avg: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.Avg
        public var sum: Double
        public var sumOfSquares: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.SumOfSquares
        public var variance: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.Variance
        public var variancePopulation: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.VariancePopulation
        public var varianceSampling: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.VarianceSampling
        public var stdDeviation: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.StdDeviation
        public var stdDeviationPopulation: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.StdDeviationPopulation
        public var stdDeviationSampling: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.StdDeviationSampling
        public var meta: [String: JSON]?
        public var minAsString: String?
        public var maxAsString: String?
        public var avgAsString: String?
        public var sumAsString: String?
        public var stdDeviationBounds: Elastic.Elasticsearch.AggregationsStandardDeviationBounds?
        public var sumOfSquaresAsString: String?
        public var varianceAsString: String?
        public var variancePopulationAsString: String?
        public var varianceSamplingAsString: String?
        public var stdDeviationAsString: String?
        public var stdDeviationBoundsAsString: Elastic.Elasticsearch.AggregationsStandardDeviationBoundsAsString?

        @inline(never)
        public init(
            count: Int64,
            min: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.Min,
            max: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.Max,
            avg: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.Avg,
            sum: Double,
            sumOfSquares: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.SumOfSquares,
            variance: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.Variance,
            variancePopulation: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.VariancePopulation,
            varianceSampling: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.VarianceSampling,
            stdDeviation: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.StdDeviation,
            stdDeviationPopulation: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.StdDeviationPopulation,
            stdDeviationSampling: Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.StdDeviationSampling,
            meta: [String: JSON]? = nil,
            minAsString: String? = nil,
            maxAsString: String? = nil,
            avgAsString: String? = nil,
            sumAsString: String? = nil,
            stdDeviationBounds: Elastic.Elasticsearch.AggregationsStandardDeviationBounds? = nil,
            sumOfSquaresAsString: String? = nil,
            varianceAsString: String? = nil,
            variancePopulationAsString: String? = nil,
            varianceSamplingAsString: String? = nil,
            stdDeviationAsString: String? = nil,
            stdDeviationBoundsAsString: Elastic.Elasticsearch.AggregationsStandardDeviationBoundsAsString? = nil
        ) {
            self.count = count
            self.min = min
            self.max = max
            self.avg = avg
            self.sum = sum
            self.sumOfSquares = sumOfSquares
            self.variance = variance
            self.variancePopulation = variancePopulation
            self.varianceSampling = varianceSampling
            self.stdDeviation = stdDeviation
            self.stdDeviationPopulation = stdDeviationPopulation
            self.stdDeviationSampling = stdDeviationSampling
            self.meta = meta
            self.minAsString = minAsString
            self.maxAsString = maxAsString
            self.avgAsString = avgAsString
            self.sumAsString = sumAsString
            self.stdDeviationBounds = stdDeviationBounds
            self.sumOfSquaresAsString = sumOfSquaresAsString
            self.varianceAsString = varianceAsString
            self.variancePopulationAsString = variancePopulationAsString
            self.varianceSamplingAsString = varianceSamplingAsString
            self.stdDeviationAsString = stdDeviationAsString
            self.stdDeviationBoundsAsString = stdDeviationBoundsAsString
        }
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.Min {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.Max {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.Avg {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.SumOfSquares {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.Variance {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.VariancePopulation {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.VarianceSampling {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.StdDeviation {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.StdDeviationPopulation {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate.StdDeviationSampling {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate {
    public enum Min: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate {
    public enum Max: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate {
    public enum Avg: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate {
    public enum SumOfSquares: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate {
    public enum Variance: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate {
    public enum VariancePopulation: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate {
    public enum VarianceSampling: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate {
    public enum StdDeviation: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate {
    public enum StdDeviationPopulation: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsExtendedStatsBucketAggregate {
    public enum StdDeviationSampling: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
