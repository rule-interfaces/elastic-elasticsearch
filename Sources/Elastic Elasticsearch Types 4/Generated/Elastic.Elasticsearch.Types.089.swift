public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupGetJobsRollupJob: Hashable, Sendable, JSON.Coded {
        public var config: Elastic.Elasticsearch.RollupGetJobsRollupJobConfiguration
        public var stats: Elastic.Elasticsearch.RollupGetJobsRollupJobStats
        public var status: Elastic.Elasticsearch.RollupGetJobsRollupJobStatus

        public init(
            config: Elastic.Elasticsearch.RollupGetJobsRollupJobConfiguration,
            stats: Elastic.Elasticsearch.RollupGetJobsRollupJobStats,
            status: Elastic.Elasticsearch.RollupGetJobsRollupJobStatus
        ) {
            self.config = config
            self.stats = stats
            self.status = status
        }
    }
}
