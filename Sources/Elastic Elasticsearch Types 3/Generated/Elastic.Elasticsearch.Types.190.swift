public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesTranslogRetention: Hashable, Sendable, JSON.Coded {
        public var size: Elastic.Elasticsearch.ByteSize?
        public var age: Elastic.Elasticsearch.Duration?

        public init(size: Elastic.Elasticsearch.ByteSize? = nil, age: Elastic.Elasticsearch.Duration? = nil) {
            self.size = size
            self.age = age
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesCacheRequests: Hashable, Sendable, JSON.Coded {
        public var enable: Elastic.Elasticsearch.Stringifiedboolean?

        public init(enable: Elastic.Elasticsearch.Stringifiedboolean? = nil) {
            self.enable = enable
        }
    }
}
