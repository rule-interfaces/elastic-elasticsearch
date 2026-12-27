public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSearchIdle: Hashable, Sendable, JSON.Coded {
        public var after: Elastic.Elasticsearch.Duration?

        public init(after: Elastic.Elasticsearch.Duration? = nil) {
            self.after = after
        }
    }
}
