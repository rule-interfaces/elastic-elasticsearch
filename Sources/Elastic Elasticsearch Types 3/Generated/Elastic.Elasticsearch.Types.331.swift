public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlEvaluateDataFrameConfusionMatrixItem: Hashable, Sendable, JSON.Coded {
        public var actualClass: String
        public var actualClassDocCount: Int64
        public var predictedClasses: [Elastic.Elasticsearch.MlEvaluateDataFrameConfusionMatrixPrediction]
        public var otherPredictedClassDocCount: Int64

        public init(actualClass: String, actualClassDocCount: Int64, predictedClasses: [Elastic.Elasticsearch.MlEvaluateDataFrameConfusionMatrixPrediction], otherPredictedClassDocCount: Int64) {
            self.actualClass = actualClass
            self.actualClassDocCount = actualClassDocCount
            self.predictedClasses = predictedClasses
            self.otherPredictedClassDocCount = otherPredictedClassDocCount
        }
    }
}
