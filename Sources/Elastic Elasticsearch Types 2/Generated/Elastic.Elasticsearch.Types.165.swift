public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDiscoveryNodeContent: Hashable, Sendable, JSON.Coded {
        public var ephemeralId: String
        public var transportAddress: String
        public var externalId: String
        public var attributes: [String: String]
        public var roles: [String]
        public var version: String
        public var minIndexVersion: Int64
        public var maxIndexVersion: Int64
        public var name: String?

        public init(
            ephemeralId: String,
            transportAddress: String,
            externalId: String,
            attributes: [String: String],
            roles: [String],
            version: String,
            minIndexVersion: Int64,
            maxIndexVersion: Int64,
            name: String? = nil
        ) {
            self.ephemeralId = ephemeralId
            self.transportAddress = transportAddress
            self.externalId = externalId
            self.attributes = attributes
            self.roles = roles
            self.version = version
            self.minIndexVersion = minIndexVersion
            self.maxIndexVersion = maxIndexVersion
            self.name = name
        }
    }
}
