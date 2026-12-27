public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalysisOutlierDetection: Hashable, Sendable, JSON.Coded {
        public var computeFeatureInfluence: Bool?
        public var featureInfluenceThreshold: Double?
        public var method: String?
        public var nNeighbors: Int64?
        public var outlierFraction: Double?
        public var standardizationEnabled: Bool?

        public init(
            computeFeatureInfluence: Bool? = nil,
            featureInfluenceThreshold: Double? = nil,
            method: String? = nil,
            nNeighbors: Int64? = nil,
            outlierFraction: Double? = nil,
            standardizationEnabled: Bool? = nil
        ) {
            self.computeFeatureInfluence = computeFeatureInfluence
            self.featureInfluenceThreshold = featureInfluenceThreshold
            self.method = method
            self.nNeighbors = nNeighbors
            self.outlierFraction = outlierFraction
            self.standardizationEnabled = standardizationEnabled
        }
    }
}
