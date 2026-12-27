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

extension ElasticElasticsearchContracts6.Prometheus.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Series: Series.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Reply.CallAsFunctionQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Reply.GetIndex
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues.CallAsFunctionIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Reply.CallAsFunctionIndex
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_prometheus/api/v1/series"
        HTTP.Query.form(ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_prometheus/api/v1/series"
        HTTP.Query.form(ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_prometheus"
        \.index
        "api/v1/series"
        HTTP.Query.form(ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_prometheus"
        \.index
        "api/v1/series"
        HTTP.Query.form(ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues.CallAsFunctionIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("match[]")
        public var match: [String]
        public var start: String?
        public var end: String?
        public var limit: Int64?

        public init(match: [String], start: String? = nil, end: String? = nil, limit: Int64? = nil) {
            self.match = match
            self.start = start
            self.end = end
            self.limit = limit
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("match[]")
        public var match: [String]
        public var start: String?
        public var end: String?
        public var limit: Int64?

        public init(match: [String], start: String? = nil, end: String? = nil, limit: Int64? = nil) {
            self.match = match
            self.start = start
            self.end = end
            self.limit = limit
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        @Named("match[]")
        public var match: [String]
        public var start: String?
        public var end: String?
        public var limit: Int64?

        public init(match: [String], start: String? = nil, end: String? = nil, limit: Int64? = nil) {
            self.match = match
            self.start = start
            self.end = end
            self.limit = limit
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        @Named("match[]")
        public var match: [String]
        public var start: String?
        public var end: String?
        public var limit: Int64?

        public init(match: [String], start: String? = nil, end: String? = nil, limit: Int64? = nil) {
            self.match = match
            self.start = start
            self.end = end
            self.limit = limit
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: [[String: String]]
        public var warnings: [String]?

        public init(status: String, data: [[String: String]], warnings: [String]? = nil) {
            self.status = status
            self.data = data
            self.warnings = warnings
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: [[String: String]]
        public var warnings: [String]?

        public init(status: String, data: [[String: String]], warnings: [String]? = nil) {
            self.status = status
            self.data = data
            self.warnings = warnings
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: [[String: String]]
        public var warnings: [String]?

        public init(status: String, data: [[String: String]], warnings: [String]? = nil) {
            self.status = status
            self.data = data
            self.warnings = warnings
        }
    }
}

extension ElasticElasticsearchContracts6.Prometheus.Api.V1.Series.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var data: [[String: String]]
        public var warnings: [String]?

        public init(status: String, data: [[String: String]], warnings: [String]? = nil) {
            self.status = status
            self.data = data
            self.warnings = warnings
        }
    }
}
