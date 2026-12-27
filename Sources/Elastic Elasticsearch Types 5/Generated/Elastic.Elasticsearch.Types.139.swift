import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardRetriever: Hashable, Sendable, JSON.Coded {
        public var filter: Elastic.Elasticsearch.StandardRetriever.Filter?
        public var minScore: Double?
        @Named("_name")
        public var name: String?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var searchAfter: [Elastic.Elasticsearch.FieldValue]?
        public var terminateAfter: Int64?
        public var sort: Elastic.Elasticsearch.Sort?
        public var collapse: Elastic.Elasticsearch.SearchFieldCollapse?

        public init(
            filter: Elastic.Elasticsearch.StandardRetriever.Filter? = nil,
            minScore: Double? = nil,
            name: String? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            searchAfter: [Elastic.Elasticsearch.FieldValue]? = nil,
            terminateAfter: Int64? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            collapse: Elastic.Elasticsearch.SearchFieldCollapse? = nil
        ) {
            self.filter = filter
            self.minScore = minScore
            self.name = name
            self.query = query
            self.searchAfter = searchAfter
            self.terminateAfter = terminateAfter
            self.sort = sort
            self.collapse = collapse
        }
    }
}

extension Elastic.Elasticsearch.StandardRetriever.Filter {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .queryDslQueryContainer(try Elastic.Elasticsearch.QueryDslQueryContainer.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.QueryDslQueryContainer.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queryDslQueryContainer(let value): try Elastic.Elasticsearch.QueryDslQueryContainer.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.QueryDslQueryContainer.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.StandardRetriever {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        indirect case list([Elastic.Elasticsearch.QueryDslQueryContainer])
        case other(JSON)
    }
}
