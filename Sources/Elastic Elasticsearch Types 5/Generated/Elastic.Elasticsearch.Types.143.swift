import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleRetriever: Hashable, Sendable, JSON.Coded {
        public var rulesetIds: Elastic.Elasticsearch.RuleRetriever.RulesetIds
        public var matchCriteria: JSON
        public var retriever: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.RetrieverContainer>
        public var filter: Elastic.Elasticsearch.RuleRetriever.Filter?
        public var minScore: Double?
        @Named("_name")
        public var name: String?
        public var rankWindowSize: Int64?

        public init(
            rulesetIds: Elastic.Elasticsearch.RuleRetriever.RulesetIds,
            matchCriteria: JSON,
            retriever: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.RetrieverContainer>,
            filter: Elastic.Elasticsearch.RuleRetriever.Filter? = nil,
            minScore: Double? = nil,
            name: String? = nil,
            rankWindowSize: Int64? = nil
        ) {
            self.rulesetIds = rulesetIds
            self.matchCriteria = matchCriteria
            self.retriever = retriever
            self.filter = filter
            self.minScore = minScore
            self.name = name
            self.rankWindowSize = rankWindowSize
        }
    }
}

extension Elastic.Elasticsearch.RuleRetriever.Filter {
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

extension Elastic.Elasticsearch.RuleRetriever.RulesetIds {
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

extension Elastic.Elasticsearch.RuleRetriever {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        indirect case list([Elastic.Elasticsearch.QueryDslQueryContainer])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.RuleRetriever {
    public enum RulesetIds: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
