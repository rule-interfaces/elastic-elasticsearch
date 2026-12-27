public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermvectorsTerm: Hashable, Sendable, JSON.Coded {
        public var termFreq: Int64
        public var docFreq: Int64?
        public var score: Double?
        public var tokens: [Elastic.Elasticsearch.TermvectorsToken]?
        public var ttf: Int64?

        public init(termFreq: Int64, docFreq: Int64? = nil, score: Double? = nil, tokens: [Elastic.Elasticsearch.TermvectorsToken]? = nil, ttf: Int64? = nil) {
            self.termFreq = termFreq
            self.docFreq = docFreq
            self.score = score
            self.tokens = tokens
            self.ttf = ttf
        }
    }
}
