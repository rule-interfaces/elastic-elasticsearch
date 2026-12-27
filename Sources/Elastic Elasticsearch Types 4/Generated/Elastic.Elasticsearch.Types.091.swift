public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupGetRollupCapsRollupCapabilities: Hashable, Sendable, JSON.Coded {
        public var rollupJobs: [Elastic.Elasticsearch.RollupGetRollupCapsRollupCapabilitySummary]

        public init(rollupJobs: [Elastic.Elasticsearch.RollupGetRollupCapsRollupCapabilitySummary]) {
            self.rollupJobs = rollupJobs
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RollupGetRollupIndexCapsIndexCapabilities: Hashable, Sendable, JSON.Coded {
        public var rollupJobs: [Elastic.Elasticsearch.RollupGetRollupIndexCapsRollupJobSummary]

        public init(rollupJobs: [Elastic.Elasticsearch.RollupGetRollupIndexCapsRollupJobSummary]) {
            self.rollupJobs = rollupJobs
        }
    }
}
