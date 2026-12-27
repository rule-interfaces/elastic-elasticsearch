public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlPutTrainedModelWeights: Hashable, Sendable, JSON.Coded {
        public var weights: Double

        public init(weights: Double) {
            self.weights = weights
        }
    }
}
