public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoTransport: Hashable, Sendable, JSON.Coded {
        public var boundAddress: [String]
        public var publishAddress: String
        public var profiles: [String: String]

        public init(boundAddress: [String], publishAddress: String, profiles: [String: String]) {
            self.boundAddress = boundAddress
            self.publishAddress = publishAddress
            self.profiles = profiles
        }
    }
}
