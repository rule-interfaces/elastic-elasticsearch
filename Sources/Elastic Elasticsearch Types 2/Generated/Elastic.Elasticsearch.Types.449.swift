public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoXpackSecurityAuthcRealmsStatus: Hashable, Sendable, JSON.Coded {
        public var order: String
        public var enabled: String?

        public init(order: String, enabled: String? = nil) {
            self.order = order
            self.enabled = enabled
        }
    }
}
