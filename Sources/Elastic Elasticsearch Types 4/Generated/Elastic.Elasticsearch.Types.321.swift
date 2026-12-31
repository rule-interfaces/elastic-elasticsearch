public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceChatCompletionMessage: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var refusal: String?
        public var role: String?
        public var reasoning: String?
        public var toolCalls: [Elastic.Elasticsearch.InferenceChatCompletionToolCall]?
        public var reasoningDetails: [Elastic.Elasticsearch.InferenceReasoningDetail]?

        public init(
            content: String? = nil,
            refusal: String? = nil,
            role: String? = nil,
            reasoning: String? = nil,
            toolCalls: [Elastic.Elasticsearch.InferenceChatCompletionToolCall]? = nil,
            reasoningDetails: [Elastic.Elasticsearch.InferenceReasoningDetail]? = nil
        ) {
            self.content = content
            self.refusal = refusal
            self.role = role
            self.reasoning = reasoning
            self.toolCalls = toolCalls
            self.reasoningDetails = reasoningDetails
        }
    }
}
