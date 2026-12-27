public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesUpdateAliasesRemoveAction: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        public var aliases: Elastic.Elasticsearch.IndicesUpdateAliasesRemoveAction.Aliases?
        public var index: String?
        public var indices: Elastic.Elasticsearch.Indices?
        public var mustExist: Bool?

        public init(
            alias: String? = nil,
            aliases: Elastic.Elasticsearch.IndicesUpdateAliasesRemoveAction.Aliases? = nil,
            index: String? = nil,
            indices: Elastic.Elasticsearch.Indices? = nil,
            mustExist: Bool? = nil
        ) {
            self.alias = alias
            self.aliases = aliases
            self.index = index
            self.indices = indices
            self.mustExist = mustExist
        }
    }
}

extension Elastic.Elasticsearch.IndicesUpdateAliasesRemoveAction.Aliases {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesUpdateAliasesRemoveAction {
    public enum Aliases: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
