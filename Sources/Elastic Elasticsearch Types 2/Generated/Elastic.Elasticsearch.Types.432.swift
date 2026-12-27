public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoRepositoriesUrl: Hashable, Sendable, JSON.Coded {
        public var allowedUrls: String

        public init(allowedUrls: String) {
            self.allowedUrls = allowedUrls
        }
    }
}
