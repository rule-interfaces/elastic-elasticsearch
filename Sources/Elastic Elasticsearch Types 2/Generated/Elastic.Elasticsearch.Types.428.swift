public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesCgroupMemory: Hashable, Sendable, JSON.Coded {
        public var controlGroup: String?
        public var limitInBytes: String?
        public var usageInBytes: String?

        public init(controlGroup: String? = nil, limitInBytes: String? = nil, usageInBytes: String? = nil) {
            self.controlGroup = controlGroup
            self.limitInBytes = limitInBytes
            self.usageInBytes = usageInBytes
        }
    }
}
