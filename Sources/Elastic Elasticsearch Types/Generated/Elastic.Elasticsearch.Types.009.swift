public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnrichSummary: Hashable, Sendable, JSON.Coded {
        public var config: [String: Elastic.Elasticsearch.EnrichPolicy]

        public init(config: [String: Elastic.Elasticsearch.EnrichPolicy]) {
            self.config = config
        }
    }
}
