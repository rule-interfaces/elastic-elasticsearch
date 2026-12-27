public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceChatCompletionChoice: Hashable, Sendable, JSON.Coded {
        public var message: Elastic.Elasticsearch.InferenceChatCompletionMessage
        public var index: Int64
        public var finishReason: String?

        public init(message: Elastic.Elasticsearch.InferenceChatCompletionMessage, index: Int64, finishReason: String? = nil) {
            self.message = message
            self.index = index
            self.finishReason = finishReason
        }
    }
}
