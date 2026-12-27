public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeEvaluationClassificationMetrics: Hashable, Sendable, JSON.Coded {
        public var aucRoc: Elastic.Elasticsearch.MlDataframeEvaluationClassificationMetricsAucRoc?
        public var precision: [String: JSON]?
        public var recall: [String: JSON]?
        public var accuracy: [String: JSON]?
        public var multiclassConfusionMatrix: [String: JSON]?

        public init(
            aucRoc: Elastic.Elasticsearch.MlDataframeEvaluationClassificationMetricsAucRoc? = nil,
            precision: [String: JSON]? = nil,
            recall: [String: JSON]? = nil,
            accuracy: [String: JSON]? = nil,
            multiclassConfusionMatrix: [String: JSON]? = nil
        ) {
            self.aucRoc = aucRoc
            self.precision = precision
            self.recall = recall
            self.accuracy = accuracy
            self.multiclassConfusionMatrix = multiclassConfusionMatrix
        }
    }
}
