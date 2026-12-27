public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotCleanupRepositoryCleanupRepositoryResults: Hashable, Sendable, JSON.Coded {
        public var deletedBlobs: Int64
        public var deletedBytes: Int64

        public init(deletedBlobs: Int64, deletedBytes: Int64) {
            self.deletedBlobs = deletedBlobs
            self.deletedBytes = deletedBytes
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotRepositoryAnalyzeSnapshotNodeInfo: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}
