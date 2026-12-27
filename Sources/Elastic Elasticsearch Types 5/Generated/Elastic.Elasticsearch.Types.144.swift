import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RescorerRetriever: Hashable, Sendable, JSON.Coded {
        public var retriever: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.RetrieverContainer>
        public var rescore: Elastic.Elasticsearch.RescorerRetriever.Rescore
        public var filter: Elastic.Elasticsearch.RescorerRetriever.Filter?
        public var minScore: Double?
        @Named("_name")
        public var name: String?

        public init(
            retriever: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.RetrieverContainer>,
            rescore: Elastic.Elasticsearch.RescorerRetriever.Rescore,
            filter: Elastic.Elasticsearch.RescorerRetriever.Filter? = nil,
            minScore: Double? = nil,
            name: String? = nil
        ) {
            self.retriever = retriever
            self.rescore = rescore
            self.filter = filter
            self.minScore = minScore
            self.name = name
        }
    }
}

extension Elastic.Elasticsearch.RescorerRetriever.Filter {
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

extension Elastic.Elasticsearch.RescorerRetriever.Rescore {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .searchRescore(try Elastic.Elasticsearch.SearchRescore.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.SearchRescore.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchRescore(let value): try Elastic.Elasticsearch.SearchRescore.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.SearchRescore.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.RescorerRetriever {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        indirect case list([Elastic.Elasticsearch.QueryDslQueryContainer])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.RescorerRetriever {
    public enum Rescore: Hashable, Sendable, JSON.Coded {
        indirect case searchRescore(Elastic.Elasticsearch.SearchRescore)
        indirect case list([Elastic.Elasticsearch.SearchRescore])
        case other(JSON)
    }
}
