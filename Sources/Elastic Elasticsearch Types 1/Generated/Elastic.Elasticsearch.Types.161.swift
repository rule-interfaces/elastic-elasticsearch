public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesDataStreamIndex: Hashable, Sendable, JSON.Coded {
        public var indexName: String
        public var indexUuid: String
        public var ilmPolicy: String?
        public var managedBy: Elastic.Elasticsearch.IndicesDataStreamIndex.ManagedBy?
        public var preferIlm: Bool?
        public var indexMode: Elastic.Elasticsearch.IndicesDataStreamIndex.IndexMode?

        public init(
            indexName: String,
            indexUuid: String,
            ilmPolicy: String? = nil,
            managedBy: Elastic.Elasticsearch.IndicesDataStreamIndex.ManagedBy? = nil,
            preferIlm: Bool? = nil,
            indexMode: Elastic.Elasticsearch.IndicesDataStreamIndex.IndexMode? = nil
        ) {
            self.indexName = indexName
            self.indexUuid = indexUuid
            self.ilmPolicy = ilmPolicy
            self.managedBy = managedBy
            self.preferIlm = preferIlm
            self.indexMode = indexMode
        }
    }
}

extension Elastic.Elasticsearch.IndicesDataStreamIndex.ManagedBy {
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

extension Elastic.Elasticsearch.IndicesDataStreamIndex.IndexMode {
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

extension Elastic.Elasticsearch.IndicesDataStreamIndex {
    public enum ManagedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexLifecycleManagement
        case dataStreamLifecycle
        case unmanaged
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesDataStreamIndex {
    public enum IndexMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case timeSeries
        case logsdb
        case lookup
        case other(String)
    }
}
