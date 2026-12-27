public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformSyncContainer: Hashable, Sendable, JSON.Coded {
        public var time: Elastic.Elasticsearch.TransformTimeSync?

        public init(time: Elastic.Elasticsearch.TransformTimeSync? = nil) {
            self.time = time
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformRetentionPolicyContainer: Hashable, Sendable, JSON.Coded {
        public var time: Elastic.Elasticsearch.TransformRetentionPolicy?

        public init(time: Elastic.Elasticsearch.TransformRetentionPolicy? = nil) {
            self.time = time
        }
    }
}
