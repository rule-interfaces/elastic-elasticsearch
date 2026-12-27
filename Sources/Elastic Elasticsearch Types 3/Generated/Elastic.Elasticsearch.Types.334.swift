public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesAdaptiveSelection: Hashable, Sendable, JSON.Coded {
        public var avgQueueSize: Int64?
        public var avgResponseTime: Elastic.Elasticsearch.Duration?
        public var avgResponseTimeNs: Int64?
        public var avgServiceTime: Elastic.Elasticsearch.Duration?
        public var avgServiceTimeNs: Int64?
        public var outgoingSearches: Int64?
        public var rank: String?

        public init(
            avgQueueSize: Int64? = nil,
            avgResponseTime: Elastic.Elasticsearch.Duration? = nil,
            avgResponseTimeNs: Int64? = nil,
            avgServiceTime: Elastic.Elasticsearch.Duration? = nil,
            avgServiceTimeNs: Int64? = nil,
            outgoingSearches: Int64? = nil,
            rank: String? = nil
        ) {
            self.avgQueueSize = avgQueueSize
            self.avgResponseTime = avgResponseTime
            self.avgResponseTimeNs = avgResponseTimeNs
            self.avgServiceTime = avgServiceTime
            self.avgServiceTimeNs = avgServiceTimeNs
            self.outgoingSearches = outgoingSearches
            self.rank = rank
        }
    }
}
