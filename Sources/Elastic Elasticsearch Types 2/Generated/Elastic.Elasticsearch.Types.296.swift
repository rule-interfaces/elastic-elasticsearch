public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlEvaluateDataFrameDataframeEvaluationClass: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var className: String

        public init(value: Double, className: String) {
            self.value = value
            self.className = className
        }
    }
}
