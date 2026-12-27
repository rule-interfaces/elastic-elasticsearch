public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherHttpInputRequestDefinition: Hashable, Sendable, JSON.Coded {
        public var auth: Elastic.Elasticsearch.WatcherHttpInputAuthentication?
        public var body: String?
        public var connectionTimeout: Elastic.Elasticsearch.Duration?
        public var headers: [String: String]?
        public var host: String?
        public var method: Elastic.Elasticsearch.WatcherHttpInputRequestDefinition.Method?
        public var params: [String: String]?
        public var path: String?
        public var port: Int64?
        public var proxy: Elastic.Elasticsearch.WatcherHttpInputProxy?
        public var readTimeout: Elastic.Elasticsearch.Duration?
        public var scheme: Elastic.Elasticsearch.WatcherHttpInputRequestDefinition.Scheme?
        public var url: String?

        public init(
            auth: Elastic.Elasticsearch.WatcherHttpInputAuthentication? = nil,
            body: String? = nil,
            connectionTimeout: Elastic.Elasticsearch.Duration? = nil,
            headers: [String: String]? = nil,
            host: String? = nil,
            method: Elastic.Elasticsearch.WatcherHttpInputRequestDefinition.Method? = nil,
            params: [String: String]? = nil,
            path: String? = nil,
            port: Int64? = nil,
            proxy: Elastic.Elasticsearch.WatcherHttpInputProxy? = nil,
            readTimeout: Elastic.Elasticsearch.Duration? = nil,
            scheme: Elastic.Elasticsearch.WatcherHttpInputRequestDefinition.Scheme? = nil,
            url: String? = nil
        ) {
            self.auth = auth
            self.body = body
            self.connectionTimeout = connectionTimeout
            self.headers = headers
            self.host = host
            self.method = method
            self.params = params
            self.path = path
            self.port = port
            self.proxy = proxy
            self.readTimeout = readTimeout
            self.scheme = scheme
            self.url = url
        }
    }
}

extension Elastic.Elasticsearch.WatcherHttpInputRequestDefinition.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "head": .head
            case "get": .get
            case "post": .post
            case "put": .put
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .head: "head"
        case .get: "get"
        case .post: "post"
        case .put: "put"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherHttpInputRequestDefinition.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "https": .https
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .https: "https"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.WatcherHttpInputRequestDefinition {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case head
        case get
        case post
        case put
        case delete
        case other(String)
    }
}

extension Elastic.Elasticsearch.WatcherHttpInputRequestDefinition {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case https
        case other(String)
    }
}
