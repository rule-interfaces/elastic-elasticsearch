public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDatafeedConfig: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var chunkingConfig: Elastic.Elasticsearch.MlChunkingConfig?
        public var datafeedId: String?
        public var delayedDataCheckConfig: Elastic.Elasticsearch.MlDelayedDataCheckConfig?
        public var frequency: Elastic.Elasticsearch.Duration?
        public var indices: Elastic.Elasticsearch.Indices?
        public var indicesOptions: Elastic.Elasticsearch.IndicesOptions?
        public var jobId: String?
        public var maxEmptySearches: Int64?
        public var maxConsecutiveExtractionFailures: Int64?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var queryDelay: Elastic.Elasticsearch.Duration?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var scriptFields: [String: Elastic.Elasticsearch.ScriptField]?
        public var scrollSize: Int64?

        public init(
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
            chunkingConfig: Elastic.Elasticsearch.MlChunkingConfig? = nil,
            datafeedId: String? = nil,
            delayedDataCheckConfig: Elastic.Elasticsearch.MlDelayedDataCheckConfig? = nil,
            frequency: Elastic.Elasticsearch.Duration? = nil,
            indices: Elastic.Elasticsearch.Indices? = nil,
            indicesOptions: Elastic.Elasticsearch.IndicesOptions? = nil,
            jobId: String? = nil,
            maxEmptySearches: Int64? = nil,
            maxConsecutiveExtractionFailures: Int64? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            queryDelay: Elastic.Elasticsearch.Duration? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            scriptFields: [String: Elastic.Elasticsearch.ScriptField]? = nil,
            scrollSize: Int64? = nil
        ) {
            self.aggregations = aggregations
            self.chunkingConfig = chunkingConfig
            self.datafeedId = datafeedId
            self.delayedDataCheckConfig = delayedDataCheckConfig
            self.frequency = frequency
            self.indices = indices
            self.indicesOptions = indicesOptions
            self.jobId = jobId
            self.maxEmptySearches = maxEmptySearches
            self.maxConsecutiveExtractionFailures = maxConsecutiveExtractionFailures
            self.query = query
            self.queryDelay = queryDelay
            self.runtimeMappings = runtimeMappings
            self.scriptFields = scriptFields
            self.scrollSize = scrollSize
        }
    }
}
