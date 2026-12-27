public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceChatCompletionUsage: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var totalTokens: Int64
        public var promptTokensDetails: Elastic.Elasticsearch.InferenceChatCompletionPromptTokensDetails?
        public var completionTokensDetails: Elastic.Elasticsearch.InferenceChatCompletionCompletionTokensDetails?

        public init(
            completionTokens: Int64,
            promptTokens: Int64,
            totalTokens: Int64,
            promptTokensDetails: Elastic.Elasticsearch.InferenceChatCompletionPromptTokensDetails? = nil,
            completionTokensDetails: Elastic.Elasticsearch.InferenceChatCompletionCompletionTokensDetails? = nil
        ) {
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
            self.promptTokensDetails = promptTokensDetails
            self.completionTokensDetails = completionTokensDetails
        }
    }
}
