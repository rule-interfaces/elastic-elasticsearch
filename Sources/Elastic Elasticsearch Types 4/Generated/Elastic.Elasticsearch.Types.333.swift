public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesDiscovery: Hashable, Sendable, JSON.Coded {
        public var clusterStateQueue: Elastic.Elasticsearch.NodesClusterStateQueue?
        public var publishedClusterStates: Elastic.Elasticsearch.NodesPublishedClusterStates?
        public var clusterStateUpdate: [String: Elastic.Elasticsearch.NodesClusterStateUpdate]?
        public var serializedClusterStates: Elastic.Elasticsearch.NodesSerializedClusterState?
        public var clusterApplierStats: Elastic.Elasticsearch.NodesClusterAppliedStats?

        public init(
            clusterStateQueue: Elastic.Elasticsearch.NodesClusterStateQueue? = nil,
            publishedClusterStates: Elastic.Elasticsearch.NodesPublishedClusterStates? = nil,
            clusterStateUpdate: [String: Elastic.Elasticsearch.NodesClusterStateUpdate]? = nil,
            serializedClusterStates: Elastic.Elasticsearch.NodesSerializedClusterState? = nil,
            clusterApplierStats: Elastic.Elasticsearch.NodesClusterAppliedStats? = nil
        ) {
            self.clusterStateQueue = clusterStateQueue
            self.publishedClusterStates = publishedClusterStates
            self.clusterStateUpdate = clusterStateUpdate
            self.serializedClusterStates = serializedClusterStates
            self.clusterApplierStats = clusterApplierStats
        }
    }
}
