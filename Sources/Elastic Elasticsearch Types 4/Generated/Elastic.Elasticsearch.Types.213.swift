public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlGetMemoryStatsMemStats: Hashable, Sendable, JSON.Coded {
        public var adjustedTotalInBytes: Int64
        public var totalInBytes: Int64
        public var ml: Elastic.Elasticsearch.MlGetMemoryStatsMemMlStats
        public var adjustedTotal: Elastic.Elasticsearch.ByteSize?
        public var total: Elastic.Elasticsearch.ByteSize?

        public init(
            adjustedTotalInBytes: Int64,
            totalInBytes: Int64,
            ml: Elastic.Elasticsearch.MlGetMemoryStatsMemMlStats,
            adjustedTotal: Elastic.Elasticsearch.ByteSize? = nil,
            total: Elastic.Elasticsearch.ByteSize? = nil
        ) {
            self.adjustedTotalInBytes = adjustedTotalInBytes
            self.totalInBytes = totalInBytes
            self.ml = ml
            self.adjustedTotal = adjustedTotal
            self.total = total
        }
    }
}
