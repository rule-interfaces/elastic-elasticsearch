public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoAction: Hashable, Sendable, JSON.Coded {
        public var destructiveRequiresName: String

        public init(destructiveRequiresName: String) {
            self.destructiveRequiresName = destructiveRequiresName
        }
    }
}
