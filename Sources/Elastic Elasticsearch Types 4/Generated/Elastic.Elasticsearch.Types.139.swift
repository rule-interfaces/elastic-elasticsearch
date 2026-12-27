public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReindexRethrottleParentReindexTask: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var cancellable: Bool
        public var cancelled: Bool
        public var description: String
        public var id: Int64
        public var node: String
        public var runningTimeInNanos: Int64
        public var startTimeInMillis: Int64
        public var status: Elastic.Elasticsearch.ReindexRethrottleParentReindexStatus
        public var type: String
        public var headers: [String: Elastic.Elasticsearch.ReindexRethrottleParentReindexTask.Headers]
        public var children: [Elastic.Elasticsearch.ReindexRethrottleReindexTask]?

        public init(
            action: String,
            cancellable: Bool,
            cancelled: Bool,
            description: String,
            id: Int64,
            node: String,
            runningTimeInNanos: Int64,
            startTimeInMillis: Int64,
            status: Elastic.Elasticsearch.ReindexRethrottleParentReindexStatus,
            type: String,
            headers: [String: Elastic.Elasticsearch.ReindexRethrottleParentReindexTask.Headers],
            children: [Elastic.Elasticsearch.ReindexRethrottleReindexTask]? = nil
        ) {
            self.action = action
            self.cancellable = cancellable
            self.cancelled = cancelled
            self.description = description
            self.id = id
            self.node = node
            self.runningTimeInNanos = runningTimeInNanos
            self.startTimeInMillis = startTimeInMillis
            self.status = status
            self.type = type
            self.headers = headers
            self.children = children
        }
    }
}

extension Elastic.Elasticsearch.ReindexRethrottleParentReindexTask.Headers {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.ReindexRethrottleParentReindexTask {
    public enum Headers: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
