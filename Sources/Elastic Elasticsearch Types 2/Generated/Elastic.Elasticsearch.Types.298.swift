public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesRepositoryLocation: Hashable, Sendable, JSON.Coded {
        public var basePath: String
        public var container: String?
        public var bucket: String?

        public init(basePath: String, container: String? = nil, bucket: String? = nil) {
            self.basePath = basePath
            self.container = container
            self.bucket = bucket
        }
    }
}
