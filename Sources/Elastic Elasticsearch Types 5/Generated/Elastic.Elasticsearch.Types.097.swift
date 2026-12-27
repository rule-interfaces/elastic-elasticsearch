import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslTermsSetQuery: Hashable, Sendable, JSON.Coded {
        public var terms: [Elastic.Elasticsearch.FieldValue]
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch?
        public var minimumShouldMatchField: String?
        public var minimumShouldMatchScript: Elastic.Elasticsearch.Script?

        public init(
            terms: [Elastic.Elasticsearch.FieldValue],
            boost: Double? = nil,
            name: String? = nil,
            minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch? = nil,
            minimumShouldMatchField: String? = nil,
            minimumShouldMatchScript: Elastic.Elasticsearch.Script? = nil
        ) {
            self.terms = terms
            self.boost = boost
            self.name = name
            self.minimumShouldMatch = minimumShouldMatch
            self.minimumShouldMatchField = minimumShouldMatchField
            self.minimumShouldMatchScript = minimumShouldMatchScript
        }
    }
}
