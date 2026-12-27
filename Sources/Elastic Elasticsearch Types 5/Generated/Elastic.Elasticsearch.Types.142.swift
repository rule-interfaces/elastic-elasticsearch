import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextSimilarityReranker: Hashable, Sendable, JSON.Coded {
        public var retriever: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.RetrieverContainer>
        public var inferenceText: String
        public var field: String
        public var filter: Elastic.Elasticsearch.TextSimilarityReranker.Filter?
        public var minScore: Double?
        @Named("_name")
        public var name: String?
        public var rankWindowSize: Int64?
        public var inferenceId: String?
        public var allowRerankFailures: Bool?
        public var chunkRescorer: Elastic.Elasticsearch.ChunkRescorer?

        public init(
            retriever: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.RetrieverContainer>,
            inferenceText: String,
            field: String,
            filter: Elastic.Elasticsearch.TextSimilarityReranker.Filter? = nil,
            minScore: Double? = nil,
            name: String? = nil,
            rankWindowSize: Int64? = nil,
            inferenceId: String? = nil,
            allowRerankFailures: Bool? = nil,
            chunkRescorer: Elastic.Elasticsearch.ChunkRescorer? = nil
        ) {
            self.retriever = retriever
            self.inferenceText = inferenceText
            self.field = field
            self.filter = filter
            self.minScore = minScore
            self.name = name
            self.rankWindowSize = rankWindowSize
            self.inferenceId = inferenceId
            self.allowRerankFailures = allowRerankFailures
            self.chunkRescorer = chunkRescorer
        }
    }
}

extension Elastic.Elasticsearch.TextSimilarityReranker.Filter {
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

extension Elastic.Elasticsearch.TextSimilarityReranker {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        indirect case list([Elastic.Elasticsearch.QueryDslQueryContainer])
        case other(JSON)
    }
}
