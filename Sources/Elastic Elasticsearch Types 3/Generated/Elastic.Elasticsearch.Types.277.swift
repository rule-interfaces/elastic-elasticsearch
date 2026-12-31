public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsIndicesVersions: Hashable, Sendable, JSON.Coded {
        public var indexCount: Int64
        public var primaryShardCount: Int64
        public var totalPrimaryBytes: Int64
        public var version: String
        public var totalPrimarySize: Elastic.Elasticsearch.ByteSize?

        public init(indexCount: Int64, primaryShardCount: Int64, totalPrimaryBytes: Int64, version: String, totalPrimarySize: Elastic.Elasticsearch.ByteSize? = nil) {
            self.indexCount = indexCount
            self.primaryShardCount = primaryShardCount
            self.totalPrimaryBytes = totalPrimaryBytes
            self.version = version
            self.totalPrimarySize = totalPrimarySize
        }
    }
}
