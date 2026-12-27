public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsCategorizeTextAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var maxUniqueTokens: Int64?
        public var maxMatchedTokens: Int64?
        public var similarityThreshold: Int64?
        public var categorizationFilters: [String]?
        public var categorizationAnalyzer: Elastic.Elasticsearch.AggregationsCategorizeTextAnalyzer?
        public var shardSize: Int64?
        public var size: Int64?
        public var minDocCount: Int64?
        public var shardMinDocCount: Int64?

        public init(
            field: String,
            maxUniqueTokens: Int64? = nil,
            maxMatchedTokens: Int64? = nil,
            similarityThreshold: Int64? = nil,
            categorizationFilters: [String]? = nil,
            categorizationAnalyzer: Elastic.Elasticsearch.AggregationsCategorizeTextAnalyzer? = nil,
            shardSize: Int64? = nil,
            size: Int64? = nil,
            minDocCount: Int64? = nil,
            shardMinDocCount: Int64? = nil
        ) {
            self.field = field
            self.maxUniqueTokens = maxUniqueTokens
            self.maxMatchedTokens = maxMatchedTokens
            self.similarityThreshold = similarityThreshold
            self.categorizationFilters = categorizationFilters
            self.categorizationAnalyzer = categorizationAnalyzer
            self.shardSize = shardSize
            self.size = size
            self.minDocCount = minDocCount
            self.shardMinDocCount = shardMinDocCount
        }
    }
}
