public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceEndpointMetadataContextWindow: Hashable, Sendable, JSON.Coded {
        public var maxInputTokens: Int64?
        public var maxOutputTokens: Int64?

        public init(maxInputTokens: Int64? = nil, maxOutputTokens: Int64? = nil) {
            self.maxInputTokens = maxInputTokens
            self.maxOutputTokens = maxOutputTokens
        }
    }
}
