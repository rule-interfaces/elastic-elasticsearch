public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlBucketSummary: Hashable, Sendable, JSON.Coded {
        public var anomalyScore: Double
        public var bucketInfluencers: [Elastic.Elasticsearch.MlBucketInfluencer]
        public var bucketSpan: Int64
        public var eventCount: Int64
        public var initialAnomalyScore: Double
        public var isInterim: Bool
        public var jobId: String
        public var processingTimeMs: Int64
        public var resultType: String
        public var timestamp: Int64
        public var timestampString: Elastic.Elasticsearch.DateTime?

        public init(
            anomalyScore: Double,
            bucketInfluencers: [Elastic.Elasticsearch.MlBucketInfluencer],
            bucketSpan: Int64,
            eventCount: Int64,
            initialAnomalyScore: Double,
            isInterim: Bool,
            jobId: String,
            processingTimeMs: Int64,
            resultType: String,
            timestamp: Int64,
            timestampString: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.anomalyScore = anomalyScore
            self.bucketInfluencers = bucketInfluencers
            self.bucketSpan = bucketSpan
            self.eventCount = eventCount
            self.initialAnomalyScore = initialAnomalyScore
            self.isInterim = isInterim
            self.jobId = jobId
            self.processingTimeMs = processingTimeMs
            self.resultType = resultType
            self.timestamp = timestamp
            self.timestampString = timestampString
        }
    }
}
