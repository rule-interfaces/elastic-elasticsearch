public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsMultipleSynonymGraphFilter: Hashable, Sendable, JSON.Coded {
        public var analyzerCount: Int64?
        public var indexCount: Int64?

        public init(analyzerCount: Int64? = nil, indexCount: Int64? = nil) {
            self.analyzerCount = analyzerCount
            self.indexCount = indexCount
        }
    }
}
