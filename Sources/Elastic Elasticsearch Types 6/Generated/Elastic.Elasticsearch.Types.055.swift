public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityGrantApiKeyGrantApiKey: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var expiration: String?
        public var roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]?
        public var metadata: [String: JSON]?

        public init(name: String, expiration: String? = nil, roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]? = nil, metadata: [String: JSON]? = nil) {
            self.name = name
            self.expiration = expiration
            self.roleDescriptors = roleDescriptors
            self.metadata = metadata
        }
    }
}
