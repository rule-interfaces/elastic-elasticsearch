import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageMlDataFrameAnalyticsJobs: Hashable, Sendable, JSON.Coded {
        @Named("_all")
        public var all: Elastic.Elasticsearch.XpackUsageMlDataFrameAnalyticsJobsCount
        public var memoryUsage: Elastic.Elasticsearch.XpackUsageMlDataFrameAnalyticsJobsMemory?
        public var analysisCounts: Elastic.Elasticsearch.XpackUsageMlDataFrameAnalyticsJobsAnalysis?
        public var stopped: Elastic.Elasticsearch.XpackUsageMlDataFrameAnalyticsJobsCount?

        public init(
            all: Elastic.Elasticsearch.XpackUsageMlDataFrameAnalyticsJobsCount,
            memoryUsage: Elastic.Elasticsearch.XpackUsageMlDataFrameAnalyticsJobsMemory? = nil,
            analysisCounts: Elastic.Elasticsearch.XpackUsageMlDataFrameAnalyticsJobsAnalysis? = nil,
            stopped: Elastic.Elasticsearch.XpackUsageMlDataFrameAnalyticsJobsCount? = nil
        ) {
            self.all = all
            self.memoryUsage = memoryUsage
            self.analysisCounts = analysisCounts
            self.stopped = stopped
        }
    }
}
