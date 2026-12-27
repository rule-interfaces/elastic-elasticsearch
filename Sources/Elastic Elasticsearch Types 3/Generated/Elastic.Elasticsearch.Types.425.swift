public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesRecording: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var cumulativeExecutionCount: Int64?
        public var cumulativeExecutionTime: Elastic.Elasticsearch.Duration?
        public var cumulativeExecutionTimeMillis: Int64?

        public init(name: String? = nil, cumulativeExecutionCount: Int64? = nil, cumulativeExecutionTime: Elastic.Elasticsearch.Duration? = nil, cumulativeExecutionTimeMillis: Int64? = nil) {
            self.name = name
            self.cumulativeExecutionCount = cumulativeExecutionCount
            self.cumulativeExecutionTime = cumulativeExecutionTime
            self.cumulativeExecutionTimeMillis = cumulativeExecutionTimeMillis
        }
    }
}
