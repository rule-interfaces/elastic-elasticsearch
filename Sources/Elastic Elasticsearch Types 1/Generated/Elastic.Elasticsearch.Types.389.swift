public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesShardStoresShardStoreNode: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: String]
        public var name: String
        public var roles: [String]
        public var transportAddress: String
        public var ephemeralId: String?
        public var externalId: String?

        public init(attributes: [String: String], name: String, roles: [String], transportAddress: String, ephemeralId: String? = nil, externalId: String? = nil) {
            self.attributes = attributes
            self.name = name
            self.roles = roles
            self.transportAddress = transportAddress
            self.ephemeralId = ephemeralId
            self.externalId = externalId
        }
    }
}
