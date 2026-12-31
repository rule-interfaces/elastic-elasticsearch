public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceChatCompletionCompletionTokensDetails: Hashable, Sendable, JSON.Coded {
        public var reasoningTokens: Int64?

        public init(reasoningTokens: Int64? = nil) {
            self.reasoningTokens = reasoningTokens
        }
    }
}
