import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslScriptScoreQuery: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var script: Elastic.Elasticsearch.Script
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var minScore: Double?

        public init(
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>,
            script: Elastic.Elasticsearch.Script,
            boost: Double? = nil,
            name: String? = nil,
            minScore: Double? = nil
        ) {
            self.query = query
            self.script = script
            self.boost = boost
            self.name = name
            self.minScore = minScore
        }
    }
}
