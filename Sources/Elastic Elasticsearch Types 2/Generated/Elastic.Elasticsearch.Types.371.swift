public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTimingStats: Hashable, Sendable, JSON.Coded {
        public var elapsedTime: Int64
        public var iterationTime: Int64?

        public init(elapsedTime: Int64, iterationTime: Int64? = nil) {
            self.elapsedTime = elapsedTime
            self.iterationTime = iterationTime
        }
    }
}
