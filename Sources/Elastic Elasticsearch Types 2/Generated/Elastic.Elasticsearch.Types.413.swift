public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslUntypedDecayFunction: Hashable, Sendable, JSON.Coded {
        public var multiValueMode: Elastic.Elasticsearch.QueryDslUntypedDecayFunction.MultiValueMode?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.QueryDslUntypedDecayFunction.Additional]

        public init(
            multiValueMode: Elastic.Elasticsearch.QueryDslUntypedDecayFunction.MultiValueMode? = nil,
            additional: [String: Elastic.Elasticsearch.QueryDslUntypedDecayFunction.Additional] = [:]
        ) {
            self.multiValueMode = multiValueMode
            self.additional = additional
        }
    }
}

extension Elastic.Elasticsearch.QueryDslUntypedDecayFunction.MultiValueMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "min": .min
            case "max": .max
            case "avg": .avg
            case "sum": .sum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .min: "min"
        case .max: "max"
        case .avg: "avg"
        case .sum: "sum"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslUntypedDecayFunction {
    public enum MultiValueMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case max
        case avg
        case sum
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslUntypedDecayFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Additional: Hashable, Sendable, JSON.Coded {
        public var decay: Double?
        public var offset: JSON?
        public var scale: JSON?
        public var origin: JSON?

        public init(decay: Double? = nil, offset: JSON? = nil, scale: JSON? = nil, origin: JSON? = nil) {
            self.decay = decay
            self.offset = offset
            self.scale = scale
            self.origin = origin
        }
    }
}
