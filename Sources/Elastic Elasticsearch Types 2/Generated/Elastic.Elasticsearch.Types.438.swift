public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotShardsStatsSummaryItem: Hashable, Sendable, JSON.Coded {
        public var fileCount: Int64
        public var sizeInBytes: Int64

        public init(fileCount: Int64, sizeInBytes: Int64) {
            self.fileCount = fileCount
            self.sizeInBytes = sizeInBytes
        }
    }
}
