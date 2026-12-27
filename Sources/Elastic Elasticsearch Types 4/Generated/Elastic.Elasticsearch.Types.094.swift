public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotStatus: Hashable, Sendable, JSON.Coded {
        public var includeGlobalState: Bool
        public var indices: [String: Elastic.Elasticsearch.SnapshotSnapshotIndexStats]
        public var repository: String
        public var shardsStats: Elastic.Elasticsearch.SnapshotShardsStats
        public var snapshot: String
        public var state: String
        public var stats: Elastic.Elasticsearch.SnapshotSnapshotStats
        public var uuid: String

        public init(
            includeGlobalState: Bool,
            indices: [String: Elastic.Elasticsearch.SnapshotSnapshotIndexStats],
            repository: String,
            shardsStats: Elastic.Elasticsearch.SnapshotShardsStats,
            snapshot: String,
            state: String,
            stats: Elastic.Elasticsearch.SnapshotSnapshotStats,
            uuid: String
        ) {
            self.includeGlobalState = includeGlobalState
            self.indices = indices
            self.repository = repository
            self.shardsStats = shardsStats
            self.snapshot = snapshot
            self.state = state
            self.stats = stats
            self.uuid = uuid
        }
    }
}
