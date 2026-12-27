public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IlmAllocateAction: Hashable, Sendable, JSON.Coded {
        public var numberOfReplicas: Int64?
        public var totalShardsPerNode: Int64?
        public var include: [String: String]?
        public var exclude: [String: String]?
        public var require: [String: String]?

        public init(numberOfReplicas: Int64? = nil, totalShardsPerNode: Int64? = nil, include: [String: String]? = nil, exclude: [String: String]? = nil, require: [String: String]? = nil) {
            self.numberOfReplicas = numberOfReplicas
            self.totalShardsPerNode = totalShardsPerNode
            self.include = include
            self.exclude = exclude
            self.require = require
        }
    }
}
