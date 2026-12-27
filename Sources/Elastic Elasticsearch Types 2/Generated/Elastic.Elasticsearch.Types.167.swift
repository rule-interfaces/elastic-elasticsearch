public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlAnomalyExplanation: Hashable, Sendable, JSON.Coded {
        public var anomalyCharacteristicsImpact: Int64?
        public var anomalyLength: Int64?
        public var anomalyType: String?
        public var highVariancePenalty: Bool?
        public var incompleteBucketPenalty: Bool?
        public var lowerConfidenceBound: Double?
        public var multiBucketImpact: Int64?
        public var singleBucketImpact: Int64?
        public var typicalValue: Double?
        public var upperConfidenceBound: Double?

        public init(
            anomalyCharacteristicsImpact: Int64? = nil,
            anomalyLength: Int64? = nil,
            anomalyType: String? = nil,
            highVariancePenalty: Bool? = nil,
            incompleteBucketPenalty: Bool? = nil,
            lowerConfidenceBound: Double? = nil,
            multiBucketImpact: Int64? = nil,
            singleBucketImpact: Int64? = nil,
            typicalValue: Double? = nil,
            upperConfidenceBound: Double? = nil
        ) {
            self.anomalyCharacteristicsImpact = anomalyCharacteristicsImpact
            self.anomalyLength = anomalyLength
            self.anomalyType = anomalyType
            self.highVariancePenalty = highVariancePenalty
            self.incompleteBucketPenalty = incompleteBucketPenalty
            self.lowerConfidenceBound = lowerConfidenceBound
            self.multiBucketImpact = multiBucketImpact
            self.singleBucketImpact = singleBucketImpact
            self.typicalValue = typicalValue
            self.upperConfidenceBound = upperConfidenceBound
        }
    }
}
