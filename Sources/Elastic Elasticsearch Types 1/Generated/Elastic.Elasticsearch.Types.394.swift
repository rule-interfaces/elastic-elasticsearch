public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceEndpointMetadataTemplatesCapability: Hashable, Sendable, JSON.Coded {
        public let policy: Elastic.Elasticsearch.InferenceEndpointMetadataTemplatesCapability.Policy

        public init() {
            self.policy = .required
        }

        private init(policy: Elastic.Elasticsearch.InferenceEndpointMetadataTemplatesCapability.Policy) {
            self.policy = policy
        }
    }
}

extension Elastic.Elasticsearch.InferenceEndpointMetadataTemplatesCapability.Policy {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferenceEndpointMetadataTemplatesCapability {
    public enum Policy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case required
    }
}
