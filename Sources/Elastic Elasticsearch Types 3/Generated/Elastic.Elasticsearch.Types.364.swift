public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSuggestFuzziness: Hashable, Sendable, JSON.Coded {
        public var fuzziness: Elastic.Elasticsearch.Fuzziness?
        public var minLength: Int64?
        public var prefixLength: Int64?
        public var transpositions: Bool?
        public var unicodeAware: Bool?

        public init(fuzziness: Elastic.Elasticsearch.Fuzziness? = nil, minLength: Int64? = nil, prefixLength: Int64? = nil, transpositions: Bool? = nil, unicodeAware: Bool? = nil) {
            self.fuzziness = fuzziness
            self.minLength = minLength
            self.prefixLength = prefixLength
            self.transpositions = transpositions
            self.unicodeAware = unicodeAware
        }
    }
}
