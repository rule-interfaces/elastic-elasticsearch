public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherExecutionResultInput: Hashable, Sendable, JSON.Coded {
        public var status: Elastic.Elasticsearch.WatcherExecutionResultInput.Status
        public var type: Elastic.Elasticsearch.WatcherExecutionResultInput.TypeValue
        public var payload: [String: JSON]?
        public var search: Elastic.Elasticsearch.WatcherExecutionResultSearchInput?
        public var http: Elastic.Elasticsearch.WatcherExecutionResultHttpInput?
        public var chain: [String: Elastic.Elasticsearch.WatcherExecutionResultInput]?
        public var error: Elastic.Elasticsearch.ErrorCause?

        @inline(never)
        public init(
            status: Elastic.Elasticsearch.WatcherExecutionResultInput.Status,
            type: Elastic.Elasticsearch.WatcherExecutionResultInput.TypeValue,
            payload: [String: JSON]? = nil,
            search: Elastic.Elasticsearch.WatcherExecutionResultSearchInput? = nil,
            http: Elastic.Elasticsearch.WatcherExecutionResultHttpInput? = nil,
            chain: [String: Elastic.Elasticsearch.WatcherExecutionResultInput]? = nil,
            error: Elastic.Elasticsearch.ErrorCause? = nil
        ) {
            self.status = status
            self.type = type
            self.payload = payload
            self.search = search
            self.http = http
            self.chain = chain
            self.error = error
        }
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultInput.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failure": .failure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failure: "failure"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultInput.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "chain": .chain
            case "http": .http
            case "none": .none
            case "search": .search
            case "simple": .simple
            case "transform": .transform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chain: "chain"
        case .http: "http"
        case .none: "none"
        case .search: "search"
        case .simple: "simple"
        case .transform: "transform"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultInput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case other(String)
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultInput {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chain
        case http
        case none
        case search
        case simple
        case transform
        case other(String)
    }
}
