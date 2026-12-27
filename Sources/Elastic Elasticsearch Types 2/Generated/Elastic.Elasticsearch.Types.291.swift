public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelInferenceClassImportance: Hashable, Sendable, JSON.Coded {
        public var className: String
        public var importance: Double

        public init(className: String, importance: Double) {
            self.className = className
            self.importance = importance
        }
    }
}
