public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlOverallBucket: Hashable, Sendable, JSON.Coded {
        public var bucketSpan: Int64
        public var isInterim: Bool
        public var jobs: [Elastic.Elasticsearch.MlOverallBucketJob]
        public var overallScore: Double
        public var resultType: String
        public var timestamp: Int64
        public var timestampString: Elastic.Elasticsearch.DateTime?

        public init(
            bucketSpan: Int64,
            isInterim: Bool,
            jobs: [Elastic.Elasticsearch.MlOverallBucketJob],
            overallScore: Double,
            resultType: String,
            timestamp: Int64,
            timestampString: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.bucketSpan = bucketSpan
            self.isInterim = isInterim
            self.jobs = jobs
            self.overallScore = overallScore
            self.resultType = resultType
            self.timestamp = timestamp
            self.timestampString = timestampString
        }
    }
}
