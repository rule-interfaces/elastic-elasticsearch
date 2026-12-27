public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceEndpointMetadataCapabilities: Hashable, Sendable, JSON.Coded {
        public var reasoning: Elastic.Elasticsearch.InferenceEndpointMetadataReasoningCapability?
        public var contextWindow: Elastic.Elasticsearch.InferenceEndpointMetadataContextWindow?
        public var templates: Elastic.Elasticsearch.InferenceEndpointMetadataTemplatesCapability?

        public init(
            reasoning: Elastic.Elasticsearch.InferenceEndpointMetadataReasoningCapability? = nil,
            contextWindow: Elastic.Elasticsearch.InferenceEndpointMetadataContextWindow? = nil,
            templates: Elastic.Elasticsearch.InferenceEndpointMetadataTemplatesCapability? = nil
        ) {
            self.reasoning = reasoning
            self.contextWindow = contextWindow
            self.templates = templates
        }
    }
}
