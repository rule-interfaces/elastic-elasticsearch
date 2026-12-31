public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslFieldValueFactorScoreFunction: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var factor: Double?
        public var missing: Double?
        public var modifier: Elastic.Elasticsearch.QueryDslFieldValueFactorScoreFunction.Modifier?

        public init(field: String, factor: Double? = nil, missing: Double? = nil, modifier: Elastic.Elasticsearch.QueryDslFieldValueFactorScoreFunction.Modifier? = nil) {
            self.field = field
            self.factor = factor
            self.missing = missing
            self.modifier = modifier
        }
    }
}

extension Elastic.Elasticsearch.QueryDslFieldValueFactorScoreFunction.Modifier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "log": .log
            case "log1p": .log1p
            case "log2p": .log2p
            case "ln": .ln
            case "ln1p": .ln1p
            case "ln2p": .ln2p
            case "square": .square
            case "sqrt": .sqrt
            case "reciprocal": .reciprocal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .log: "log"
        case .log1p: "log1p"
        case .log2p: "log2p"
        case .ln: "ln"
        case .ln1p: "ln1p"
        case .ln2p: "ln2p"
        case .square: "square"
        case .sqrt: "sqrt"
        case .reciprocal: "reciprocal"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslFieldValueFactorScoreFunction {
    public enum Modifier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case log
        case log1p
        case log2p
        case ln
        case ln1p
        case ln2p
        case square
        case sqrt
        case reciprocal
        case other(String)
    }
}
