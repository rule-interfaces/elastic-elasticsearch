public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesSerializedClusterState: Hashable, Sendable, JSON.Coded {
        public var fullStates: Elastic.Elasticsearch.NodesSerializedClusterStateDetail?
        public var diffs: Elastic.Elasticsearch.NodesSerializedClusterStateDetail?

        public init(fullStates: Elastic.Elasticsearch.NodesSerializedClusterStateDetail? = nil, diffs: Elastic.Elasticsearch.NodesSerializedClusterStateDetail? = nil) {
            self.fullStates = fullStates
            self.diffs = diffs
        }
    }
}
