import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RRFRetriever: Hashable, Sendable, JSON.Coded {
        public var retrievers: [Elastic.Elasticsearch.RRFRetrieverEntry]
        public var filter: Elastic.Elasticsearch.RRFRetriever.Filter?
        public var minScore: Double?
        @Named("_name")
        public var name: String?
        public var rankConstant: Int64?
        public var rankWindowSize: Int64?
        public var query: String?
        public var fields: [String]?

        public init(
            retrievers: [Elastic.Elasticsearch.RRFRetrieverEntry],
            filter: Elastic.Elasticsearch.RRFRetriever.Filter? = nil,
            minScore: Double? = nil,
            name: String? = nil,
            rankConstant: Int64? = nil,
            rankWindowSize: Int64? = nil,
            query: String? = nil,
            fields: [String]? = nil
        ) {
            self.retrievers = retrievers
            self.filter = filter
            self.minScore = minScore
            self.name = name
            self.rankConstant = rankConstant
            self.rankWindowSize = rankWindowSize
            self.query = query
            self.fields = fields
        }
    }
}

extension Elastic.Elasticsearch.RRFRetriever.Filter {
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

extension Elastic.Elasticsearch.RRFRetriever {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        indirect case list([Elastic.Elasticsearch.QueryDslQueryContainer])
        case other(JSON)
    }
}
