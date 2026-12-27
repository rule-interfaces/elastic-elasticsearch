public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesRecoveryRecoveryBytes: Hashable, Sendable, JSON.Coded {
        public var percent: Elastic.Elasticsearch.Percentage
        public var recoveredInBytes: Elastic.Elasticsearch.ByteSize
        public var reusedInBytes: Elastic.Elasticsearch.ByteSize
        public var totalInBytes: Elastic.Elasticsearch.ByteSize
        public var recovered: Elastic.Elasticsearch.ByteSize?
        public var recoveredFromSnapshot: Elastic.Elasticsearch.ByteSize?
        public var recoveredFromSnapshotInBytes: Elastic.Elasticsearch.ByteSize?
        public var reused: Elastic.Elasticsearch.ByteSize?
        public var total: Elastic.Elasticsearch.ByteSize?

        public init(
            percent: Elastic.Elasticsearch.Percentage,
            recoveredInBytes: Elastic.Elasticsearch.ByteSize,
            reusedInBytes: Elastic.Elasticsearch.ByteSize,
            totalInBytes: Elastic.Elasticsearch.ByteSize,
            recovered: Elastic.Elasticsearch.ByteSize? = nil,
            recoveredFromSnapshot: Elastic.Elasticsearch.ByteSize? = nil,
            recoveredFromSnapshotInBytes: Elastic.Elasticsearch.ByteSize? = nil,
            reused: Elastic.Elasticsearch.ByteSize? = nil,
            total: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.percent = percent
            self.recoveredInBytes = recoveredInBytes
            self.reusedInBytes = reusedInBytes
            self.totalInBytes = totalInBytes
            self.recovered = recovered
            self.recoveredFromSnapshot = recoveredFromSnapshot
            self.recoveredFromSnapshotInBytes = recoveredFromSnapshotInBytes
            self.reused = reused
            self.total = total
        }
    }
}
