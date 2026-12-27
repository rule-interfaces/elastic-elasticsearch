public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupGetJobsRollupJobConfiguration: Hashable, Sendable, JSON.Coded {
        public var cron: String
        public var groups: Elastic.Elasticsearch.RollupGroupings
        public var id: String
        public var indexPattern: String
        public var metrics: [Elastic.Elasticsearch.RollupFieldMetric]
        public var pageSize: Int64
        public var rollupIndex: String
        public var timeout: Elastic.Elasticsearch.Duration

        public init(
            cron: String,
            groups: Elastic.Elasticsearch.RollupGroupings,
            id: String,
            indexPattern: String,
            metrics: [Elastic.Elasticsearch.RollupFieldMetric],
            pageSize: Int64,
            rollupIndex: String,
            timeout: Elastic.Elasticsearch.Duration
        ) {
            self.cron = cron
            self.groups = groups
            self.id = id
            self.indexPattern = indexPattern
            self.metrics = metrics
            self.pageSize = pageSize
            self.rollupIndex = rollupIndex
            self.timeout = timeout
        }
    }
}
