public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoRepositories: Hashable, Sendable, JSON.Coded {
        public var url: Elastic.Elasticsearch.NodesInfoNodeInfoRepositoriesUrl

        public init(url: Elastic.Elasticsearch.NodesInfoNodeInfoRepositoriesUrl) {
            self.url = url
        }
    }
}
