public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexSettingsAnalysis: Hashable, Sendable, JSON.Coded {
        public var analyzer: [String: Elastic.Elasticsearch.AnalysisAnalyzer]?
        public var charFilter: [String: Elastic.Elasticsearch.AnalysisCharFilterDefinition]?
        public var filter: [String: Elastic.Elasticsearch.AnalysisTokenFilterDefinition]?
        public var normalizer: [String: Elastic.Elasticsearch.AnalysisNormalizer]?
        public var tokenizer: [String: Elastic.Elasticsearch.AnalysisTokenizerDefinition]?

        public init(
            analyzer: [String: Elastic.Elasticsearch.AnalysisAnalyzer]? = nil,
            charFilter: [String: Elastic.Elasticsearch.AnalysisCharFilterDefinition]? = nil,
            filter: [String: Elastic.Elasticsearch.AnalysisTokenFilterDefinition]? = nil,
            normalizer: [String: Elastic.Elasticsearch.AnalysisNormalizer]? = nil,
            tokenizer: [String: Elastic.Elasticsearch.AnalysisTokenizerDefinition]? = nil
        ) {
            self.analyzer = analyzer
            self.charFilter = charFilter
            self.filter = filter
            self.normalizer = normalizer
            self.tokenizer = tokenizer
        }
    }
}
