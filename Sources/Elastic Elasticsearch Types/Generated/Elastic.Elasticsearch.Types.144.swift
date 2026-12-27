public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    public enum RankEvalRankEvalQuery: Hashable, Sendable, JSON.Coded {
        indirect case full(Elastic.Elasticsearch.RankEvalRankEvalQuery.Full)
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.RankEvalRankEvalQuery {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["query"]) { return .full(try Elastic.Elasticsearch.RankEvalRankEvalQuery.Full.coder.parse(json: json)) }
                if json.isObject { return .queryDslQueryContainer(try Elastic.Elasticsearch.QueryDslQueryContainer.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .full(let value): try Elastic.Elasticsearch.RankEvalRankEvalQuery.Full.coder.json(value)
                case .queryDslQueryContainer(let value): try Elastic.Elasticsearch.QueryDslQueryContainer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.RankEvalRankEvalQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Full: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var size: Int64?

        public init(query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>, size: Int64? = nil) {
            self.query = query
            self.size = size
        }
    }
}
