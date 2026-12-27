public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslDateDecayFunction: Hashable, Sendable, JSON.Coded {
        public var multiValueMode: Elastic.Elasticsearch.QueryDslDateDecayFunction.MultiValueMode?
        @Rest
        public var additional: [String: Elastic.Elasticsearch.QueryDslDateDecayFunction.Additional]

        public init(multiValueMode: Elastic.Elasticsearch.QueryDslDateDecayFunction.MultiValueMode? = nil, additional: [String: Elastic.Elasticsearch.QueryDslDateDecayFunction.Additional] = [:]) {
            self.multiValueMode = multiValueMode
            self.additional = additional
        }
    }
}

extension Elastic.Elasticsearch.QueryDslDateDecayFunction.MultiValueMode {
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

extension Elastic.Elasticsearch.QueryDslDateDecayFunction {
    public enum MultiValueMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case max
        case avg
        case sum
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslDateDecayFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Additional: Hashable, Sendable, JSON.Coded {
        public var decay: Double?
        public var offset: Elastic.Elasticsearch.Duration?
        public var scale: Elastic.Elasticsearch.Duration?
        public var origin: String?

        public init(decay: Double? = nil, offset: Elastic.Elasticsearch.Duration? = nil, scale: Elastic.Elasticsearch.Duration? = nil, origin: String? = nil) {
            self.decay = decay
            self.offset = offset
            self.scale = scale
            self.origin = origin
        }
    }
}
