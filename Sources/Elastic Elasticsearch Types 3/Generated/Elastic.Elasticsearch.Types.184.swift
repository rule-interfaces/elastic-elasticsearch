public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesAnalyzeAnalyzerDetail: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var tokens: [Elastic.Elasticsearch.IndicesAnalyzeExplainAnalyzeToken]

        public init(name: String, tokens: [Elastic.Elasticsearch.IndicesAnalyzeExplainAnalyzeToken]) {
            self.name = name
            self.tokens = tokens
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesAnalyzeTokenDetail: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var tokens: [Elastic.Elasticsearch.IndicesAnalyzeExplainAnalyzeToken]

        public init(name: String, tokens: [Elastic.Elasticsearch.IndicesAnalyzeExplainAnalyzeToken]) {
            self.name = name
            self.tokens = tokens
        }
    }
}
