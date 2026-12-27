public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherHttpInputResponseResult: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var headers: [String: Elastic.Elasticsearch.WatcherHttpInputResponseResult.Headers]
        public var status: Int64

        public init(body: String, headers: [String: Elastic.Elasticsearch.WatcherHttpInputResponseResult.Headers], status: Int64) {
            self.body = body
            self.headers = headers
            self.status = status
        }
    }
}

extension Elastic.Elasticsearch.WatcherHttpInputResponseResult.Headers {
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

extension Elastic.Elasticsearch.WatcherHttpInputResponseResult {
    public enum Headers: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
