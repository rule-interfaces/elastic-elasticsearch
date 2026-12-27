public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformGetNodeStatsTransformSchedulerStats: Hashable, Sendable, JSON.Coded {
        public var registeredTransformCount: Int64
        public var peekTransform: String?

        public init(registeredTransformCount: Int64, peekTransform: String? = nil) {
            self.registeredTransformCount = registeredTransformCount
            self.peekTransform = peekTransform
        }
    }
}
