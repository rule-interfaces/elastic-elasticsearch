public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorConnector: Hashable, Sendable, JSON.Coded {
        public var configuration: [String: Elastic.Elasticsearch.ConnectorConnectorConfigProperties]
        public var customScheduling: [String: Elastic.Elasticsearch.ConnectorCustomScheduling]
        public var deleted: Bool
        public var filtering: [Elastic.Elasticsearch.ConnectorFilteringConfig]
        public var isNative: Bool
        public var scheduling: Elastic.Elasticsearch.ConnectorSchedulingConfiguration
        public var status: Elastic.Elasticsearch.ConnectorConnector.Status
        public var syncNow: Bool
        public var apiKeyId: String?
        public var apiKeySecretId: String?
        public var description: String?
        public var error: Elastic.Elasticsearch.ConnectorConnector.Error?
        public var features: Elastic.Elasticsearch.ConnectorConnectorFeatures?
        public var id: String?
        public var indexName: Elastic.Elasticsearch.ConnectorConnector.IndexName?
        public var language: String?
        public var lastAccessControlSyncError: String?
        public var lastAccessControlSyncScheduledAt: Elastic.Elasticsearch.DateTime?
        public var lastAccessControlSyncStatus: Elastic.Elasticsearch.ConnectorConnector.LastAccessControlSyncStatus?
        public var lastDeletedDocumentCount: Int64?
        public var lastIncrementalSyncScheduledAt: Elastic.Elasticsearch.DateTime?
        public var lastIndexedDocumentCount: Int64?
        public var lastSeen: Elastic.Elasticsearch.DateTime?
        public var lastSyncError: String?
        public var lastSyncScheduledAt: Elastic.Elasticsearch.DateTime?
        public var lastSyncStatus: Elastic.Elasticsearch.ConnectorConnector.LastSyncStatus?
        public var lastSynced: Elastic.Elasticsearch.DateTime?
        public var name: String?
        public var pipeline: Elastic.Elasticsearch.ConnectorIngestPipelineParams?
        public var serviceType: String?
        public var syncCursor: JSON?

        @inline(never)
        public init(
            configuration: [String: Elastic.Elasticsearch.ConnectorConnectorConfigProperties],
            customScheduling: [String: Elastic.Elasticsearch.ConnectorCustomScheduling],
            deleted: Bool,
            filtering: [Elastic.Elasticsearch.ConnectorFilteringConfig],
            isNative: Bool,
            scheduling: Elastic.Elasticsearch.ConnectorSchedulingConfiguration,
            status: Elastic.Elasticsearch.ConnectorConnector.Status,
            syncNow: Bool,
            apiKeyId: String? = nil,
            apiKeySecretId: String? = nil,
            description: String? = nil,
            error: Elastic.Elasticsearch.ConnectorConnector.Error? = nil,
            features: Elastic.Elasticsearch.ConnectorConnectorFeatures? = nil,
            id: String? = nil,
            indexName: Elastic.Elasticsearch.ConnectorConnector.IndexName? = nil,
            language: String? = nil,
            lastAccessControlSyncError: String? = nil,
            lastAccessControlSyncScheduledAt: Elastic.Elasticsearch.DateTime? = nil,
            lastAccessControlSyncStatus: Elastic.Elasticsearch.ConnectorConnector.LastAccessControlSyncStatus? = nil,
            lastDeletedDocumentCount: Int64? = nil,
            lastIncrementalSyncScheduledAt: Elastic.Elasticsearch.DateTime? = nil,
            lastIndexedDocumentCount: Int64? = nil,
            lastSeen: Elastic.Elasticsearch.DateTime? = nil,
            lastSyncError: String? = nil,
            lastSyncScheduledAt: Elastic.Elasticsearch.DateTime? = nil,
            lastSyncStatus: Elastic.Elasticsearch.ConnectorConnector.LastSyncStatus? = nil,
            lastSynced: Elastic.Elasticsearch.DateTime? = nil,
            name: String? = nil,
            pipeline: Elastic.Elasticsearch.ConnectorIngestPipelineParams? = nil,
            serviceType: String? = nil,
            syncCursor: JSON? = nil
        ) {
            self.configuration = configuration
            self.customScheduling = customScheduling
            self.deleted = deleted
            self.filtering = filtering
            self.isNative = isNative
            self.scheduling = scheduling
            self.status = status
            self.syncNow = syncNow
            self.apiKeyId = apiKeyId
            self.apiKeySecretId = apiKeySecretId
            self.description = description
            self.error = error
            self.features = features
            self.id = id
            self.indexName = indexName
            self.language = language
            self.lastAccessControlSyncError = lastAccessControlSyncError
            self.lastAccessControlSyncScheduledAt = lastAccessControlSyncScheduledAt
            self.lastAccessControlSyncStatus = lastAccessControlSyncStatus
            self.lastDeletedDocumentCount = lastDeletedDocumentCount
            self.lastIncrementalSyncScheduledAt = lastIncrementalSyncScheduledAt
            self.lastIndexedDocumentCount = lastIndexedDocumentCount
            self.lastSeen = lastSeen
            self.lastSyncError = lastSyncError
            self.lastSyncScheduledAt = lastSyncScheduledAt
            self.lastSyncStatus = lastSyncStatus
            self.lastSynced = lastSynced
            self.name = name
            self.pipeline = pipeline
            self.serviceType = serviceType
            self.syncCursor = syncCursor
        }
    }
}

extension Elastic.Elasticsearch.ConnectorConnector.Error {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.ConnectorConnector.IndexName {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .typesIndexName(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typesIndexName(let value): try String.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.ConnectorConnector.LastAccessControlSyncStatus {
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

extension Elastic.Elasticsearch.ConnectorConnector.LastSyncStatus {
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

extension Elastic.Elasticsearch.ConnectorConnector.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "needs_configuration": .needsConfiguration
            case "configured": .configured
            case "connected": .connected
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .needsConfiguration: "needs_configuration"
        case .configured: "configured"
        case .connected: "connected"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ConnectorConnector {
    public enum Error: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.ConnectorConnector {
    public enum IndexName: Hashable, Sendable, JSON.Coded {
        indirect case typesIndexName(String)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.ConnectorConnector {
    public enum LastAccessControlSyncStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Elastic.Elasticsearch.ConnectorConnector {
    public enum LastSyncStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Elastic.Elasticsearch.ConnectorConnector {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case needsConfiguration
        case configured
        case connected
        case error
        case other(String)
    }
}
