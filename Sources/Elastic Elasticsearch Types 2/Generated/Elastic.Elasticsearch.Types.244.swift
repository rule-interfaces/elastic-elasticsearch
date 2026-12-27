public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenPruningConfig: Hashable, Sendable, JSON.Coded {
        public var tokensFreqRatioThreshold: Int64?
        public var tokensWeightThreshold: Double?
        public var onlyScorePrunedTokens: Bool?

        public init(tokensFreqRatioThreshold: Int64? = nil, tokensWeightThreshold: Double? = nil, onlyScorePrunedTokens: Bool? = nil) {
            self.tokensFreqRatioThreshold = tokensFreqRatioThreshold
            self.tokensWeightThreshold = tokensWeightThreshold
            self.onlyScorePrunedTokens = onlyScorePrunedTokens
        }
    }
}
