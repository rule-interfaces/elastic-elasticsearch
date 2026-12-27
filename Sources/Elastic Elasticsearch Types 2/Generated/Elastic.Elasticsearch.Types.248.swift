import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchNestedIdentity: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var offset: Int64
        @Named("_nested")
        public var nested: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.SearchNestedIdentity>?

        public init(field: String, offset: Int64, nested: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.SearchNestedIdentity>? = nil) {
            self.field = field
            self.offset = offset
            self.nested = nested
        }
    }
}
