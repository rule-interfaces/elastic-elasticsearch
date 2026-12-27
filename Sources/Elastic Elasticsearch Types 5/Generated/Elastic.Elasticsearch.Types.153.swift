public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesUpdateAliasesAddAction: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        public var aliases: Elastic.Elasticsearch.IndicesUpdateAliasesAddAction.Aliases?
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var index: String?
        public var indices: Elastic.Elasticsearch.Indices?
        public var indexRouting: String?
        public var isHidden: Bool?
        public var isWriteIndex: Bool?
        public var routing: String?
        public var searchRouting: String?

        public init(
            alias: String? = nil,
            aliases: Elastic.Elasticsearch.IndicesUpdateAliasesAddAction.Aliases? = nil,
            filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            index: String? = nil,
            indices: Elastic.Elasticsearch.Indices? = nil,
            indexRouting: String? = nil,
            isHidden: Bool? = nil,
            isWriteIndex: Bool? = nil,
            routing: String? = nil,
            searchRouting: String? = nil
        ) {
            self.alias = alias
            self.aliases = aliases
            self.filter = filter
            self.index = index
            self.indices = indices
            self.indexRouting = indexRouting
            self.isHidden = isHidden
            self.isWriteIndex = isWriteIndex
            self.routing = routing
            self.searchRouting = searchRouting
        }
    }
}

extension Elastic.Elasticsearch.IndicesUpdateAliasesAddAction.Aliases {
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

extension Elastic.Elasticsearch.IndicesUpdateAliasesAddAction {
    public enum Aliases: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
