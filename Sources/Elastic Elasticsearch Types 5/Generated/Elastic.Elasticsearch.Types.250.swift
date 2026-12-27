public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsCustomCategorizeTextAnalyzer: Hashable, Sendable, JSON.Coded {
        public var charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]?
        public var tokenizer: Elastic.Elasticsearch.AnalysisTokenizer?
        public var filter: [Elastic.Elasticsearch.AnalysisTokenFilter]?

        public init(
            charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]? = nil,
            tokenizer: Elastic.Elasticsearch.AnalysisTokenizer? = nil,
            filter: [Elastic.Elasticsearch.AnalysisTokenFilter]? = nil
        ) {
            self.charFilter = charFilter
            self.tokenizer = tokenizer
            self.filter = filter
        }
    }
}
