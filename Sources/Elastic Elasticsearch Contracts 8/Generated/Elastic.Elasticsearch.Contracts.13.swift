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

extension ElasticElasticsearchContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transform: Transform.Interface, Sendable {
        public protocol Interface {
            var nodeStats: ElasticElasticsearchContracts8.Transform.NodeStats { get }
            var stats: ElasticElasticsearchContracts8.Transform.Stats { get }
            var preview: ElasticElasticsearchContracts8.Transform.Preview { get }
            var setUpgradeMode: ElasticElasticsearchContracts8.Transform.SetUpgradeMode { get }
            var upgrade: ElasticElasticsearchContracts8.Transform.Upgrade { get }
            func get(
                transformId: String,
                _ query: ElasticElasticsearchContracts8.Transform.Request.GetTransformIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Reply.GetTransformId
            func replace(
                transformId: String,
                _ query: ElasticElasticsearchContracts8.Transform.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts8.Transform.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                transformId: String,
                _ query: ElasticElasticsearchContracts8.Transform.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(_ query: ElasticElasticsearchContracts8.Transform.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Reply.GetQuery
            func reset(
                transformId: String,
                _ query: ElasticElasticsearchContracts8.Transform.Request.ResetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func scheduleNow(
                transformId: String,
                _ query: ElasticElasticsearchContracts8.Transform.Request.ScheduleNowQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func start(
                transformId: String,
                _ query: ElasticElasticsearchContracts8.Transform.Request.StartQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func stop(
                transformId: String,
                _ query: ElasticElasticsearchContracts8.Transform.Request.StopQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func update(
                transformId: String,
                _ query: ElasticElasticsearchContracts8.Transform.Request.UpdateQuery,
                _ request: ElasticElasticsearchContracts8.Transform.Request.Update
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Reply.Update
        }
    }
}

extension ElasticElasticsearchContracts8.Transform: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Transform.GetTransformId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_transform/_node_stats", "_transform/_preview")
        "_transform"
        \.transformId
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Request.GetTransformIdQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_transform"
        \.transformId
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Transform.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_transform"
        \.transformId
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_transform"
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.Reset: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_transform"
        \.transformId
        "_reset"
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Request.ResetQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.ScheduleNow: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_transform"
        \.transformId
        "_schedule_now"
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Request.ScheduleNowQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.Start: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_transform"
        \.transformId
        "_start"
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Request.StartQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_transform"
        \.transformId
        "_stop"
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Request.StopQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_transform"
        \.transformId
        "_update"
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Request.UpdateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Transform.Request.Update.self)
    }
}

extension ElasticElasticsearchContracts8.Transform {
    public enum Request {}
}

extension ElasticElasticsearchContracts8.Transform.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetTransformIdQuery: Hashable, Sendable, Form.Coded {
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

extension ElasticElasticsearchContracts8.Transform.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var deferValidation: Bool?
        public var timeout: String?

        public init(deferValidation: Bool? = nil, timeout: String? = nil) {
            self.deferValidation = deferValidation
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var dest: Elastic.Elasticsearch.TransformDestination
        public var source: Elastic.Elasticsearch.TransformSource
        public var description: String?
        public var frequency: Elastic.Elasticsearch.Duration?
        public var latest: Elastic.Elasticsearch.TransformLatest?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var pivot: Elastic.Elasticsearch.TransformPivot?
        public var retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer?
        public var settings: Elastic.Elasticsearch.TransformSettings?
        public var sync: Elastic.Elasticsearch.TransformSyncContainer?

        public init(
            dest: Elastic.Elasticsearch.TransformDestination,
            source: Elastic.Elasticsearch.TransformSource,
            description: String? = nil,
            frequency: Elastic.Elasticsearch.Duration? = nil,
            latest: Elastic.Elasticsearch.TransformLatest? = nil,
            meta: [String: JSON]? = nil,
            pivot: Elastic.Elasticsearch.TransformPivot? = nil,
            retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer? = nil,
            settings: Elastic.Elasticsearch.TransformSettings? = nil,
            sync: Elastic.Elasticsearch.TransformSyncContainer? = nil
        ) {
            self.dest = dest
            self.source = source
            self.description = description
            self.frequency = frequency
            self.latest = latest
            self.meta = meta
            self.pivot = pivot
            self.retentionPolicy = retentionPolicy
            self.settings = settings
            self.sync = sync
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?
        public var deleteDestIndex: Bool?
        public var timeout: String?

        public init(force: Bool? = nil, deleteDestIndex: Bool? = nil, timeout: String? = nil) {
            self.force = force
            self.deleteDestIndex = deleteDestIndex
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Request {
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

extension ElasticElasticsearchContracts8.Transform.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResetQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?
        public var timeout: String?

        public init(force: Bool? = nil, timeout: String? = nil) {
            self.force = force
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ScheduleNowQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?
        public var `defer`: Bool?

        public init(timeout: String? = nil, defer: Bool? = nil) {
            self.timeout = timeout
            self.`defer` = `defer`
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StartQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?
        public var from: String?
        public var initialDelay: String?

        public init(timeout: String? = nil, from: String? = nil, initialDelay: String? = nil) {
            self.timeout = timeout
            self.from = from
            self.initialDelay = initialDelay
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StopQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var force: Bool?
        public var timeout: String?
        public var waitForCheckpoint: Bool?
        public var waitForCompletion: Bool?

        public init(allowNoMatch: Bool? = nil, force: Bool? = nil, timeout: String? = nil, waitForCheckpoint: Bool? = nil, waitForCompletion: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
            self.force = force
            self.timeout = timeout
            self.waitForCheckpoint = waitForCheckpoint
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var deferValidation: Bool?
        public var timeout: String?

        public init(deferValidation: Bool? = nil, timeout: String? = nil) {
            self.deferValidation = deferValidation
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var dest: Elastic.Elasticsearch.TransformDestination?
        public var description: String?
        public var frequency: Elastic.Elasticsearch.Duration?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var source: Elastic.Elasticsearch.TransformSource?
        public var settings: Elastic.Elasticsearch.TransformSettings?
        public var sync: Elastic.Elasticsearch.TransformSyncContainer?
        public var retentionPolicy: ElasticElasticsearchContracts8.Transform.Request.Update.RetentionPolicy?

        public init(
            dest: Elastic.Elasticsearch.TransformDestination? = nil,
            description: String? = nil,
            frequency: Elastic.Elasticsearch.Duration? = nil,
            meta: [String: JSON]? = nil,
            source: Elastic.Elasticsearch.TransformSource? = nil,
            settings: Elastic.Elasticsearch.TransformSettings? = nil,
            sync: Elastic.Elasticsearch.TransformSyncContainer? = nil,
            retentionPolicy: ElasticElasticsearchContracts8.Transform.Request.Update.RetentionPolicy? = nil
        ) {
            self.dest = dest
            self.description = description
            self.frequency = frequency
            self.meta = meta
            self.source = source
            self.settings = settings
            self.sync = sync
            self.retentionPolicy = retentionPolicy
        }
    }
}

extension ElasticElasticsearchContracts8.Transform {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Transform.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTransformId: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var transforms: [Elastic.Elasticsearch.TransformGetTransformTransformSummary]

        public init(count: Int64, transforms: [Elastic.Elasticsearch.TransformGetTransformTransformSummary]) {
            self.count = count
            self.transforms = transforms
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var transforms: [Elastic.Elasticsearch.TransformGetTransformTransformSummary]

        public init(count: Int64, transforms: [Elastic.Elasticsearch.TransformGetTransformTransformSummary]) {
            self.count = count
            self.transforms = transforms
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var createTime: Int64
        public var dest: Elastic.Elasticsearch.TransformDestination
        public var id: String
        public var settings: Elastic.Elasticsearch.TransformSettings
        public var source: Elastic.Elasticsearch.ReindexSource
        public var version: String
        public var authorization: Elastic.Elasticsearch.MlTransformAuthorization?
        public var description: String?
        public var frequency: Elastic.Elasticsearch.Duration?
        public var latest: Elastic.Elasticsearch.TransformLatest?
        public var pivot: Elastic.Elasticsearch.TransformPivot?
        public var retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer?
        public var sync: Elastic.Elasticsearch.TransformSyncContainer?
        @Named("_meta")
        public var meta: [String: JSON]?

        @inline(never)
        public init(
            createTime: Int64,
            dest: Elastic.Elasticsearch.TransformDestination,
            id: String,
            settings: Elastic.Elasticsearch.TransformSettings,
            source: Elastic.Elasticsearch.ReindexSource,
            version: String,
            authorization: Elastic.Elasticsearch.MlTransformAuthorization? = nil,
            description: String? = nil,
            frequency: Elastic.Elasticsearch.Duration? = nil,
            latest: Elastic.Elasticsearch.TransformLatest? = nil,
            pivot: Elastic.Elasticsearch.TransformPivot? = nil,
            retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer? = nil,
            sync: Elastic.Elasticsearch.TransformSyncContainer? = nil,
            meta: [String: JSON]? = nil
        ) {
            self.createTime = createTime
            self.dest = dest
            self.id = id
            self.settings = settings
            self.source = source
            self.version = version
            self.authorization = authorization
            self.description = description
            self.frequency = frequency
            self.latest = latest
            self.pivot = pivot
            self.retentionPolicy = retentionPolicy
            self.sync = sync
            self.meta = meta
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Request.Update.RetentionPolicy {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .transformRetentionPolicyContainer(try Elastic.Elasticsearch.TransformRetentionPolicyContainer.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .transformRetentionPolicyContainer(let value): try Elastic.Elasticsearch.TransformRetentionPolicyContainer.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts8.Transform.Request.Update {
    public enum RetentionPolicy: Hashable, Sendable, JSON.Coded {
        indirect case transformRetentionPolicyContainer(Elastic.Elasticsearch.TransformRetentionPolicyContainer)
        indirect case text(String)
        case other(JSON)
    }
}
