public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesCpuAcct: Hashable, Sendable, JSON.Coded {
        public var controlGroup: String?
        public var usageNanos: Int64?

        public init(controlGroup: String? = nil, usageNanos: Int64? = nil) {
            self.controlGroup = controlGroup
            self.usageNanos = usageNanos
        }
    }
}
