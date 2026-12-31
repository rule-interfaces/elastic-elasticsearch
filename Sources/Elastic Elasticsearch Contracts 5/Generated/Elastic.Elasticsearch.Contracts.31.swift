import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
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

extension ElasticElasticsearchContracts5.Ml.DataFrame {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var explain: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain { get }
            var stats: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stats { get }
            var preview: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview { get }
            func get(
                id: String,
                _ query: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.GetIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply.GetId
            func replace(
                id: String,
                _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply.Replace
            func delete(
                id: String,
                _ query: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(
                _ query: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply.GetQuery
            func start(
                id: String,
                _ query: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.StartQuery,
                _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Start
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply.Start
            func stop(
                id: String,
                _ query: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.StopQuery,
                _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Stop
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply.Stop
            func update(
                id: String,
                _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Update
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply.Update
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_ml/data_frame/analytics/_explain", "_ml/data_frame/analytics/_preview", "_ml/data_frame/analytics/_stats")
        "_ml/data_frame/analytics"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.GetIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ml/data_frame/analytics"
        \.id
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/data_frame/analytics"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/data_frame/analytics"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Start: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/data_frame/analytics"
        \.id
        "_start"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.StartQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Start.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/data_frame/analytics"
        \.id
        "_stop"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.StopQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Stop.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/data_frame/analytics"
        \.id
        "_update"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Update.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var from: Int64?
        public var size: Int64?
        public var excludeGenerated: Bool?

        public init(allowNoMatch: Bool? = nil, from: Int64? = nil, size: Int64? = nil, excludeGenerated: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
            self.from = from
            self.size = size
            self.excludeGenerated = excludeGenerated
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer
        public var dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination
        public var source: Elastic.Elasticsearch.MlDataframeAnalyticsSource
        public var allowLazyStart: Bool?
        public var analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields?
        public var description: String?
        public var maxNumThreads: Int64?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var modelMemoryLimit: String?
        public var headers: [String: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Replace.Headers]?
        public var version: String?

        @inline(never)
        public init(
            analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer,
            dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination,
            source: Elastic.Elasticsearch.MlDataframeAnalyticsSource,
            allowLazyStart: Bool? = nil,
            analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields? = nil,
            description: String? = nil,
            maxNumThreads: Int64? = nil,
            meta: [String: JSON]? = nil,
            modelMemoryLimit: String? = nil,
            headers: [String: ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Replace.Headers]? = nil,
            version: String? = nil
        ) {
            self.analysis = analysis
            self.dest = dest
            self.source = source
            self.allowLazyStart = allowLazyStart
            self.analyzedFields = analyzedFields
            self.description = description
            self.maxNumThreads = maxNumThreads
            self.meta = meta
            self.modelMemoryLimit = modelMemoryLimit
            self.headers = headers
            self.version = version
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?
        public var timeout: String?

        public init(force: Bool? = nil, timeout: String? = nil) {
            self.force = force
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var from: Int64?
        public var size: Int64?
        public var excludeGenerated: Bool?

        public init(allowNoMatch: Bool? = nil, from: Int64? = nil, size: Int64? = nil, excludeGenerated: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
            self.from = from
            self.size = size
            self.excludeGenerated = excludeGenerated
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StartQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var timeout: Elastic.Elasticsearch.Duration?

        public init(id: String? = nil, timeout: Elastic.Elasticsearch.Duration? = nil) {
            self.id = id
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StopQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var force: Bool?
        public var timeout: String?

        public init(allowNoMatch: Bool? = nil, force: Bool? = nil, timeout: String? = nil) {
            self.allowNoMatch = allowNoMatch
            self.force = force
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stop: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var allowNoMatch: Bool?
        public var force: Bool?
        public var timeout: Elastic.Elasticsearch.Duration?

        public init(id: String? = nil, allowNoMatch: Bool? = nil, force: Bool? = nil, timeout: Elastic.Elasticsearch.Duration? = nil) {
            self.id = id
            self.allowNoMatch = allowNoMatch
            self.force = force
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var modelMemoryLimit: String?
        public var maxNumThreads: Int64?
        public var allowLazyStart: Bool?

        public init(description: String? = nil, modelMemoryLimit: String? = nil, maxNumThreads: Int64? = nil, allowLazyStart: Bool? = nil) {
            self.description = description
            self.modelMemoryLimit = modelMemoryLimit
            self.maxNumThreads = maxNumThreads
            self.allowLazyStart = allowLazyStart
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetId: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var dataFrameAnalytics: [Elastic.Elasticsearch.MlDataframeAnalyticsSummary]

        public init(count: Int64, dataFrameAnalytics: [Elastic.Elasticsearch.MlDataframeAnalyticsSummary]) {
            self.count = count
            self.dataFrameAnalytics = dataFrameAnalytics
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var allowLazyStart: Bool
        public var analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer
        public var createTime: Int64
        public var dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination
        public var id: String
        public var maxNumThreads: Int64
        public var modelMemoryLimit: String
        public var source: Elastic.Elasticsearch.MlDataframeAnalyticsSource
        public var version: String
        public var authorization: Elastic.Elasticsearch.MlDataframeAnalyticsAuthorization?
        public var analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields?
        public var description: String?
        @Named("_meta")
        public var meta: [String: JSON]?

        @inline(never)
        public init(
            allowLazyStart: Bool,
            analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer,
            createTime: Int64,
            dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination,
            id: String,
            maxNumThreads: Int64,
            modelMemoryLimit: String,
            source: Elastic.Elasticsearch.MlDataframeAnalyticsSource,
            version: String,
            authorization: Elastic.Elasticsearch.MlDataframeAnalyticsAuthorization? = nil,
            analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields? = nil,
            description: String? = nil,
            meta: [String: JSON]? = nil
        ) {
            self.allowLazyStart = allowLazyStart
            self.analysis = analysis
            self.createTime = createTime
            self.dest = dest
            self.id = id
            self.maxNumThreads = maxNumThreads
            self.modelMemoryLimit = modelMemoryLimit
            self.source = source
            self.version = version
            self.authorization = authorization
            self.analyzedFields = analyzedFields
            self.description = description
            self.meta = meta
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var dataFrameAnalytics: [Elastic.Elasticsearch.MlDataframeAnalyticsSummary]

        public init(count: Int64, dataFrameAnalytics: [Elastic.Elasticsearch.MlDataframeAnalyticsSummary]) {
            self.count = count
            self.dataFrameAnalytics = dataFrameAnalytics
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var node: String

        public init(acknowledged: Bool, node: String) {
            self.acknowledged = acknowledged
            self.node = node
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stop: Hashable, Sendable, JSON.Coded {
        public var stopped: Bool

        public init(stopped: Bool) {
            self.stopped = stopped
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowLazyStart: Bool
        public var analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer
        public var createTime: Int64
        public var dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination
        public var id: String
        public var maxNumThreads: Int64
        public var modelMemoryLimit: String
        public var source: Elastic.Elasticsearch.MlDataframeAnalyticsSource
        public var version: String
        public var authorization: Elastic.Elasticsearch.MlDataframeAnalyticsAuthorization?
        public var analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields?
        public var description: String?

        @inline(never)
        public init(
            allowLazyStart: Bool,
            analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer,
            createTime: Int64,
            dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination,
            id: String,
            maxNumThreads: Int64,
            modelMemoryLimit: String,
            source: Elastic.Elasticsearch.MlDataframeAnalyticsSource,
            version: String,
            authorization: Elastic.Elasticsearch.MlDataframeAnalyticsAuthorization? = nil,
            analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields? = nil,
            description: String? = nil
        ) {
            self.allowLazyStart = allowLazyStart
            self.analysis = analysis
            self.createTime = createTime
            self.dest = dest
            self.id = id
            self.maxNumThreads = maxNumThreads
            self.modelMemoryLimit = modelMemoryLimit
            self.source = source
            self.version = version
            self.authorization = authorization
            self.analyzedFields = analyzedFields
            self.description = description
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Replace.Headers {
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

extension ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Request.Replace {
    public enum Headers: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
