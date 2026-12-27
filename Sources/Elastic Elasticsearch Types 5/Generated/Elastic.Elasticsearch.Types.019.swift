public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorConnectorSyncJob: Hashable, Sendable, JSON.Coded {
        public var connector: Elastic.Elasticsearch.ConnectorSyncJobConnectorReference
        public var createdAt: Elastic.Elasticsearch.DateTime
        public var deletedDocumentCount: Int64
        public var id: String
        public var indexedDocumentCount: Int64
        public var indexedDocumentVolume: Int64
        public var jobType: Elastic.Elasticsearch.ConnectorConnectorSyncJob.JobType
        public var metadata: [String: JSON]
        public var status: Elastic.Elasticsearch.ConnectorConnectorSyncJob.Status
        public var totalDocumentCount: Int64
        public var triggerMethod: Elastic.Elasticsearch.ConnectorConnectorSyncJob.TriggerMethod
        public var cancelationRequestedAt: Elastic.Elasticsearch.DateTime?
        public var canceledAt: Elastic.Elasticsearch.DateTime?
        public var completedAt: Elastic.Elasticsearch.DateTime?
        public var error: String?
        public var lastSeen: Elastic.Elasticsearch.DateTime?
        public var startedAt: Elastic.Elasticsearch.DateTime?
        public var workerHostname: String?

        public init(
            connector: Elastic.Elasticsearch.ConnectorSyncJobConnectorReference,
            createdAt: Elastic.Elasticsearch.DateTime,
            deletedDocumentCount: Int64,
            id: String,
            indexedDocumentCount: Int64,
            indexedDocumentVolume: Int64,
            jobType: Elastic.Elasticsearch.ConnectorConnectorSyncJob.JobType,
            metadata: [String: JSON],
            status: Elastic.Elasticsearch.ConnectorConnectorSyncJob.Status,
            totalDocumentCount: Int64,
            triggerMethod: Elastic.Elasticsearch.ConnectorConnectorSyncJob.TriggerMethod,
            cancelationRequestedAt: Elastic.Elasticsearch.DateTime? = nil,
            canceledAt: Elastic.Elasticsearch.DateTime? = nil,
            completedAt: Elastic.Elasticsearch.DateTime? = nil,
            error: String? = nil,
            lastSeen: Elastic.Elasticsearch.DateTime? = nil,
            startedAt: Elastic.Elasticsearch.DateTime? = nil,
            workerHostname: String? = nil
        ) {
            self.connector = connector
            self.createdAt = createdAt
            self.deletedDocumentCount = deletedDocumentCount
            self.id = id
            self.indexedDocumentCount = indexedDocumentCount
            self.indexedDocumentVolume = indexedDocumentVolume
            self.jobType = jobType
            self.metadata = metadata
            self.status = status
            self.totalDocumentCount = totalDocumentCount
            self.triggerMethod = triggerMethod
            self.cancelationRequestedAt = cancelationRequestedAt
            self.canceledAt = canceledAt
            self.completedAt = completedAt
            self.error = error
            self.lastSeen = lastSeen
            self.startedAt = startedAt
            self.workerHostname = workerHostname
        }
    }
}

extension Elastic.Elasticsearch.ConnectorConnectorSyncJob.JobType {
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

extension Elastic.Elasticsearch.ConnectorConnectorSyncJob.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceling": .canceling
            case "canceled": .canceled
            case "completed": .completed
            case "error": .error
            case "in_progress": .inProgress
            case "pending": .pending
            case "suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceling: "canceling"
        case .canceled: "canceled"
        case .completed: "completed"
        case .error: "error"
        case .inProgress: "in_progress"
        case .pending: "pending"
        case .suspended: "suspended"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ConnectorConnectorSyncJob.TriggerMethod {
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

extension Elastic.Elasticsearch.ConnectorConnectorSyncJob {
    public enum JobType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case incremental
        case accessControl
        case other(String)
    }
}

extension Elastic.Elasticsearch.ConnectorConnectorSyncJob {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceling
        case canceled
        case completed
        case error
        case inProgress
        case pending
        case suspended
        case other(String)
    }
}

extension Elastic.Elasticsearch.ConnectorConnectorSyncJob {
    public enum TriggerMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onDemand
        case scheduled
        case other(String)
    }
}
