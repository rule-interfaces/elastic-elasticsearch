public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchApplicationEventDataStream: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelocationFailureInfo: Hashable, Sendable, JSON.Coded {
        public var failedAttempts: Int64

        public init(failedAttempts: Int64) {
            self.failedAttempts = failedAttempts
        }
    }
}
