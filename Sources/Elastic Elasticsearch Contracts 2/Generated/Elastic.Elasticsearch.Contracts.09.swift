public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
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

extension ElasticElasticsearchContracts2.Connector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SyncJob: SyncJob.Interface, Sendable {
        public protocol Interface {
            var cancel: ElasticElasticsearchContracts2.Connector.SyncJob.Cancel { get }
            var checkIn: ElasticElasticsearchContracts2.Connector.SyncJob.CheckIn { get }
            var claim: ElasticElasticsearchContracts2.Connector.SyncJob.Claim { get }
            var error: ElasticElasticsearchContracts2.Connector.SyncJob.Error { get }
            var stats: ElasticElasticsearchContracts2.Connector.SyncJob.Stats { get }
            func get(connectorSyncJobId: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ConnectorConnectorSyncJob
            func delete(connectorSyncJobId: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func list(
                _ query: ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.SyncJob.Reply.List
            func create(
                _ request: ElasticElasticsearchContracts2.Connector.SyncJob.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Connector.SyncJob.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_connector/_sync_job"
        \.connectorSyncJobId
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_connector/_sync_job"
        \.connectorSyncJobId
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_connector/_sync_job"
        HTTP.Query.form(ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_connector/_sync_job"
        HTTP.Body.json(ElasticElasticsearchContracts2.Connector.SyncJob.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var size: Int64?
        public var status: ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.Status?
        public var connectorId: String?
        public var jobType: ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType?

        public init(
            from: Int64? = nil,
            size: Int64? = nil,
            status: ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.Status? = nil,
            connectorId: String? = nil,
            jobType: ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType? = nil
        ) {
            self.from = from
            self.size = size
            self.status = status
            self.connectorId = connectorId
            self.jobType = jobType
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var jobType: ElasticElasticsearchContracts2.Connector.SyncJob.Request.Create.JobType?
        public var triggerMethod: ElasticElasticsearchContracts2.Connector.SyncJob.Request.Create.TriggerMethod?

        public init(
            id: String,
            jobType: ElasticElasticsearchContracts2.Connector.SyncJob.Request.Create.JobType? = nil,
            triggerMethod: ElasticElasticsearchContracts2.Connector.SyncJob.Request.Create.TriggerMethod? = nil
        ) {
            self.id = id
            self.jobType = jobType
            self.triggerMethod = triggerMethod
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var results: [Elastic.Elasticsearch.ConnectorConnectorSyncJob]

        public init(count: Int64, results: [Elastic.Elasticsearch.ConnectorConnectorSyncJob]) {
            self.count = count
            self.results = results
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType.Choice {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType.List {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType.Choice.fields, node) { return .choice(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case incremental
        case accessControl = "access_control"
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case incremental
        case accessControl = "access_control"
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceling
        case canceled
        case completed
        case error
        case inProgress = "in_progress"
        case pending
        case suspended
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery {
    public indirect enum JobType: Hashable, Sendable, Form.Coded {
        case choice(ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType.Choice)
        case list([ElasticElasticsearchContracts2.Connector.SyncJob.Request.ListQuery.JobType.List])
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request.Create.JobType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "incremental": .incremental
            case "access_control": .accessControl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .incremental: "incremental"
        case .accessControl: "access_control"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request.Create.TriggerMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on_demand": .onDemand
            case "scheduled": .scheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onDemand: "on_demand"
        case .scheduled: "scheduled"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request.Create {
    public enum JobType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case incremental
        case accessControl
        case other(String)
    }
}

extension ElasticElasticsearchContracts2.Connector.SyncJob.Request.Create {
    public enum TriggerMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onDemand
        case scheduled
        case other(String)
    }
}
