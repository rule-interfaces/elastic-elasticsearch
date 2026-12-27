public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlAnomaly: Hashable, Sendable, JSON.Coded {
        public var bucketSpan: Int64
        public var detectorIndex: Int64
        public var initialRecordScore: Double
        public var isInterim: Bool
        public var jobId: String
        public var probability: Double
        public var recordScore: Double
        public var resultType: String
        public var timestamp: Int64
        public var actual: [Double]?
        public var anomalyScoreExplanation: Elastic.Elasticsearch.MlAnomalyExplanation?
        public var byFieldName: String?
        public var byFieldValue: String?
        public var causes: [Elastic.Elasticsearch.MlAnomalyCause]?
        public var fieldName: String?
        public var function: String?
        public var functionDescription: String?
        public var geoResults: Elastic.Elasticsearch.MlGeoResults?
        public var influencers: [Elastic.Elasticsearch.MlInfluence]?
        public var multiBucketImpact: Double?
        public var overFieldName: String?
        public var overFieldValue: String?
        public var partitionFieldName: String?
        public var partitionFieldValue: String?
        public var typical: [Double]?

        public init(
            bucketSpan: Int64,
            detectorIndex: Int64,
            initialRecordScore: Double,
            isInterim: Bool,
            jobId: String,
            probability: Double,
            recordScore: Double,
            resultType: String,
            timestamp: Int64,
            actual: [Double]? = nil,
            anomalyScoreExplanation: Elastic.Elasticsearch.MlAnomalyExplanation? = nil,
            byFieldName: String? = nil,
            byFieldValue: String? = nil,
            causes: [Elastic.Elasticsearch.MlAnomalyCause]? = nil,
            fieldName: String? = nil,
            function: String? = nil,
            functionDescription: String? = nil,
            geoResults: Elastic.Elasticsearch.MlGeoResults? = nil,
            influencers: [Elastic.Elasticsearch.MlInfluence]? = nil,
            multiBucketImpact: Double? = nil,
            overFieldName: String? = nil,
            overFieldValue: String? = nil,
            partitionFieldName: String? = nil,
            partitionFieldValue: String? = nil,
            typical: [Double]? = nil
        ) {
            self.bucketSpan = bucketSpan
            self.detectorIndex = detectorIndex
            self.initialRecordScore = initialRecordScore
            self.isInterim = isInterim
            self.jobId = jobId
            self.probability = probability
            self.recordScore = recordScore
            self.resultType = resultType
            self.timestamp = timestamp
            self.actual = actual
            self.anomalyScoreExplanation = anomalyScoreExplanation
            self.byFieldName = byFieldName
            self.byFieldValue = byFieldValue
            self.causes = causes
            self.fieldName = fieldName
            self.function = function
            self.functionDescription = functionDescription
            self.geoResults = geoResults
            self.influencers = influencers
            self.multiBucketImpact = multiBucketImpact
            self.overFieldName = overFieldName
            self.overFieldValue = overFieldValue
            self.partitionFieldName = partitionFieldName
            self.partitionFieldValue = partitionFieldValue
            self.typical = typical
        }
    }
}
