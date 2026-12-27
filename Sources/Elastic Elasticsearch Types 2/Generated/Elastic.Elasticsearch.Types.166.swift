public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlOverallBucketJob: Hashable, Sendable, JSON.Coded {
        public var jobId: String
        public var maxAnomalyScore: Double

        public init(jobId: String, maxAnomalyScore: Double) {
            self.jobId = jobId
            self.maxAnomalyScore = maxAnomalyScore
        }
    }
}
