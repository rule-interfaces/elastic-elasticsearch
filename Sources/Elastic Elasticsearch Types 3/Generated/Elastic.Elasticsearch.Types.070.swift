public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceGoogleVertexAITaskSettings: Hashable, Sendable, JSON.Coded {
        public var autoTruncate: Bool?
        public var topN: Int64?
        public var thinkingConfig: Elastic.Elasticsearch.InferenceThinkingConfig?
        public var maxTokens: Int64?

        public init(autoTruncate: Bool? = nil, topN: Int64? = nil, thinkingConfig: Elastic.Elasticsearch.InferenceThinkingConfig? = nil, maxTokens: Int64? = nil) {
            self.autoTruncate = autoTruncate
            self.topN = topN
            self.thinkingConfig = thinkingConfig
            self.maxTokens = maxTokens
        }
    }
}
