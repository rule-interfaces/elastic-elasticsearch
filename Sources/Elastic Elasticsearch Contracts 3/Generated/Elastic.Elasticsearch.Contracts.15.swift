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
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3.DataStream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Settings.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Settings.Reply.Get
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Settings.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Settings.Reply.Replace
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings: HTTP.Interface {}

extension ElasticElasticsearchContracts3.DataStream.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_data_stream"
        \.name
        "_settings"
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Settings.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_data_stream"
        \.name
        "_settings"
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Settings.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?
        public var masterTimeout: String?
        public var timeout: String?

        public init(dryRun: Bool? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.dryRun = dryRun
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var index: Elastic.Elasticsearch.IndicesIndexSettings?
        public var mode: String?
        public var routingPath: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.RoutingPath?
        public var softDeletes: Elastic.Elasticsearch.IndicesSoftDeletes?
        public var sort: Elastic.Elasticsearch.IndicesIndexSegmentSort?
        public var numberOfShards: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.NumberOfShards?
        public var numberOfReplicas: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.NumberOfReplicas?
        public var numberOfRoutingShards: Int64?
        public var checkOnStartup: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.CheckOnStartup?
        public var codec: String?
        public var routingPartitionSize: Elastic.Elasticsearch.Stringifiedinteger?
        public var loadFixedBitsetFiltersEagerly: Bool?
        public var hidden: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.Hidden?
        public var autoExpandReplicas: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.AutoExpandReplicas?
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
        public var verifiedBeforeClose: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.VerifiedBeforeClose?
        public var format: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.Format?
        public var maxSlicesPerScroll: Int64?
        public var translog: Elastic.Elasticsearch.IndicesTranslog?
        public var queryString: Elastic.Elasticsearch.IndicesSettingsQueryString?
        public var priority: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.Priority?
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
            routingPath: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.RoutingPath? = nil,
            softDeletes: Elastic.Elasticsearch.IndicesSoftDeletes? = nil,
            sort: Elastic.Elasticsearch.IndicesIndexSegmentSort? = nil,
            numberOfShards: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.NumberOfShards? = nil,
            numberOfReplicas: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.NumberOfReplicas? = nil,
            numberOfRoutingShards: Int64? = nil,
            checkOnStartup: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.CheckOnStartup? = nil,
            codec: String? = nil,
            routingPartitionSize: Elastic.Elasticsearch.Stringifiedinteger? = nil,
            loadFixedBitsetFiltersEagerly: Bool? = nil,
            hidden: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.Hidden? = nil,
            autoExpandReplicas: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.AutoExpandReplicas? = nil,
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
            verifiedBeforeClose: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.VerifiedBeforeClose? = nil,
            format: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.Format? = nil,
            maxSlicesPerScroll: Int64? = nil,
            translog: Elastic.Elasticsearch.IndicesTranslog? = nil,
            queryString: Elastic.Elasticsearch.IndicesSettingsQueryString? = nil,
            priority: ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.Priority? = nil,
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

extension ElasticElasticsearchContracts3.DataStream.Settings {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var dataStreams: [Elastic.Elasticsearch.IndicesGetDataStreamSettingsDataStreamSettings]

        public init(dataStreams: [Elastic.Elasticsearch.IndicesGetDataStreamSettingsDataStreamSettings]) {
            self.dataStreams = dataStreams
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var dataStreams: [Elastic.Elasticsearch.IndicesPutDataStreamSettingsUpdatedDataStreamSettings]

        public init(dataStreams: [Elastic.Elasticsearch.IndicesPutDataStreamSettingsUpdatedDataStreamSettings]) {
            self.dataStreams = dataStreams
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.RoutingPath {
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

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.NumberOfShards {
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

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.NumberOfReplicas {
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

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.CheckOnStartup {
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

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.Hidden {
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

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.AutoExpandReplicas {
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

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.VerifiedBeforeClose {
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

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.Format {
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

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace.Priority {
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

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace {
    public enum RoutingPath: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace {
    public enum NumberOfShards: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace {
    public enum NumberOfReplicas: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace {
    public enum CheckOnStartup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case checksum
        case other(String)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace {
    public enum Hidden: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace {
    public enum AutoExpandReplicas: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case specUtilsNullValue(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace {
    public enum VerifiedBeforeClose: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Settings.Request.Replace {
    public enum Priority: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}
