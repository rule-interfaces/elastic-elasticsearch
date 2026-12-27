import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Label {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Values: Values.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.Request.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.Reply.GetName
            func get(
                index: String,
                name: String,
                _ query: ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.Request.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.Reply.GetIndex
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_prometheus/api/v1/label"
        \.name
        "values"
        HTTP.Query.form(ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.Request.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_prometheus"
        \.index
        "api/v1/label"
        \.name
        "values"
        HTTP.Query.form(ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        @Named("match[]")
        public var match: [String]?
        public var start: String?
        public var end: String?
        public var limit: Int64?

        public init(match: [String]? = nil, start: String? = nil, end: String? = nil, limit: Int64? = nil) {
            self.match = match
            self.start = start
            self.end = end
            self.limit = limit
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        @Named("match[]")
        public var match: [String]?
        public var start: String?
        public var end: String?
        public var limit: Int64?

        public init(match: [String]? = nil, start: String? = nil, end: String? = nil, limit: Int64? = nil) {
            self.match = match
            self.start = start
            self.end = end
            self.limit = limit
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetName: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: [String]
        public var warnings: [String]?

        public init(status: String, data: [String], warnings: [String]? = nil) {
            self.status = status
            self.data = data
            self.warnings = warnings
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Label.Values.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: [String]
        public var warnings: [String]?

        public init(status: String, data: [String], warnings: [String]? = nil) {
            self.status = status
            self.data = data
            self.warnings = warnings
        }
    }
}
