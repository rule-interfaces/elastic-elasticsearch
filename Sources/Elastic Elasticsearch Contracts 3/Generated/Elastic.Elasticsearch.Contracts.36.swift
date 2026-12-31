import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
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

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts3.Settings.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesIndexState]
            func replace(
                _ query: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery2,
                _ request: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts3.Settings.Request.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesIndexState]
            func replace(
                index: String,
                _ query: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndexQuery,
                _ request: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(
                index: String,
                name: String,
                _ query: ElasticElasticsearchContracts3.Settings.Request.GetIndexNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesIndexState]
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts3.Settings.Request.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesIndexState]
        }
    }
}

extension ElasticElasticsearchContracts3.Settings: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Settings.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_settings"
        HTTP.Query.form(ElasticElasticsearchContracts3.Settings.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Settings.ReplaceQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_settings"
        HTTP.Query.form(ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Settings.GetIndexQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_alias/{}",
            "_async_search/{}",
            "_component_template/{}",
            "_connector/{}",
            "_data_stream/{}",
            "_health_report/{}",
            "_index_template/{}",
            "_inference/{}",
            "_info/{}",
            "_nodes/{}",
            "_query_rules/{}",
            "_reindex/{}",
            "_scripts/{}",
            "_settings/{}",
            "_snapshot/{}",
            "_stats/{}",
            "_synonyms/{}",
            "_tasks/{}",
            "_template/{}",
            "_transform/{}"
        )
        \.index
        "_settings"
        HTTP.Query.form(ElasticElasticsearchContracts3.Settings.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Settings.ReplaceIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except(
            "_component_template/{}",
            "_connector/{}",
            "_data_stream/{}",
            "_index_template/{}",
            "_inference/{}",
            "_query_rules/{}",
            "_scripts/{}",
            "_snapshot/{}",
            "_synonyms/{}",
            "_template/{}",
            "_transform/{}"
        )
        \.index
        "_settings"
        HTTP.Query.form(ElasticElasticsearchContracts3.Settings.Request.ReplaceIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.self)
    }
}

extension ElasticElasticsearchContracts3.Settings.GetIndexName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_data_stream/{}/_lifecycle",
            "_data_stream/{}/_mappings",
            "_data_stream/{}/_options",
            "_data_stream/{}/_settings",
            "_data_stream/{}/_stats",
            "_inference/{}/_all",
            "_inference/{}/{}",
            "_ingest/{}/_simulate",
            "_nodes/{}/_repositories_metering",
            "_nodes/{}/hot_threads",
            "_nodes/{}/stats",
            "_nodes/{}/usage",
            "_nodes/{}/{}",
            "_snapshot/{}/_status",
            "_snapshot/{}/{}",
            "_synonyms/{}/{}",
            "_transform/{}/_preview",
            "_transform/{}/_stats"
        )
        \.index
        "_settings"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Settings.Request.GetIndexNameQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Settings.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_settings"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Settings.Request.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Settings {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flatSettings: Bool?
        public var ignoreUnavailable: Bool?
        public var includeDefaults: Bool?
        public var local: Bool?
        public var masterTimeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flatSettings: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeDefaults: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flatSettings = flatSettings
            self.ignoreUnavailable = ignoreUnavailable
            self.includeDefaults = includeDefaults
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery2: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flatSettings: Bool?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?
        public var preserveExisting: Bool?
        public var reopen: Bool?
        public var timeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flatSettings: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            masterTimeout: String? = nil,
            preserveExisting: Bool? = nil,
            reopen: Bool? = nil,
            timeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flatSettings = flatSettings
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
            self.preserveExisting = preserveExisting
            self.reopen = reopen
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceQuery: Hashable, Sendable, JSON.Coded {
        public var index: Elastic.Elasticsearch.IndicesIndexSettings?
        public var mode: String?
        public var routingPath: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.RoutingPath?
        public var softDeletes: Elastic.Elasticsearch.IndicesSoftDeletes?
        public var sort: Elastic.Elasticsearch.IndicesIndexSegmentSort?
        public var numberOfShards: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.NumberOfShards?
        public var numberOfReplicas: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.NumberOfReplicas?
        public var numberOfRoutingShards: Int64?
        public var checkOnStartup: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.CheckOnStartup?
        public var codec: String?
        public var routingPartitionSize: Elastic.Elasticsearch.Stringifiedinteger?
        public var loadFixedBitsetFiltersEagerly: Bool?
        public var hidden: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.Hidden?
        public var autoExpandReplicas: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.AutoExpandReplicas?
        public var merge: Elastic.Elasticsearch.IndicesMerge?
        public var search: Elastic.Elasticsearch.IndicesSettingsSearch?
        public var refreshInterval: Elastic.Elasticsearch.Duration?
        public var maxResultWindow: Elastic.Elasticsearch.Stringifiedinteger?
        public var maxInnerResultWindow: Int64?
        public var maxRescoreWindow: Int64?
        public var maxDocvalueFieldsSearch: Int64?
        public var maxScriptFields: Int64?
        public var maxNgramDiff: Int64?
        public var maxShingleDiff: Int64?
        public var blocks: Elastic.Elasticsearch.IndicesIndexSettingBlocks?
        public var maxRefreshListeners: Int64?
        public var analyze: Elastic.Elasticsearch.IndicesSettingsAnalyze?
        public var highlight: Elastic.Elasticsearch.IndicesSettingsHighlight?
        public var maxTermsCount: Int64?
        public var maxRegexLength: Int64?
        public var routing: Elastic.Elasticsearch.IndicesIndexRouting?
        public var unassigned: Elastic.Elasticsearch.IndicesIndexSettingsUnassigned?
        public var gcDeletes: Elastic.Elasticsearch.Duration?
        public var defaultPipeline: String?
        public var finalPipeline: String?
        public var lifecycle: Elastic.Elasticsearch.IndicesIndexSettingsLifecycle?
        public var providedName: String?
        public var creationDate: Elastic.Elasticsearch.StringifiedEpochTimeUnitMillis?
        public var creationDateString: Elastic.Elasticsearch.DateTime?
        public var uuid: String?
        public var version: Elastic.Elasticsearch.IndicesIndexVersioning?
        public var verifiedBeforeClose: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.VerifiedBeforeClose?
        public var format: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.Format?
        public var maxSlicesPerScroll: Int64?
        public var translog: Elastic.Elasticsearch.IndicesTranslog?
        public var queryString: Elastic.Elasticsearch.IndicesSettingsQueryString?
        public var priority: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.Priority?
        public var topMetricsMaxSize: Int64?
        public var analysis: Elastic.Elasticsearch.IndicesIndexSettingsAnalysis?
        public var settings: Elastic.Elasticsearch.IndicesIndexSettings?
        public var timeSeries: Elastic.Elasticsearch.IndicesIndexSettingsTimeSeries?
        public var queries: Elastic.Elasticsearch.IndicesQueries?
        public var requests: Elastic.Elasticsearch.IndicesRequests?
        public var similarity: [String: Elastic.Elasticsearch.IndicesSettingsSimilarity]?
        public var mapping: Elastic.Elasticsearch.IndicesMappingLimitSettings?
        @Named("indexing.slowlog")
        public var indexingSlowlog: Elastic.Elasticsearch.IndicesIndexingSlowlogSettings?
        public var indexingPressure: Elastic.Elasticsearch.IndicesIndexingPressure?
        public var store: Elastic.Elasticsearch.IndicesStorage?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            index: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
            mode: String? = nil,
            routingPath: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.RoutingPath? = nil,
            softDeletes: Elastic.Elasticsearch.IndicesSoftDeletes? = nil,
            sort: Elastic.Elasticsearch.IndicesIndexSegmentSort? = nil,
            numberOfShards: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.NumberOfShards? = nil,
            numberOfReplicas: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.NumberOfReplicas? = nil,
            numberOfRoutingShards: Int64? = nil,
            checkOnStartup: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.CheckOnStartup? = nil,
            codec: String? = nil,
            routingPartitionSize: Elastic.Elasticsearch.Stringifiedinteger? = nil,
            loadFixedBitsetFiltersEagerly: Bool? = nil,
            hidden: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.Hidden? = nil,
            autoExpandReplicas: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.AutoExpandReplicas? = nil,
            merge: Elastic.Elasticsearch.IndicesMerge? = nil,
            search: Elastic.Elasticsearch.IndicesSettingsSearch? = nil,
            refreshInterval: Elastic.Elasticsearch.Duration? = nil,
            maxResultWindow: Elastic.Elasticsearch.Stringifiedinteger? = nil,
            maxInnerResultWindow: Int64? = nil,
            maxRescoreWindow: Int64? = nil,
            maxDocvalueFieldsSearch: Int64? = nil,
            maxScriptFields: Int64? = nil,
            maxNgramDiff: Int64? = nil,
            maxShingleDiff: Int64? = nil,
            blocks: Elastic.Elasticsearch.IndicesIndexSettingBlocks? = nil,
            maxRefreshListeners: Int64? = nil,
            analyze: Elastic.Elasticsearch.IndicesSettingsAnalyze? = nil,
            highlight: Elastic.Elasticsearch.IndicesSettingsHighlight? = nil,
            maxTermsCount: Int64? = nil,
            maxRegexLength: Int64? = nil,
            routing: Elastic.Elasticsearch.IndicesIndexRouting? = nil,
            unassigned: Elastic.Elasticsearch.IndicesIndexSettingsUnassigned? = nil,
            gcDeletes: Elastic.Elasticsearch.Duration? = nil,
            defaultPipeline: String? = nil,
            finalPipeline: String? = nil,
            lifecycle: Elastic.Elasticsearch.IndicesIndexSettingsLifecycle? = nil,
            providedName: String? = nil,
            creationDate: Elastic.Elasticsearch.StringifiedEpochTimeUnitMillis? = nil,
            creationDateString: Elastic.Elasticsearch.DateTime? = nil,
            uuid: String? = nil,
            version: Elastic.Elasticsearch.IndicesIndexVersioning? = nil,
            verifiedBeforeClose: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.VerifiedBeforeClose? = nil,
            format: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.Format? = nil,
            maxSlicesPerScroll: Int64? = nil,
            translog: Elastic.Elasticsearch.IndicesTranslog? = nil,
            queryString: Elastic.Elasticsearch.IndicesSettingsQueryString? = nil,
            priority: ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.Priority? = nil,
            topMetricsMaxSize: Int64? = nil,
            analysis: Elastic.Elasticsearch.IndicesIndexSettingsAnalysis? = nil,
            settings: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
            timeSeries: Elastic.Elasticsearch.IndicesIndexSettingsTimeSeries? = nil,
            queries: Elastic.Elasticsearch.IndicesQueries? = nil,
            requests: Elastic.Elasticsearch.IndicesRequests? = nil,
            similarity: [String: Elastic.Elasticsearch.IndicesSettingsSimilarity]? = nil,
            mapping: Elastic.Elasticsearch.IndicesMappingLimitSettings? = nil,
            indexingSlowlog: Elastic.Elasticsearch.IndicesIndexingSlowlogSettings? = nil,
            indexingPressure: Elastic.Elasticsearch.IndicesIndexingPressure? = nil,
            store: Elastic.Elasticsearch.IndicesStorage? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.index = index
            self.mode = mode
            self.routingPath = routingPath
            self.softDeletes = softDeletes
            self.sort = sort
            self.numberOfShards = numberOfShards
            self.numberOfReplicas = numberOfReplicas
            self.numberOfRoutingShards = numberOfRoutingShards
            self.checkOnStartup = checkOnStartup
            self.codec = codec
            self.routingPartitionSize = routingPartitionSize
            self.loadFixedBitsetFiltersEagerly = loadFixedBitsetFiltersEagerly
            self.hidden = hidden
            self.autoExpandReplicas = autoExpandReplicas
            self.merge = merge
            self.search = search
            self.refreshInterval = refreshInterval
            self.maxResultWindow = maxResultWindow
            self.maxInnerResultWindow = maxInnerResultWindow
            self.maxRescoreWindow = maxRescoreWindow
            self.maxDocvalueFieldsSearch = maxDocvalueFieldsSearch
            self.maxScriptFields = maxScriptFields
            self.maxNgramDiff = maxNgramDiff
            self.maxShingleDiff = maxShingleDiff
            self.blocks = blocks
            self.maxRefreshListeners = maxRefreshListeners
            self.analyze = analyze
            self.highlight = highlight
            self.maxTermsCount = maxTermsCount
            self.maxRegexLength = maxRegexLength
            self.routing = routing
            self.unassigned = unassigned
            self.gcDeletes = gcDeletes
            self.defaultPipeline = defaultPipeline
            self.finalPipeline = finalPipeline
            self.lifecycle = lifecycle
            self.providedName = providedName
            self.creationDate = creationDate
            self.creationDateString = creationDateString
            self.uuid = uuid
            self.version = version
            self.verifiedBeforeClose = verifiedBeforeClose
            self.format = format
            self.maxSlicesPerScroll = maxSlicesPerScroll
            self.translog = translog
            self.queryString = queryString
            self.priority = priority
            self.topMetricsMaxSize = topMetricsMaxSize
            self.analysis = analysis
            self.settings = settings
            self.timeSeries = timeSeries
            self.queries = queries
            self.requests = requests
            self.similarity = similarity
            self.mapping = mapping
            self.indexingSlowlog = indexingSlowlog
            self.indexingPressure = indexingPressure
            self.store = store
            self.additional = additional
        }
    }
}

extension ElasticElasticsearchContracts3.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flatSettings: Bool?
        public var ignoreUnavailable: Bool?
        public var includeDefaults: Bool?
        public var local: Bool?
        public var masterTimeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flatSettings: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeDefaults: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flatSettings = flatSettings
            self.ignoreUnavailable = ignoreUnavailable
            self.includeDefaults = includeDefaults
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flatSettings: Bool?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?
        public var preserveExisting: Bool?
        public var reopen: Bool?
        public var timeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flatSettings: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            masterTimeout: String? = nil,
            preserveExisting: Bool? = nil,
            reopen: Bool? = nil,
            timeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flatSettings = flatSettings
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
            self.preserveExisting = preserveExisting
            self.reopen = reopen
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceIndex: Hashable, Sendable, JSON.Coded {
        public var index: Elastic.Elasticsearch.IndicesIndexSettings?
        public var mode: String?
        public var routingPath: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.RoutingPath?
        public var softDeletes: Elastic.Elasticsearch.IndicesSoftDeletes?
        public var sort: Elastic.Elasticsearch.IndicesIndexSegmentSort?
        public var numberOfShards: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.NumberOfShards?
        public var numberOfReplicas: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.NumberOfReplicas?
        public var numberOfRoutingShards: Int64?
        public var checkOnStartup: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.CheckOnStartup?
        public var codec: String?
        public var routingPartitionSize: Elastic.Elasticsearch.Stringifiedinteger?
        public var loadFixedBitsetFiltersEagerly: Bool?
        public var hidden: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.Hidden?
        public var autoExpandReplicas: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.AutoExpandReplicas?
        public var merge: Elastic.Elasticsearch.IndicesMerge?
        public var search: Elastic.Elasticsearch.IndicesSettingsSearch?
        public var refreshInterval: Elastic.Elasticsearch.Duration?
        public var maxResultWindow: Elastic.Elasticsearch.Stringifiedinteger?
        public var maxInnerResultWindow: Int64?
        public var maxRescoreWindow: Int64?
        public var maxDocvalueFieldsSearch: Int64?
        public var maxScriptFields: Int64?
        public var maxNgramDiff: Int64?
        public var maxShingleDiff: Int64?
        public var blocks: Elastic.Elasticsearch.IndicesIndexSettingBlocks?
        public var maxRefreshListeners: Int64?
        public var analyze: Elastic.Elasticsearch.IndicesSettingsAnalyze?
        public var highlight: Elastic.Elasticsearch.IndicesSettingsHighlight?
        public var maxTermsCount: Int64?
        public var maxRegexLength: Int64?
        public var routing: Elastic.Elasticsearch.IndicesIndexRouting?
        public var unassigned: Elastic.Elasticsearch.IndicesIndexSettingsUnassigned?
        public var gcDeletes: Elastic.Elasticsearch.Duration?
        public var defaultPipeline: String?
        public var finalPipeline: String?
        public var lifecycle: Elastic.Elasticsearch.IndicesIndexSettingsLifecycle?
        public var providedName: String?
        public var creationDate: Elastic.Elasticsearch.StringifiedEpochTimeUnitMillis?
        public var creationDateString: Elastic.Elasticsearch.DateTime?
        public var uuid: String?
        public var version: Elastic.Elasticsearch.IndicesIndexVersioning?
        public var verifiedBeforeClose: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.VerifiedBeforeClose?
        public var format: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.Format?
        public var maxSlicesPerScroll: Int64?
        public var translog: Elastic.Elasticsearch.IndicesTranslog?
        public var queryString: Elastic.Elasticsearch.IndicesSettingsQueryString?
        public var priority: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.Priority?
        public var topMetricsMaxSize: Int64?
        public var analysis: Elastic.Elasticsearch.IndicesIndexSettingsAnalysis?
        public var settings: Elastic.Elasticsearch.IndicesIndexSettings?
        public var timeSeries: Elastic.Elasticsearch.IndicesIndexSettingsTimeSeries?
        public var queries: Elastic.Elasticsearch.IndicesQueries?
        public var requests: Elastic.Elasticsearch.IndicesRequests?
        public var similarity: [String: Elastic.Elasticsearch.IndicesSettingsSimilarity]?
        public var mapping: Elastic.Elasticsearch.IndicesMappingLimitSettings?
        @Named("indexing.slowlog")
        public var indexingSlowlog: Elastic.Elasticsearch.IndicesIndexingSlowlogSettings?
        public var indexingPressure: Elastic.Elasticsearch.IndicesIndexingPressure?
        public var store: Elastic.Elasticsearch.IndicesStorage?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            index: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
            mode: String? = nil,
            routingPath: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.RoutingPath? = nil,
            softDeletes: Elastic.Elasticsearch.IndicesSoftDeletes? = nil,
            sort: Elastic.Elasticsearch.IndicesIndexSegmentSort? = nil,
            numberOfShards: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.NumberOfShards? = nil,
            numberOfReplicas: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.NumberOfReplicas? = nil,
            numberOfRoutingShards: Int64? = nil,
            checkOnStartup: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.CheckOnStartup? = nil,
            codec: String? = nil,
            routingPartitionSize: Elastic.Elasticsearch.Stringifiedinteger? = nil,
            loadFixedBitsetFiltersEagerly: Bool? = nil,
            hidden: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.Hidden? = nil,
            autoExpandReplicas: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.AutoExpandReplicas? = nil,
            merge: Elastic.Elasticsearch.IndicesMerge? = nil,
            search: Elastic.Elasticsearch.IndicesSettingsSearch? = nil,
            refreshInterval: Elastic.Elasticsearch.Duration? = nil,
            maxResultWindow: Elastic.Elasticsearch.Stringifiedinteger? = nil,
            maxInnerResultWindow: Int64? = nil,
            maxRescoreWindow: Int64? = nil,
            maxDocvalueFieldsSearch: Int64? = nil,
            maxScriptFields: Int64? = nil,
            maxNgramDiff: Int64? = nil,
            maxShingleDiff: Int64? = nil,
            blocks: Elastic.Elasticsearch.IndicesIndexSettingBlocks? = nil,
            maxRefreshListeners: Int64? = nil,
            analyze: Elastic.Elasticsearch.IndicesSettingsAnalyze? = nil,
            highlight: Elastic.Elasticsearch.IndicesSettingsHighlight? = nil,
            maxTermsCount: Int64? = nil,
            maxRegexLength: Int64? = nil,
            routing: Elastic.Elasticsearch.IndicesIndexRouting? = nil,
            unassigned: Elastic.Elasticsearch.IndicesIndexSettingsUnassigned? = nil,
            gcDeletes: Elastic.Elasticsearch.Duration? = nil,
            defaultPipeline: String? = nil,
            finalPipeline: String? = nil,
            lifecycle: Elastic.Elasticsearch.IndicesIndexSettingsLifecycle? = nil,
            providedName: String? = nil,
            creationDate: Elastic.Elasticsearch.StringifiedEpochTimeUnitMillis? = nil,
            creationDateString: Elastic.Elasticsearch.DateTime? = nil,
            uuid: String? = nil,
            version: Elastic.Elasticsearch.IndicesIndexVersioning? = nil,
            verifiedBeforeClose: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.VerifiedBeforeClose? = nil,
            format: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.Format? = nil,
            maxSlicesPerScroll: Int64? = nil,
            translog: Elastic.Elasticsearch.IndicesTranslog? = nil,
            queryString: Elastic.Elasticsearch.IndicesSettingsQueryString? = nil,
            priority: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.Priority? = nil,
            topMetricsMaxSize: Int64? = nil,
            analysis: Elastic.Elasticsearch.IndicesIndexSettingsAnalysis? = nil,
            settings: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
            timeSeries: Elastic.Elasticsearch.IndicesIndexSettingsTimeSeries? = nil,
            queries: Elastic.Elasticsearch.IndicesQueries? = nil,
            requests: Elastic.Elasticsearch.IndicesRequests? = nil,
            similarity: [String: Elastic.Elasticsearch.IndicesSettingsSimilarity]? = nil,
            mapping: Elastic.Elasticsearch.IndicesMappingLimitSettings? = nil,
            indexingSlowlog: Elastic.Elasticsearch.IndicesIndexingSlowlogSettings? = nil,
            indexingPressure: Elastic.Elasticsearch.IndicesIndexingPressure? = nil,
            store: Elastic.Elasticsearch.IndicesStorage? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.index = index
            self.mode = mode
            self.routingPath = routingPath
            self.softDeletes = softDeletes
            self.sort = sort
            self.numberOfShards = numberOfShards
            self.numberOfReplicas = numberOfReplicas
            self.numberOfRoutingShards = numberOfRoutingShards
            self.checkOnStartup = checkOnStartup
            self.codec = codec
            self.routingPartitionSize = routingPartitionSize
            self.loadFixedBitsetFiltersEagerly = loadFixedBitsetFiltersEagerly
            self.hidden = hidden
            self.autoExpandReplicas = autoExpandReplicas
            self.merge = merge
            self.search = search
            self.refreshInterval = refreshInterval
            self.maxResultWindow = maxResultWindow
            self.maxInnerResultWindow = maxInnerResultWindow
            self.maxRescoreWindow = maxRescoreWindow
            self.maxDocvalueFieldsSearch = maxDocvalueFieldsSearch
            self.maxScriptFields = maxScriptFields
            self.maxNgramDiff = maxNgramDiff
            self.maxShingleDiff = maxShingleDiff
            self.blocks = blocks
            self.maxRefreshListeners = maxRefreshListeners
            self.analyze = analyze
            self.highlight = highlight
            self.maxTermsCount = maxTermsCount
            self.maxRegexLength = maxRegexLength
            self.routing = routing
            self.unassigned = unassigned
            self.gcDeletes = gcDeletes
            self.defaultPipeline = defaultPipeline
            self.finalPipeline = finalPipeline
            self.lifecycle = lifecycle
            self.providedName = providedName
            self.creationDate = creationDate
            self.creationDateString = creationDateString
            self.uuid = uuid
            self.version = version
            self.verifiedBeforeClose = verifiedBeforeClose
            self.format = format
            self.maxSlicesPerScroll = maxSlicesPerScroll
            self.translog = translog
            self.queryString = queryString
            self.priority = priority
            self.topMetricsMaxSize = topMetricsMaxSize
            self.analysis = analysis
            self.settings = settings
            self.timeSeries = timeSeries
            self.queries = queries
            self.requests = requests
            self.similarity = similarity
            self.mapping = mapping
            self.indexingSlowlog = indexingSlowlog
            self.indexingPressure = indexingPressure
            self.store = store
            self.additional = additional
        }
    }
}

extension ElasticElasticsearchContracts3.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexNameQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flatSettings: Bool?
        public var ignoreUnavailable: Bool?
        public var includeDefaults: Bool?
        public var local: Bool?
        public var masterTimeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flatSettings: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeDefaults: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flatSettings = flatSettings
            self.ignoreUnavailable = ignoreUnavailable
            self.includeDefaults = includeDefaults
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flatSettings: Bool?
        public var ignoreUnavailable: Bool?
        public var includeDefaults: Bool?
        public var local: Bool?
        public var masterTimeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flatSettings: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            includeDefaults: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flatSettings = flatSettings
            self.ignoreUnavailable = ignoreUnavailable
            self.includeDefaults = includeDefaults
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.RoutingPath {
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

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.NumberOfShards {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.NumberOfReplicas {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.CheckOnStartup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            case "checksum": .checksum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .checksum: "checksum"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.Hidden {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.AutoExpandReplicas {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .specUtilsNullValue(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .specUtilsNullValue(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.VerifiedBeforeClose {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.Format {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery.Priority {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery {
    public enum RoutingPath: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery {
    public enum NumberOfShards: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery {
    public enum NumberOfReplicas: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery {
    public enum CheckOnStartup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case checksum
        case other(String)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery {
    public enum AutoExpandReplicas: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case specUtilsNullValue(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery {
    public enum VerifiedBeforeClose: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceQuery {
    public enum Priority: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.RoutingPath {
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

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.NumberOfShards {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.NumberOfReplicas {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.CheckOnStartup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            case "checksum": .checksum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .checksum: "checksum"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.Hidden {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.AutoExpandReplicas {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .specUtilsNullValue(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .specUtilsNullValue(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.VerifiedBeforeClose {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.Format {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex.Priority {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex {
    public enum RoutingPath: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex {
    public enum NumberOfShards: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex {
    public enum NumberOfReplicas: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex {
    public enum CheckOnStartup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case checksum
        case other(String)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex {
    public enum AutoExpandReplicas: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case specUtilsNullValue(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex {
    public enum VerifiedBeforeClose: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex {
    public enum Priority: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}
