public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorFilteringAdvancedSnippet: Hashable, Sendable, JSON.Coded {
        public var value: JSON
        public var createdAt: Elastic.Elasticsearch.DateTime?
        public var updatedAt: Elastic.Elasticsearch.DateTime?

        public init(value: JSON, createdAt: Elastic.Elasticsearch.DateTime? = nil, updatedAt: Elastic.Elasticsearch.DateTime? = nil) {
            self.value = value
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
