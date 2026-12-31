import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalyticsSource: Hashable, Sendable, JSON.Coded {
        public var index: Elastic.Elasticsearch.Indices
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        @Named("_source")
        public var source: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields?

        public init(
            index: Elastic.Elasticsearch.Indices,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            source: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields? = nil
        ) {
            self.index = index
            self.query = query
            self.runtimeMappings = runtimeMappings
            self.source = source
        }
    }
}
