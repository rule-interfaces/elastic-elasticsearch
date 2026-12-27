public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoScript: Hashable, Sendable, JSON.Coded {
        public var allowedTypes: String
        public var disableMaxCompilationsRate: String?

        public init(allowedTypes: String, disableMaxCompilationsRate: String? = nil) {
            self.allowedTypes = allowedTypes
            self.disableMaxCompilationsRate = disableMaxCompilationsRate
        }
    }
}
