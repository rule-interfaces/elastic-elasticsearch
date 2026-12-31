import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesDataStream: Hashable, Sendable, JSON.Coded {
        public var generation: Int64
        public var hidden: Bool
        public var nextGenerationManagedBy: Elastic.Elasticsearch.IndicesDataStream.NextGenerationManagedBy
        public var preferIlm: Bool
        public var indices: [Elastic.Elasticsearch.IndicesDataStreamIndex]
        public var name: String
        public var rolloverOnWrite: Bool
        public var settings: Elastic.Elasticsearch.IndicesIndexSettings
        public var status: Elastic.Elasticsearch.IndicesDataStream.Status
        public var timestampField: Elastic.Elasticsearch.IndicesDataStreamTimestampField
        @Named("_meta")
        public var meta: [String: JSON]?
        public var allowCustomRouting: Bool?
        public var failureStore: Elastic.Elasticsearch.IndicesFailureStore?
        public var ilmPolicy: String?
        public var lifecycle: Elastic.Elasticsearch.IndicesDataStreamLifecycleWithRollover?
        public var minimumLifecycleEnabled: Bool?
        public var replicated: Bool?
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping?
        public var system: Bool?
        public var template: String?
        public var indexMode: Elastic.Elasticsearch.IndicesDataStream.IndexMode?

        @inline(never)
        public init(
            generation: Int64,
            hidden: Bool,
            nextGenerationManagedBy: Elastic.Elasticsearch.IndicesDataStream.NextGenerationManagedBy,
            preferIlm: Bool,
            indices: [Elastic.Elasticsearch.IndicesDataStreamIndex],
            name: String,
            rolloverOnWrite: Bool,
            settings: Elastic.Elasticsearch.IndicesIndexSettings,
            status: Elastic.Elasticsearch.IndicesDataStream.Status,
            timestampField: Elastic.Elasticsearch.IndicesDataStreamTimestampField,
            meta: [String: JSON]? = nil,
            allowCustomRouting: Bool? = nil,
            failureStore: Elastic.Elasticsearch.IndicesFailureStore? = nil,
            ilmPolicy: String? = nil,
            lifecycle: Elastic.Elasticsearch.IndicesDataStreamLifecycleWithRollover? = nil,
            minimumLifecycleEnabled: Bool? = nil,
            replicated: Bool? = nil,
            mappings: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            system: Bool? = nil,
            template: String? = nil,
            indexMode: Elastic.Elasticsearch.IndicesDataStream.IndexMode? = nil
        ) {
            self.generation = generation
            self.hidden = hidden
            self.nextGenerationManagedBy = nextGenerationManagedBy
            self.preferIlm = preferIlm
            self.indices = indices
            self.name = name
            self.rolloverOnWrite = rolloverOnWrite
            self.settings = settings
            self.status = status
            self.timestampField = timestampField
            self.meta = meta
            self.allowCustomRouting = allowCustomRouting
            self.failureStore = failureStore
            self.ilmPolicy = ilmPolicy
            self.lifecycle = lifecycle
            self.minimumLifecycleEnabled = minimumLifecycleEnabled
            self.replicated = replicated
            self.mappings = mappings
            self.system = system
            self.template = template
            self.indexMode = indexMode
        }
    }
}

extension Elastic.Elasticsearch.IndicesDataStream.NextGenerationManagedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Index Lifecycle Management": .indexLifecycleManagement
            case "Data stream lifecycle": .dataStreamLifecycle
            case "Unmanaged": .unmanaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexLifecycleManagement: "Index Lifecycle Management"
        case .dataStreamLifecycle: "Data stream lifecycle"
        case .unmanaged: "Unmanaged"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesDataStream.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "green": .green
            case "GREEN": .green2
            case "yellow": .yellow
            case "YELLOW": .yellow2
            case "red": .red
            case "RED": .red2
            case "unknown": .unknown
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .green: "green"
        case .green2: "GREEN"
        case .yellow: "yellow"
        case .yellow2: "YELLOW"
        case .red: "red"
        case .red2: "RED"
        case .unknown: "unknown"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesDataStream.IndexMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "time_series": .timeSeries
            case "logsdb": .logsdb
            case "lookup": .lookup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .timeSeries: "time_series"
        case .logsdb: "logsdb"
        case .lookup: "lookup"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesDataStream {
    public enum NextGenerationManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexLifecycleManagement
        case dataStreamLifecycle
        case unmanaged
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesDataStream {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case green
        case green2
        case yellow
        case yellow2
        case red
        case red2
        case unknown
        case unavailable
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesDataStream {
    public enum IndexMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case timeSeries
        case logsdb
        case lookup
        case other(String)
    }
}
