public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageIlm: Hashable, Sendable, JSON.Coded {
        public var policyCount: Int64
        public var policyStats: [Elastic.Elasticsearch.XpackUsageIlmPolicyStatistics]

        public init(policyCount: Int64, policyStats: [Elastic.Elasticsearch.XpackUsageIlmPolicyStatistics]) {
            self.policyCount = policyCount
            self.policyStats = policyStats
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageLogging: Hashable, Sendable, JSON.Coded {
        public var querylog: Elastic.Elasticsearch.XpackUsageQueryLoggingConfig
        public var esql: Elastic.Elasticsearch.XpackUsageEsqlLoggingConfig

        public init(querylog: Elastic.Elasticsearch.XpackUsageQueryLoggingConfig, esql: Elastic.Elasticsearch.XpackUsageEsqlLoggingConfig) {
            self.querylog = querylog
            self.esql = esql
        }
    }
}
