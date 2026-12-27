public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlBucketInfluencer: Hashable, Sendable, JSON.Coded {
        public var anomalyScore: Double
        public var bucketSpan: Int64
        public var influencerFieldName: String
        public var initialAnomalyScore: Double
        public var isInterim: Bool
        public var jobId: String
        public var probability: Double
        public var rawAnomalyScore: Double
        public var resultType: String
        public var timestamp: Int64
        public var timestampString: Elastic.Elasticsearch.DateTime?

        public init(
            anomalyScore: Double,
            bucketSpan: Int64,
            influencerFieldName: String,
            initialAnomalyScore: Double,
            isInterim: Bool,
            jobId: String,
            probability: Double,
            rawAnomalyScore: Double,
            resultType: String,
            timestamp: Int64,
            timestampString: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.anomalyScore = anomalyScore
            self.bucketSpan = bucketSpan
            self.influencerFieldName = influencerFieldName
            self.initialAnomalyScore = initialAnomalyScore
            self.isInterim = isInterim
            self.jobId = jobId
            self.probability = probability
            self.rawAnomalyScore = rawAnomalyScore
            self.resultType = resultType
            self.timestamp = timestamp
            self.timestampString = timestampString
        }
    }
}
