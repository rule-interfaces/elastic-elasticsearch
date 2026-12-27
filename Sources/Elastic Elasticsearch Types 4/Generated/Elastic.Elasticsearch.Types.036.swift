public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesGetDataStreamOptionsDataStreamWithOptions: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var options: Elastic.Elasticsearch.IndicesDataStreamOptions?

        public init(name: String, options: Elastic.Elasticsearch.IndicesDataStreamOptions? = nil) {
            self.name = name
            self.options = options
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSoftDeletes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var retentionLease: Elastic.Elasticsearch.IndicesRetentionLease?

        public init(enabled: Bool? = nil, retentionLease: Elastic.Elasticsearch.IndicesRetentionLease? = nil) {
            self.enabled = enabled
            self.retentionLease = retentionLease
        }
    }
}
