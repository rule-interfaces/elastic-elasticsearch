public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesUpdateAliasesAliasActionSummary: Hashable, Sendable, JSON.Coded {
        public var type: Elastic.Elasticsearch.IndicesUpdateAliasesAliasActionSummary.TypeValue
        public var indices: [String]
        public var aliases: [String]

        public init(type: Elastic.Elasticsearch.IndicesUpdateAliasesAliasActionSummary.TypeValue, indices: [String], aliases: [String]) {
            self.type = type
            self.indices = indices
            self.aliases = aliases
        }
    }
}

extension Elastic.Elasticsearch.IndicesUpdateAliasesAliasActionSummary.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "remove_index": .removeIndex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .removeIndex: "remove_index"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesUpdateAliasesAliasActionSummary {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case removeIndex
        case other(String)
    }
}
