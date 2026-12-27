public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingFieldMapping: Hashable, Sendable, JSON.Coded {
        public var fullName: String
        public var mapping: [String: Elastic.Elasticsearch.MappingProperty]

        public init(fullName: String, mapping: [String: Elastic.Elasticsearch.MappingProperty]) {
            self.fullName = fullName
            self.mapping = mapping
        }
    }
}
