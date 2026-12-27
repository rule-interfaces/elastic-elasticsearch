public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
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

extension ElasticElasticsearchContracts6.Prometheus.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Reply.CallAsFunctionQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Reply.GetIndex
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues.CallAsFunctionIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Reply.CallAsFunctionIndex
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_prometheus/api/v1/query"
        HTTP.Query.form(ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_prometheus/api/v1/query"
        HTTP.Query.form(ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_prometheus"
        \.index
        "api/v1/query"
        HTTP.Query.form(ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_prometheus"
        \.index
        "api/v1/query"
        HTTP.Query.form(ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues.CallAsFunctionIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var time: String?
        public var limit: Int64?
        public var timeout: String?

        public init(query: String, time: String? = nil, limit: Int64? = nil, timeout: String? = nil) {
            self.query = query
            self.time = time
            self.limit = limit
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var time: String?
        public var limit: Int64?
        public var timeout: String?

        public init(query: String, time: String? = nil, limit: Int64? = nil, timeout: String? = nil) {
            self.query = query
            self.time = time
            self.limit = limit
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var time: String?
        public var limit: Int64?
        public var timeout: String?

        public init(query: String, time: String? = nil, limit: Int64? = nil, timeout: String? = nil) {
            self.query = query
            self.time = time
            self.limit = limit
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var time: String?
        public var limit: Int64?
        public var timeout: String?

        public init(query: String, time: String? = nil, limit: Int64? = nil, timeout: String? = nil) {
            self.query = query
            self.time = time
            self.limit = limit
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: Elastic.Elasticsearch.PrometheusQueryResult
        public var warnings: [String]?

        public init(status: String, data: Elastic.Elasticsearch.PrometheusQueryResult, warnings: [String]? = nil) {
            self.status = status
            self.data = data
            self.warnings = warnings
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: Elastic.Elasticsearch.PrometheusQueryResult
        public var warnings: [String]?

        public init(status: String, data: Elastic.Elasticsearch.PrometheusQueryResult, warnings: [String]? = nil) {
            self.status = status
            self.data = data
            self.warnings = warnings
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: Elastic.Elasticsearch.PrometheusQueryResult
        public var warnings: [String]?

        public init(status: String, data: Elastic.Elasticsearch.PrometheusQueryResult, warnings: [String]? = nil) {
            self.status = status
            self.data = data
            self.warnings = warnings
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: Elastic.Elasticsearch.PrometheusQueryResult
        public var warnings: [String]?

        public init(status: String, data: Elastic.Elasticsearch.PrometheusQueryResult, warnings: [String]? = nil) {
            self.status = status
            self.data = data
            self.warnings = warnings
        }
    }
}
