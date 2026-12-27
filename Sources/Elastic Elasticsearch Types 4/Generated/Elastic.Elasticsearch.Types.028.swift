public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlESQLDataset: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var dataSource: String
        public var resource: String
        public var description: String?
        public var settings: [String: JSON]?
        public var mappings: Elastic.Elasticsearch.EsqlDatasetMapping?

        public init(name: String, dataSource: String, resource: String, description: String? = nil, settings: [String: JSON]? = nil, mappings: Elastic.Elasticsearch.EsqlDatasetMapping? = nil) {
            self.name = name
            self.dataSource = dataSource
            self.resource = resource
            self.description = description
            self.settings = settings
            self.mappings = mappings
        }
    }
}
