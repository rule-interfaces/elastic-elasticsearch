public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherIndexResultSummary: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var index: String
        public var created: Bool?
        public var result: Elastic.Elasticsearch.WatcherIndexResultSummary.Result?
        public var version: Int64?
        public var failed: Bool?
        public var message: String?

        public init(
            id: String,
            index: String,
            created: Bool? = nil,
            result: Elastic.Elasticsearch.WatcherIndexResultSummary.Result? = nil,
            version: Int64? = nil,
            failed: Bool? = nil,
            message: String? = nil
        ) {
            self.id = id
            self.index = index
            self.created = created
            self.result = result
            self.version = version
            self.failed = failed
            self.message = message
        }
    }
}

extension Elastic.Elasticsearch.WatcherIndexResultSummary.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "updated": .updated
            case "deleted": .deleted
            case "not_found": .notFound
            case "noop": .noop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .updated: "updated"
        case .deleted: "deleted"
        case .notFound: "not_found"
        case .noop: "noop"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherIndexResultSummary {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}
