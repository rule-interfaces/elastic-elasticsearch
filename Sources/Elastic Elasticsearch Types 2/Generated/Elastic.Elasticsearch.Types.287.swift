public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlPutTrainedModelTargetMeanEncodingPreprocessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var featureName: String
        public var targetMap: [String: Double]
        public var defaultValue: Double

        public init(field: String, featureName: String, targetMap: [String: Double], defaultValue: Double) {
            self.field = field
            self.featureName = featureName
            self.targetMap = targetMap
            self.defaultValue = defaultValue
        }
    }
}
