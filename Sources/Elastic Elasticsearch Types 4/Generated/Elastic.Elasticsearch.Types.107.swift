public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TermvectorsTermVector: Hashable, Sendable, JSON.Coded {
        public var terms: [String: Elastic.Elasticsearch.TermvectorsTerm]
        public var fieldStatistics: Elastic.Elasticsearch.TermvectorsFieldStatistics?

        public init(terms: [String: Elastic.Elasticsearch.TermvectorsTerm], fieldStatistics: Elastic.Elasticsearch.TermvectorsFieldStatistics? = nil) {
            self.terms = terms
            self.fieldStatistics = fieldStatistics
        }
    }
}
