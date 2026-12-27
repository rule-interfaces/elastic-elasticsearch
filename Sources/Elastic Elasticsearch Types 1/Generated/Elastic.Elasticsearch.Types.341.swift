public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceChatCompletionPromptTokensDetails: Hashable, Sendable, JSON.Coded {
        public var cachedTokens: Int64?
        public var cacheWriteTokens: Int64?

        public init(cachedTokens: Int64? = nil, cacheWriteTokens: Int64? = nil) {
            self.cachedTokens = cachedTokens
            self.cacheWriteTokens = cacheWriteTokens
        }
    }
}
