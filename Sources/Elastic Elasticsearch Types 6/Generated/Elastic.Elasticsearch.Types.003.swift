import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReindexSource: Hashable, Sendable, JSON.Coded {
        public var index: Elastic.Elasticsearch.Indices
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var remote: Elastic.Elasticsearch.ReindexRemoteSource?
        public var size: Int64?
        public var slice: Elastic.Elasticsearch.SlicedScroll?
        public var sort: Elastic.Elasticsearch.Sort?
        @Named("_source")
        public var source: Elastic.Elasticsearch.SearchSourceConfig?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?

        public init(
            index: Elastic.Elasticsearch.Indices,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            remote: Elastic.Elasticsearch.ReindexRemoteSource? = nil,
            size: Int64? = nil,
            slice: Elastic.Elasticsearch.SlicedScroll? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            source: Elastic.Elasticsearch.SearchSourceConfig? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil
        ) {
            self.index = index
            self.query = query
            self.remote = remote
            self.size = size
            self.slice = slice
            self.sort = sort
            self.source = source
            self.runtimeMappings = runtimeMappings
        }
    }
}
