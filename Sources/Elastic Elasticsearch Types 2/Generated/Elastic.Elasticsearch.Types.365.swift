public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalysisFeatureProcessorFrequencyEncoding: Hashable, Sendable, JSON.Coded {
        public var featureName: String
        public var field: String
        public var frequencyMap: [String: Double]

        public init(featureName: String, field: String, frequencyMap: [String: Double]) {
            self.featureName = featureName
            self.field = field
            self.frequencyMap = frequencyMap
        }
    }
}
