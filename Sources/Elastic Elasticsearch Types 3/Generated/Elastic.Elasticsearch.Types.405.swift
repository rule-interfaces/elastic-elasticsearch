public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoSearch: Hashable, Sendable, JSON.Coded {
        public var remote: Elastic.Elasticsearch.NodesInfoNodeInfoSearchRemote

        public init(remote: Elastic.Elasticsearch.NodesInfoNodeInfoSearchRemote) {
            self.remote = remote
        }
    }
}
