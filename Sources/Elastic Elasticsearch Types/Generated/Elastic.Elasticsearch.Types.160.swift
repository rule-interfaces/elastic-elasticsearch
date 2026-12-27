public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlCategorizationAnalyzerDefinition: Hashable, Sendable, JSON.Coded {
        public var charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]?
        public var filter: [Elastic.Elasticsearch.AnalysisTokenFilter]?
        public var tokenizer: Elastic.Elasticsearch.AnalysisTokenizer?

        public init(
            charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]? = nil,
            filter: [Elastic.Elasticsearch.AnalysisTokenFilter]? = nil,
            tokenizer: Elastic.Elasticsearch.AnalysisTokenizer? = nil
        ) {
            self.charFilter = charFilter
            self.filter = filter
            self.tokenizer = tokenizer
        }
    }
}
