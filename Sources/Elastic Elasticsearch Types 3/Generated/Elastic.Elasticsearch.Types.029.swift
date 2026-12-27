public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesResolveIndexResolveIndexAliasItem: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var indices: Elastic.Elasticsearch.Indices

        public init(name: String, indices: Elastic.Elasticsearch.Indices) {
            self.name = name
            self.indices = indices
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesResolveIndexResolveIndexDataStreamsItem: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var timestampField: String
        public var backingIndices: Elastic.Elasticsearch.Indices

        public init(name: String, timestampField: String, backingIndices: Elastic.Elasticsearch.Indices) {
            self.name = name
            self.timestampField = timestampField
            self.backingIndices = backingIndices
        }
    }
}
