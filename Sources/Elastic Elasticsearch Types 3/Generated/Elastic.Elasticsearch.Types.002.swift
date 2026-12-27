public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchPointInTimeReference: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var keepAlive: Elastic.Elasticsearch.Duration?

        public init(id: String, keepAlive: Elastic.Elasticsearch.Duration? = nil) {
            self.id = id
            self.keepAlive = keepAlive
        }
    }
}
