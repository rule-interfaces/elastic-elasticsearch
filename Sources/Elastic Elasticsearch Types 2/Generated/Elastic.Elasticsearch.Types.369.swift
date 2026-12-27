public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalysisFeatureProcessorTargetMeanEncoding: Hashable, Sendable, JSON.Coded {
        public var defaultValue: Int64
        public var featureName: String
        public var field: String
        public var targetMap: [String: JSON]

        public init(defaultValue: Int64, featureName: String, field: String, targetMap: [String: JSON]) {
            self.defaultValue = defaultValue
            self.featureName = featureName
            self.field = field
            self.targetMap = targetMap
        }
    }
}
