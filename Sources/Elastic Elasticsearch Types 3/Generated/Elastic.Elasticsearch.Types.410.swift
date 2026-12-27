public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherIndexResult: Hashable, Sendable, JSON.Coded {
        public var response: Elastic.Elasticsearch.WatcherIndexResult.Response?
        public var request: Elastic.Elasticsearch.WatcherIndexResultRequestSummary?

        public init(response: Elastic.Elasticsearch.WatcherIndexResult.Response? = nil, request: Elastic.Elasticsearch.WatcherIndexResultRequestSummary? = nil) {
            self.response = response
            self.request = request
        }
    }
}

extension Elastic.Elasticsearch.WatcherIndexResult.Response {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Elastic.Elasticsearch.has(json, ["id", "index"]) { return .watcherIndexResultSummary(try Elastic.Elasticsearch.WatcherIndexResultSummary.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.WatcherIndexResultSummary.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .watcherIndexResultSummary(let value): try Elastic.Elasticsearch.WatcherIndexResultSummary.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.WatcherIndexResultSummary.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.WatcherIndexResult {
    public enum Response: Hashable, Sendable, JSON.Coded {
        indirect case watcherIndexResultSummary(Elastic.Elasticsearch.WatcherIndexResultSummary)
        indirect case list([Elastic.Elasticsearch.WatcherIndexResultSummary])
        case other(JSON)
    }
}
