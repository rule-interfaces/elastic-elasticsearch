public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotGetSnapshotResponseItem: Hashable, Sendable, JSON.Coded {
        public var repository: String
        public var snapshots: [Elastic.Elasticsearch.SnapshotSnapshotInfo]?
        public var error: Elastic.Elasticsearch.ErrorCause?

        public init(repository: String, snapshots: [Elastic.Elasticsearch.SnapshotSnapshotInfo]? = nil, error: Elastic.Elasticsearch.ErrorCause? = nil) {
            self.repository = repository
            self.snapshots = snapshots
            self.error = error
        }
    }
}
