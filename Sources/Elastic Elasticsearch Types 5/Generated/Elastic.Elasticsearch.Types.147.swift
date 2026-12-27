import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiversifyRetriever: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.DiversifyRetriever.TypeValue
        public var field: String
        public var retriever: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.RetrieverContainer>
        public var filter: Elastic.Elasticsearch.DiversifyRetriever.Filter?
        public var minScore: Double?
        @Named("_name")
        public var name: String?
        public var size: Int64?
        public var rankWindowSize: Int64?
        public var queryVector: Elastic.Elasticsearch.QueryVector?
        public var queryVectorBuilder: Elastic.Elasticsearch.QueryVectorBuilder?
        public var lambda: Double?

        public init(
            field: String,
            retriever: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.RetrieverContainer>,
            filter: Elastic.Elasticsearch.DiversifyRetriever.Filter? = nil,
            minScore: Double? = nil,
            name: String? = nil,
            size: Int64? = nil,
            rankWindowSize: Int64? = nil,
            queryVector: Elastic.Elasticsearch.QueryVector? = nil,
            queryVectorBuilder: Elastic.Elasticsearch.QueryVectorBuilder? = nil,
            lambda: Double? = nil
        ) {
            self.field = field
            self.retriever = retriever
            self.filter = filter
            self.minScore = minScore
            self.name = name
            self.size = size
            self.rankWindowSize = rankWindowSize
            self.queryVector = queryVector
            self.queryVectorBuilder = queryVectorBuilder
            self.lambda = lambda
            self.type = .mmr
        }

        private init(
            type: Elastic.Elasticsearch.DiversifyRetriever.TypeValue,
            field: String,
            retriever: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.RetrieverContainer>,
            filter: Elastic.Elasticsearch.DiversifyRetriever.Filter?,
            minScore: Double?,
            name: String?,
            size: Int64?,
            rankWindowSize: Int64?,
            queryVector: Elastic.Elasticsearch.QueryVector?,
            queryVectorBuilder: Elastic.Elasticsearch.QueryVectorBuilder?,
            lambda: Double?
        ) {
            self.type = type
            self.field = field
            self.retriever = retriever
            self.filter = filter
            self.minScore = minScore
            self.name = name
            self.size = size
            self.rankWindowSize = rankWindowSize
            self.queryVector = queryVector
            self.queryVectorBuilder = queryVectorBuilder
            self.lambda = lambda
        }
    }
}

extension Elastic.Elasticsearch.DiversifyRetriever.Filter {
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

extension Elastic.Elasticsearch.DiversifyRetriever.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.DiversifyRetriever {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        indirect case list([Elastic.Elasticsearch.QueryDslQueryContainer])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.DiversifyRetriever {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mmr
    }
}
