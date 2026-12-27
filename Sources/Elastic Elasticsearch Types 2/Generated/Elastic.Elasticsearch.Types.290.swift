public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlNlpTokenizationUpdateOptions: Hashable, Sendable, JSON.Coded {
        public var truncate: Elastic.Elasticsearch.MlNlpTokenizationUpdateOptions.Truncate?
        public var span: Int64?

        public init(truncate: Elastic.Elasticsearch.MlNlpTokenizationUpdateOptions.Truncate? = nil, span: Int64? = nil) {
            self.truncate = truncate
            self.span = span
        }
    }
}

extension Elastic.Elasticsearch.MlNlpTokenizationUpdateOptions.Truncate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first": .first
            case "second": .second
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .first: "first"
        case .second: "second"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlNlpTokenizationUpdateOptions {
    public enum Truncate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case first
        case second
        case none
        case other(String)
    }
}
