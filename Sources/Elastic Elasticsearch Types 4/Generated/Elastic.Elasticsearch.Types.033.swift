public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesAnalyzeAnalyzeDetail: Hashable, Sendable, JSON.Coded {
        public var customAnalyzer: Bool
        public var analyzer: Elastic.Elasticsearch.IndicesAnalyzeAnalyzerDetail?
        public var charfilters: [Elastic.Elasticsearch.IndicesAnalyzeCharFilterDetail]?
        public var tokenfilters: [Elastic.Elasticsearch.IndicesAnalyzeTokenDetail]?
        public var tokenizer: Elastic.Elasticsearch.IndicesAnalyzeTokenDetail?

        public init(
            customAnalyzer: Bool,
            analyzer: Elastic.Elasticsearch.IndicesAnalyzeAnalyzerDetail? = nil,
            charfilters: [Elastic.Elasticsearch.IndicesAnalyzeCharFilterDetail]? = nil,
            tokenfilters: [Elastic.Elasticsearch.IndicesAnalyzeTokenDetail]? = nil,
            tokenizer: Elastic.Elasticsearch.IndicesAnalyzeTokenDetail? = nil
        ) {
            self.customAnalyzer = customAnalyzer
            self.analyzer = analyzer
            self.charfilters = charfilters
            self.tokenfilters = tokenfilters
            self.tokenizer = tokenizer
        }
    }
}
