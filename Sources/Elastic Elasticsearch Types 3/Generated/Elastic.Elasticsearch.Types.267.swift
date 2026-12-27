public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslIntervalsFuzzy: Hashable, Sendable, JSON.Coded {
        public var term: String
        public var analyzer: String?
        public var fuzziness: Elastic.Elasticsearch.Fuzziness?
        public var prefixLength: Int64?
        public var transpositions: Bool?
        public var useField: String?

        public init(term: String, analyzer: String? = nil, fuzziness: Elastic.Elasticsearch.Fuzziness? = nil, prefixLength: Int64? = nil, transpositions: Bool? = nil, useField: String? = nil) {
            self.term = term
            self.analyzer = analyzer
            self.fuzziness = fuzziness
            self.prefixLength = prefixLength
            self.transpositions = transpositions
            self.useField = useField
        }
    }
}
