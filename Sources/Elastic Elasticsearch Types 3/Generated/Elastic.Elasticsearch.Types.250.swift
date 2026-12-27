public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherIndexAction: Hashable, Sendable, JSON.Coded {
        public var index: String?
        public var docId: String?
        public var refresh: Elastic.Elasticsearch.WatcherIndexAction.Refresh?
        public var opType: Elastic.Elasticsearch.WatcherIndexAction.OpType?
        public var timeout: Elastic.Elasticsearch.Duration?
        public var executionTimeField: String?

        public init(
            index: String? = nil,
            docId: String? = nil,
            refresh: Elastic.Elasticsearch.WatcherIndexAction.Refresh? = nil,
            opType: Elastic.Elasticsearch.WatcherIndexAction.OpType? = nil,
            timeout: Elastic.Elasticsearch.Duration? = nil,
            executionTimeField: String? = nil
        ) {
            self.index = index
            self.docId = docId
            self.refresh = refresh
            self.opType = opType
            self.timeout = timeout
            self.executionTimeField = executionTimeField
        }
    }
}

extension Elastic.Elasticsearch.WatcherIndexAction.Refresh {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            case "wait_for": .waitFor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .waitFor: "wait_for"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherIndexAction.OpType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "index": .index
            case "create": .create
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .index: "index"
        case .create: "create"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherIndexAction {
    public enum Refresh: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor
        case other(String)
    }
}

extension Elastic.Elasticsearch.WatcherIndexAction {
    public enum OpType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case index
        case create
        case other(String)
    }
}
