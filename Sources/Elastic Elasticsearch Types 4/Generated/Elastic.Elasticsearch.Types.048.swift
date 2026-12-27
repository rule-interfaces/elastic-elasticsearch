public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: Elastic.Elasticsearch.InferenceMessageContent?
        public var toolCallId: String?
        public var toolCalls: [Elastic.Elasticsearch.InferenceToolCall]?
        public var reasoning: String?
        public var reasoningDetails: [Elastic.Elasticsearch.InferenceReasoningDetail]?

        public init(
            role: String,
            content: Elastic.Elasticsearch.InferenceMessageContent? = nil,
            toolCallId: String? = nil,
            toolCalls: [Elastic.Elasticsearch.InferenceToolCall]? = nil,
            reasoning: String? = nil,
            reasoningDetails: [Elastic.Elasticsearch.InferenceReasoningDetail]? = nil
        ) {
            self.role = role
            self.content = content
            self.toolCallId = toolCallId
            self.toolCalls = toolCalls
            self.reasoning = reasoning
            self.reasoningDetails = reasoningDetails
        }
    }
}
