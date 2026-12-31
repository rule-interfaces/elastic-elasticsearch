public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlPutTrainedModelFrequencyEncodingPreprocessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var featureName: String
        public var frequencyMap: [String: Double]

        public init(field: String, featureName: String, frequencyMap: [String: Double]) {
            self.field = field
            self.featureName = featureName
            self.frequencyMap = frequencyMap
        }
    }
}
