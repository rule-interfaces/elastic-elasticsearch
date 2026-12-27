public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageMachineLearning: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var datafeeds: [String: Elastic.Elasticsearch.XpackUsageDatafeed]
        public var jobs: [String: Elastic.Elasticsearch.XpackUsageJobUsage]
        public var nodeCount: Int64
        public var dataFrameAnalyticsJobs: Elastic.Elasticsearch.XpackUsageMlDataFrameAnalyticsJobs
        public var inference: Elastic.Elasticsearch.XpackUsageMlInference

        public init(
            available: Bool,
            enabled: Bool,
            datafeeds: [String: Elastic.Elasticsearch.XpackUsageDatafeed],
            jobs: [String: Elastic.Elasticsearch.XpackUsageJobUsage],
            nodeCount: Int64,
            dataFrameAnalyticsJobs: Elastic.Elasticsearch.XpackUsageMlDataFrameAnalyticsJobs,
            inference: Elastic.Elasticsearch.XpackUsageMlInference
        ) {
            self.available = available
            self.enabled = enabled
            self.datafeeds = datafeeds
            self.jobs = jobs
            self.nodeCount = nodeCount
            self.dataFrameAnalyticsJobs = dataFrameAnalyticsJobs
            self.inference = inference
        }
    }
}
