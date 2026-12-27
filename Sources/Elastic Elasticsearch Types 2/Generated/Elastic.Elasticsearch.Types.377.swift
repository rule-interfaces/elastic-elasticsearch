public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlEvaluateDataFrameConfusionMatrixPrediction: Hashable, Sendable, JSON.Coded {
        public var predictedClass: String
        public var count: Int64

        public init(predictedClass: String, count: Int64) {
            self.predictedClass = predictedClass
            self.count = count
        }
    }
}
