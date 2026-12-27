public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceEndpointMetadataModelIdentity: Hashable, Sendable, JSON.Coded {
        public var creator: String?
        public var family: String?
        public var tier: String?
        public var version: String?

        public init(creator: String? = nil, family: String? = nil, tier: String? = nil, version: String? = nil) {
            self.creator = creator
            self.family = family
            self.tier = tier
            self.version = version
        }
    }
}
