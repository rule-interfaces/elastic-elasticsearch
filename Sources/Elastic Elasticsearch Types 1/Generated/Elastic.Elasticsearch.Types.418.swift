public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsExtendedTextSimilarityRetrieverUsage: Hashable, Sendable, JSON.Coded {
        public var chunkRescorer: Int64?

        public init(chunkRescorer: Int64? = nil) {
            self.chunkRescorer = chunkRescorer
        }
    }
}
