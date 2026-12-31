public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingTextIndexPrefixes: Hashable, Sendable, JSON.Coded {
        public var maxChars: Int64?
        public var minChars: Int64?

        public init(maxChars: Int64? = nil, minChars: Int64? = nil) {
            self.maxChars = maxChars
            self.minChars = minChars
        }
    }
}
