public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmSearchableSnapshotAction: Hashable, Sendable, JSON.Coded {
        public var snapshotRepository: String
        public var forceMergeIndex: Bool?
        public var forceMergeOnClone: Bool?
        public var totalShardsPerNode: Int64?
        public var replicateFor: Elastic.Elasticsearch.Duration?

        public init(snapshotRepository: String, forceMergeIndex: Bool? = nil, forceMergeOnClone: Bool? = nil, totalShardsPerNode: Int64? = nil, replicateFor: Elastic.Elasticsearch.Duration? = nil) {
            self.snapshotRepository = snapshotRepository
            self.forceMergeIndex = forceMergeIndex
            self.forceMergeOnClone = forceMergeOnClone
            self.totalShardsPerNode = totalShardsPerNode
            self.replicateFor = replicateFor
        }
    }
}
