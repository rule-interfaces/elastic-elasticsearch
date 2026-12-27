public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchLaplaceSmoothingModel: Hashable, Sendable, JSON.Coded {
        public var alpha: Double

        public init(alpha: Double) {
            self.alpha = alpha
        }
    }
}
