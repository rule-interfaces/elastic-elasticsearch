public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDiscoveryNodeCompact: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var ephemeralId: String
        public var id: String
        public var transportAddress: String
        public var attributes: [String: String]

        public init(name: String, ephemeralId: String, id: String, transportAddress: String, attributes: [String: String]) {
            self.name = name
            self.ephemeralId = ephemeralId
            self.id = id
            self.transportAddress = transportAddress
            self.attributes = attributes
        }
    }
}
