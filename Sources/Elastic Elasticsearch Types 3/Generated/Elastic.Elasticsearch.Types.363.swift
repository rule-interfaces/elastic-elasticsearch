public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageMlInferenceDeployments: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var inferenceCounts: Elastic.Elasticsearch.MlJobStatistics
        public var modelSizesBytes: Elastic.Elasticsearch.MlJobStatistics
        public var timeMs: Elastic.Elasticsearch.XpackUsageMlInferenceDeploymentsTimeMs

        public init(
            count: Int64,
            inferenceCounts: Elastic.Elasticsearch.MlJobStatistics,
            modelSizesBytes: Elastic.Elasticsearch.MlJobStatistics,
            timeMs: Elastic.Elasticsearch.XpackUsageMlInferenceDeploymentsTimeMs
        ) {
            self.count = count
            self.inferenceCounts = inferenceCounts
            self.modelSizesBytes = modelSizesBytes
            self.timeMs = timeMs
        }
    }
}
