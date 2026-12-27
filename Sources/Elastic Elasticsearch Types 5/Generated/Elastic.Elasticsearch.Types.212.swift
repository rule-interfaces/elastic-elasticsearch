public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsTestPopulation: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var script: Elastic.Elasticsearch.Script?
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(field: String, script: Elastic.Elasticsearch.Script? = nil, filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.field = field
            self.script = script
            self.filter = filter
        }
    }
}
