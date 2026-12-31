public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts5.Ml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datafeeds: Datafeeds.Interface, Sendable {
        public protocol Interface {
            var stats: ElasticElasticsearchContracts5.Ml.Datafeeds.Stats { get }
            var preview: ElasticElasticsearchContracts5.Ml.Datafeeds.Preview { get }
            func get(
                datafeedId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.GetDatafeedIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.GetDatafeedId
            func replace(
                datafeedId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.Replace
            func delete(
                datafeedId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(_ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.GetQuery
            func start(
                datafeedId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.StartQuery,
                _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Start
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.Start
            func stop(
                datafeedId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.StopQuery,
                _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Stop
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.Stop
            func update(
                datafeedId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.UpdateQuery,
                _ request: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Update
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Datafeeds.Reply.Update
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.GetDatafeedId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_ml/datafeeds/_preview", "_ml/datafeeds/_stats")
        "_ml/datafeeds"
        \.datafeedId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Datafeeds.Request.GetDatafeedIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ml/datafeeds"
        \.datafeedId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Datafeeds.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/datafeeds"
        \.datafeedId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Datafeeds.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/datafeeds"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Datafeeds.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Start: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/datafeeds"
        \.datafeedId
        "_start"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Datafeeds.Request.StartQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Start.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/datafeeds"
        \.datafeedId
        "_stop"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Datafeeds.Request.StopQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Stop.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/datafeeds"
        \.datafeedId
        "_update"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Datafeeds.Request.UpdateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Update.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDatafeedIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var excludeGenerated: Bool?

        public init(allowNoMatch: Bool? = nil, excludeGenerated: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
            self.excludeGenerated = excludeGenerated
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreThrottled: Bool? = nil, ignoreUnavailable: Bool? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var chunkingConfig: Elastic.Elasticsearch.MlChunkingConfig?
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
        public var headers: [String: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Replace.Headers]?

        public init(
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
            chunkingConfig: Elastic.Elasticsearch.MlChunkingConfig? = nil,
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
            scrollSize: Int64? = nil,
            headers: [String: ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Replace.Headers]? = nil
        ) {
            self.aggregations = aggregations
            self.chunkingConfig = chunkingConfig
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
            self.headers = headers
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var excludeGenerated: Bool?

        public init(allowNoMatch: Bool? = nil, excludeGenerated: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
            self.excludeGenerated = excludeGenerated
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StartQuery: Hashable, Sendable, Form.Coded {
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var start: Elastic.Elasticsearch.DateTimeForm?
        public var timeout: String?

        public init(end: Elastic.Elasticsearch.DateTimeForm? = nil, start: Elastic.Elasticsearch.DateTimeForm? = nil, timeout: String? = nil) {
            self.end = end
            self.start = start
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        public var end: Elastic.Elasticsearch.DateTime?
        public var start: Elastic.Elasticsearch.DateTime?
        public var timeout: Elastic.Elasticsearch.Duration?

        public init(end: Elastic.Elasticsearch.DateTime? = nil, start: Elastic.Elasticsearch.DateTime? = nil, timeout: Elastic.Elasticsearch.Duration? = nil) {
            self.end = end
            self.start = start
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StopQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var force: Bool?
        public var timeout: String?
        public var closeJob: Bool?

        public init(allowNoMatch: Bool? = nil, force: Bool? = nil, timeout: String? = nil, closeJob: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
            self.force = force
            self.timeout = timeout
            self.closeJob = closeJob
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stop: Hashable, Sendable, JSON.Coded {
        public var allowNoMatch: Bool?
        public var force: Bool?
        public var timeout: Elastic.Elasticsearch.Duration?
        public var closeJob: Bool?

        public init(allowNoMatch: Bool? = nil, force: Bool? = nil, timeout: Elastic.Elasticsearch.Duration? = nil, closeJob: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
            self.force = force
            self.timeout = timeout
            self.closeJob = closeJob
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreThrottled: Bool? = nil, ignoreUnavailable: Bool? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var chunkingConfig: Elastic.Elasticsearch.MlChunkingConfig?
        public var delayedDataCheckConfig: Elastic.Elasticsearch.MlDelayedDataCheckConfig?
        public var frequency: Elastic.Elasticsearch.Duration?
        public var indices: [String]?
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
            delayedDataCheckConfig: Elastic.Elasticsearch.MlDelayedDataCheckConfig? = nil,
            frequency: Elastic.Elasticsearch.Duration? = nil,
            indices: [String]? = nil,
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

extension ElasticElasticsearchContracts5.Ml.Datafeeds {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDatafeedId: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var datafeeds: [Elastic.Elasticsearch.MlDatafeed]

        public init(count: Int64, datafeeds: [Elastic.Elasticsearch.MlDatafeed]) {
            self.count = count
            self.datafeeds = datafeeds
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var chunkingConfig: Elastic.Elasticsearch.MlChunkingConfig
        public var datafeedId: String
        public var indices: [String]
        public var jobId: String
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var queryDelay: Elastic.Elasticsearch.Duration
        public var scrollSize: Int64
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var authorization: Elastic.Elasticsearch.MlDatafeedAuthorization?
        public var delayedDataCheckConfig: Elastic.Elasticsearch.MlDelayedDataCheckConfig?
        public var frequency: Elastic.Elasticsearch.Duration?
        public var indicesOptions: Elastic.Elasticsearch.IndicesOptions?
        public var maxEmptySearches: Int64?
        public var maxConsecutiveExtractionFailures: Int64?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var scriptFields: [String: Elastic.Elasticsearch.ScriptField]?

        public init(
            chunkingConfig: Elastic.Elasticsearch.MlChunkingConfig,
            datafeedId: String,
            indices: [String],
            jobId: String,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>,
            queryDelay: Elastic.Elasticsearch.Duration,
            scrollSize: Int64,
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
            authorization: Elastic.Elasticsearch.MlDatafeedAuthorization? = nil,
            delayedDataCheckConfig: Elastic.Elasticsearch.MlDelayedDataCheckConfig? = nil,
            frequency: Elastic.Elasticsearch.Duration? = nil,
            indicesOptions: Elastic.Elasticsearch.IndicesOptions? = nil,
            maxEmptySearches: Int64? = nil,
            maxConsecutiveExtractionFailures: Int64? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            scriptFields: [String: Elastic.Elasticsearch.ScriptField]? = nil
        ) {
            self.chunkingConfig = chunkingConfig
            self.datafeedId = datafeedId
            self.indices = indices
            self.jobId = jobId
            self.query = query
            self.queryDelay = queryDelay
            self.scrollSize = scrollSize
            self.aggregations = aggregations
            self.authorization = authorization
            self.delayedDataCheckConfig = delayedDataCheckConfig
            self.frequency = frequency
            self.indicesOptions = indicesOptions
            self.maxEmptySearches = maxEmptySearches
            self.maxConsecutiveExtractionFailures = maxConsecutiveExtractionFailures
            self.runtimeMappings = runtimeMappings
            self.scriptFields = scriptFields
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var datafeeds: [Elastic.Elasticsearch.MlDatafeed]

        public init(count: Int64, datafeeds: [Elastic.Elasticsearch.MlDatafeed]) {
            self.count = count
            self.datafeeds = datafeeds
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        public var node: Elastic.Elasticsearch.NodeIds
        public var started: Bool

        public init(node: Elastic.Elasticsearch.NodeIds, started: Bool) {
            self.node = node
            self.started = started
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stop: Hashable, Sendable, JSON.Coded {
        public var stopped: Bool

        public init(stopped: Bool) {
            self.stopped = stopped
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var chunkingConfig: Elastic.Elasticsearch.MlChunkingConfig
        public var datafeedId: String
        public var indices: [String]
        public var jobId: String
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>
        public var queryDelay: Elastic.Elasticsearch.Duration
        public var scrollSize: Int64
        public var authorization: Elastic.Elasticsearch.MlDatafeedAuthorization?
        public var aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]?
        public var delayedDataCheckConfig: Elastic.Elasticsearch.MlDelayedDataCheckConfig?
        public var frequency: Elastic.Elasticsearch.Duration?
        public var indicesOptions: Elastic.Elasticsearch.IndicesOptions?
        public var maxEmptySearches: Int64?
        public var maxConsecutiveExtractionFailures: Int64?
        public var runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var scriptFields: [String: Elastic.Elasticsearch.ScriptField]?

        public init(
            chunkingConfig: Elastic.Elasticsearch.MlChunkingConfig,
            datafeedId: String,
            indices: [String],
            jobId: String,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>,
            queryDelay: Elastic.Elasticsearch.Duration,
            scrollSize: Int64,
            authorization: Elastic.Elasticsearch.MlDatafeedAuthorization? = nil,
            aggregations: [String: Elastic.Elasticsearch.AggregationsAggregationContainer]? = nil,
            delayedDataCheckConfig: Elastic.Elasticsearch.MlDelayedDataCheckConfig? = nil,
            frequency: Elastic.Elasticsearch.Duration? = nil,
            indicesOptions: Elastic.Elasticsearch.IndicesOptions? = nil,
            maxEmptySearches: Int64? = nil,
            maxConsecutiveExtractionFailures: Int64? = nil,
            runtimeMappings: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            scriptFields: [String: Elastic.Elasticsearch.ScriptField]? = nil
        ) {
            self.chunkingConfig = chunkingConfig
            self.datafeedId = datafeedId
            self.indices = indices
            self.jobId = jobId
            self.query = query
            self.queryDelay = queryDelay
            self.scrollSize = scrollSize
            self.authorization = authorization
            self.aggregations = aggregations
            self.delayedDataCheckConfig = delayedDataCheckConfig
            self.frequency = frequency
            self.indicesOptions = indicesOptions
            self.maxEmptySearches = maxEmptySearches
            self.maxConsecutiveExtractionFailures = maxConsecutiveExtractionFailures
            self.runtimeMappings = runtimeMappings
            self.scriptFields = scriptFields
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Replace.Headers {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts5.Ml.Datafeeds.Request.Replace {
    public enum Headers: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
