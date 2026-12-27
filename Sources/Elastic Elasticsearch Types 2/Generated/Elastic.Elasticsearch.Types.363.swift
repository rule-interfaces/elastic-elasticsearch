public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlNlpRobertaTokenizationConfig: Hashable, Sendable, JSON.Coded {
        public var doLowerCase: Bool?
        public var maxSequenceLength: Int64?
        public var span: Int64?
        public var truncate: Elastic.Elasticsearch.MlNlpRobertaTokenizationConfig.Truncate?
        public var withSpecialTokens: Bool?
        public var addPrefixSpace: Bool?

        public init(
            doLowerCase: Bool? = nil,
            maxSequenceLength: Int64? = nil,
            span: Int64? = nil,
            truncate: Elastic.Elasticsearch.MlNlpRobertaTokenizationConfig.Truncate? = nil,
            withSpecialTokens: Bool? = nil,
            addPrefixSpace: Bool? = nil
        ) {
            self.doLowerCase = doLowerCase
            self.maxSequenceLength = maxSequenceLength
            self.span = span
            self.truncate = truncate
            self.withSpecialTokens = withSpecialTokens
            self.addPrefixSpace = addPrefixSpace
        }
    }
}

extension Elastic.Elasticsearch.MlNlpRobertaTokenizationConfig.Truncate {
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

extension Elastic.Elasticsearch.MlNlpRobertaTokenizationConfig {
    public enum Truncate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case first
        case second
        case none
        case other(String)
    }
}
