import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PinnedRetriever: Hashable, Sendable, JSON.Coded {
        public var retriever: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.RetrieverContainer>
        public var filter: Elastic.Elasticsearch.PinnedRetriever.Filter?
        public var minScore: Double?
        @Named("_name")
        public var name: String?
        public var ids: [String]?
        public var docs: [Elastic.Elasticsearch.SpecifiedDocument]?
        public var rankWindowSize: Int64?

        public init(
            retriever: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.RetrieverContainer>,
            filter: Elastic.Elasticsearch.PinnedRetriever.Filter? = nil,
            minScore: Double? = nil,
            name: String? = nil,
            ids: [String]? = nil,
            docs: [Elastic.Elasticsearch.SpecifiedDocument]? = nil,
            rankWindowSize: Int64? = nil
        ) {
            self.retriever = retriever
            self.filter = filter
            self.minScore = minScore
            self.name = name
            self.ids = ids
            self.docs = docs
            self.rankWindowSize = rankWindowSize
        }
    }
}

extension Elastic.Elasticsearch.PinnedRetriever.Filter {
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

extension Elastic.Elasticsearch.PinnedRetriever {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        indirect case list([Elastic.Elasticsearch.QueryDslQueryContainer])
        case other(JSON)
    }
}
