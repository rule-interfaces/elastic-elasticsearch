public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlClassifiedNamedParameter: Hashable, Sendable, JSON.Coded {
        public var value: Elastic.Elasticsearch.EsqlSingleOrMultiValue?
        public var identifier: String?
        public var pattern: String?

        public init(value: Elastic.Elasticsearch.EsqlSingleOrMultiValue? = nil, identifier: String? = nil, pattern: String? = nil) {
            self.value = value
            self.identifier = identifier
            self.pattern = pattern
        }
    }
}
