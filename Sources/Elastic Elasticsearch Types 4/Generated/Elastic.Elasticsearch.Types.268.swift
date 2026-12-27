public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsPerRepositoryStats: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var oldestStartTimeMillis: Int64
        public var currentCounts: Elastic.Elasticsearch.ClusterStatsRepositoryStatsCurrentCounts
        public var oldestStartTime: String?

        public init(type: String, oldestStartTimeMillis: Int64, currentCounts: Elastic.Elasticsearch.ClusterStatsRepositoryStatsCurrentCounts, oldestStartTime: String? = nil) {
            self.type = type
            self.oldestStartTimeMillis = oldestStartTimeMillis
            self.currentCounts = currentCounts
            self.oldestStartTime = oldestStartTime
        }
    }
}
