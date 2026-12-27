public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesDataStreamOptions: Hashable, Sendable, JSON.Coded {
        public var failureStore: Elastic.Elasticsearch.IndicesDataStreamFailureStore?

        public init(failureStore: Elastic.Elasticsearch.IndicesDataStreamFailureStore? = nil) {
            self.failureStore = failureStore
        }
    }
}
