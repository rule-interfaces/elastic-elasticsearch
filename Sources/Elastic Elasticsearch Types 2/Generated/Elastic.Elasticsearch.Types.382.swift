public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesJvmThreads: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var peakCount: Int64?

        public init(count: Int64? = nil, peakCount: Int64? = nil) {
            self.count = count
            self.peakCount = peakCount
        }
    }
}
