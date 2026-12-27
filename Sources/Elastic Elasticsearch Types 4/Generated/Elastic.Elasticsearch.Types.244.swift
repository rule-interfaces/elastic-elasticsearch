public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesCloseCloseShardResult: Hashable, Sendable, JSON.Coded {
        public var failures: [Elastic.Elasticsearch.ShardFailure]

        public init(failures: [Elastic.Elasticsearch.ShardFailure]) {
            self.failures = failures
        }
    }
}
