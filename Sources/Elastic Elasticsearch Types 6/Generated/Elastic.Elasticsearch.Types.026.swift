public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesGetFieldMappingTypeFieldMappings: Hashable, Sendable, JSON.Coded {
        public var mappings: [String: Elastic.Elasticsearch.MappingFieldMapping]

        public init(mappings: [String: Elastic.Elasticsearch.MappingFieldMapping]) {
            self.mappings = mappings
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesGetMappingIndexMappingRecord: Hashable, Sendable, JSON.Coded {
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping
        public var item: Elastic.Elasticsearch.MappingTypeMapping?

        @inline(never)
        public init(mappings: Elastic.Elasticsearch.MappingTypeMapping, item: Elastic.Elasticsearch.MappingTypeMapping? = nil) {
            self.mappings = mappings
            self.item = item
        }
    }
}
