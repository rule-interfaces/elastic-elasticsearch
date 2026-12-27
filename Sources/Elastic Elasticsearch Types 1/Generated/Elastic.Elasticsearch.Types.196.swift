public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsStandardDeviationBounds: Hashable, Sendable, JSON.Coded {
        public var upper: Elastic.Elasticsearch.AggregationsStandardDeviationBounds.Upper
        public var lower: Elastic.Elasticsearch.AggregationsStandardDeviationBounds.Lower
        public var upperPopulation: Elastic.Elasticsearch.AggregationsStandardDeviationBounds.UpperPopulation
        public var lowerPopulation: Elastic.Elasticsearch.AggregationsStandardDeviationBounds.LowerPopulation
        public var upperSampling: Elastic.Elasticsearch.AggregationsStandardDeviationBounds.UpperSampling
        public var lowerSampling: Elastic.Elasticsearch.AggregationsStandardDeviationBounds.LowerSampling

        public init(
            upper: Elastic.Elasticsearch.AggregationsStandardDeviationBounds.Upper,
            lower: Elastic.Elasticsearch.AggregationsStandardDeviationBounds.Lower,
            upperPopulation: Elastic.Elasticsearch.AggregationsStandardDeviationBounds.UpperPopulation,
            lowerPopulation: Elastic.Elasticsearch.AggregationsStandardDeviationBounds.LowerPopulation,
            upperSampling: Elastic.Elasticsearch.AggregationsStandardDeviationBounds.UpperSampling,
            lowerSampling: Elastic.Elasticsearch.AggregationsStandardDeviationBounds.LowerSampling
        ) {
            self.upper = upper
            self.lower = lower
            self.upperPopulation = upperPopulation
            self.lowerPopulation = lowerPopulation
            self.upperSampling = upperSampling
            self.lowerSampling = lowerSampling
        }
    }
}

extension Elastic.Elasticsearch.AggregationsStandardDeviationBounds.Upper {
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

extension Elastic.Elasticsearch.AggregationsStandardDeviationBounds.Lower {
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

extension Elastic.Elasticsearch.AggregationsStandardDeviationBounds.UpperPopulation {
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

extension Elastic.Elasticsearch.AggregationsStandardDeviationBounds.LowerPopulation {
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

extension Elastic.Elasticsearch.AggregationsStandardDeviationBounds.UpperSampling {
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

extension Elastic.Elasticsearch.AggregationsStandardDeviationBounds.LowerSampling {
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

extension Elastic.Elasticsearch.AggregationsStandardDeviationBounds {
    public enum Upper: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsStandardDeviationBounds {
    public enum Lower: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsStandardDeviationBounds {
    public enum UpperPopulation: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsStandardDeviationBounds {
    public enum LowerPopulation: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsStandardDeviationBounds {
    public enum UpperSampling: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.AggregationsStandardDeviationBounds {
    public enum LowerSampling: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
