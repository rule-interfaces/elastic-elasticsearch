public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoRemoveClusterServer: Hashable, Sendable, JSON.Coded {
        public var boundAddress: [String]
        public var publishAddress: String

        public init(boundAddress: [String], publishAddress: String) {
            self.boundAddress = boundAddress
            self.publishAddress = publishAddress
        }
    }
}
