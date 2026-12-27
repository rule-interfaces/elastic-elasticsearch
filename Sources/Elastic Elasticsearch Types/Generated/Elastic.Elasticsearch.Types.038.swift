public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDatafeed: Hashable, Sendable, JSON.Coded {
        public var datafeedId: String
        public var indices: [String]
        public var jobId: String
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var delayedDataCheckConfig: Elastic.Elasticsearch.MlDelayedDataCheckConfig
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var authorization: Elastic.Elasticsearch.MlDatafeedAuthorization?
        public var chunkingConfig: Elastic.Elasticsearch.MlChunkingConfig?
        public var frequency: Elastic.Elasticsearch.Duration?
        public var indexes: [String]?
        public var maxEmptySearches: Int64?
        public var queryDelay: Elastic.Elasticsearch.Duration?
        public var scriptFields: [String: Elastic.Elasticsearch.ScriptField]?
        public var scrollSize: Int64?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var indicesOptions: Elastic.Elasticsearch.IndicesOptions?

        public init(
            datafeedId: String,
            indices: [String],
            jobId: String,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>,
            delayedDataCheckConfig: Elastic.Elasticsearch.MlDelayedDataCheckConfig,
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
            authorization: Elastic.Elasticsearch.MlDatafeedAuthorization? = nil,
            chunkingConfig: Elastic.Elasticsearch.MlChunkingConfig? = nil,
            frequency: Elastic.Elasticsearch.Duration? = nil,
            indexes: [String]? = nil,
            maxEmptySearches: Int64? = nil,
            queryDelay: Elastic.Elasticsearch.Duration? = nil,
            scriptFields: [String: Elastic.Elasticsearch.ScriptField]? = nil,
            scrollSize: Int64? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            indicesOptions: Elastic.Elasticsearch.IndicesOptions? = nil
        ) {
            self.datafeedId = datafeedId
            self.indices = indices
            self.jobId = jobId
            self.query = query
            self.delayedDataCheckConfig = delayedDataCheckConfig
            self.aggregations = aggregations
            self.authorization = authorization
            self.chunkingConfig = chunkingConfig
            self.frequency = frequency
            self.indexes = indexes
            self.maxEmptySearches = maxEmptySearches
            self.queryDelay = queryDelay
            self.scriptFields = scriptFields
            self.scrollSize = scrollSize
            self.runtimeMappings = runtimeMappings
            self.indicesOptions = indicesOptions
        }
    }
}
