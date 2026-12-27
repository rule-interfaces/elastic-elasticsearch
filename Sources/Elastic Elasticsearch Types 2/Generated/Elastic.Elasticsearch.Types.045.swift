public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlInfluencer: Hashable, Sendable, JSON.Coded {
        public var bucketSpan: Int64
        public var influencerScore: Double
        public var influencerFieldName: String
        public var influencerFieldValue: String
        public var initialInfluencerScore: Double
        public var isInterim: Bool
        public var jobId: String
        public var probability: Double
        public var resultType: String
        public var timestamp: Int64
        public var foo: String?

        public init(
            bucketSpan: Int64,
            influencerScore: Double,
            influencerFieldName: String,
            influencerFieldValue: String,
            initialInfluencerScore: Double,
            isInterim: Bool,
            jobId: String,
            probability: Double,
            resultType: String,
            timestamp: Int64,
            foo: String? = nil
        ) {
            self.bucketSpan = bucketSpan
            self.influencerScore = influencerScore
            self.influencerFieldName = influencerFieldName
            self.influencerFieldValue = influencerFieldValue
            self.initialInfluencerScore = initialInfluencerScore
            self.isInterim = isInterim
            self.jobId = jobId
            self.probability = probability
            self.resultType = resultType
            self.timestamp = timestamp
            self.foo = foo
        }
    }
}
