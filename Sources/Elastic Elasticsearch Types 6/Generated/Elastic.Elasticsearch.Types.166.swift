public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherExecutionResultTransform: Hashable, Sendable, JSON.Coded {
        public var status: Elastic.Elasticsearch.WatcherExecutionResultTransform.Status
        public var type: Elastic.Elasticsearch.WatcherExecutionResultTransform.TypeValue
        public var payload: [String: JSON]?
        public var search: Elastic.Elasticsearch.WatcherExecutionResultSearchInput?
        public var error: Elastic.Elasticsearch.ErrorCause?
        public var reason: String?

        @inline(never)
        public init(
            status: Elastic.Elasticsearch.WatcherExecutionResultTransform.Status,
            type: Elastic.Elasticsearch.WatcherExecutionResultTransform.TypeValue,
            payload: [String: JSON]? = nil,
            search: Elastic.Elasticsearch.WatcherExecutionResultSearchInput? = nil,
            error: Elastic.Elasticsearch.ErrorCause? = nil,
            reason: String? = nil
        ) {
            self.status = status
            self.type = type
            self.payload = payload
            self.search = search
            self.error = error
            self.reason = reason
        }
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultTransform.Status {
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

extension Elastic.Elasticsearch.WatcherExecutionResultTransform.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "script": .script
            case "search": .search
            case "chain": .chain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .script: "script"
        case .search: "search"
        case .chain: "chain"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultTransform {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failure
        case other(String)
    }
}

extension Elastic.Elasticsearch.WatcherExecutionResultTransform {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case script
        case search
        case chain
        case other(String)
    }
}
