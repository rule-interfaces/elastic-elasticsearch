public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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

extension ElasticElasticsearchContracts5.Ml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeleteExpiredData: DeleteExpiredData.Interface, Sendable {
        public protocol Interface {
            func delete(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request.DeleteJobIdQuery,
                _ request: ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request.DeleteJobId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Reply.DeleteJobId
            func delete(
                _ query: ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request.DeleteQuery2,
                _ request: ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Reply.DeleteQuery
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DeleteExpiredData: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.DeleteExpiredData.DeleteJobId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/_delete_expired_data"
        \.jobId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request.DeleteJobIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request.DeleteJobId.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DeleteExpiredData.DeleteQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/_delete_expired_data"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request.DeleteQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DeleteExpiredData {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteJobIdQuery: Hashable, Sendable, Form.Coded {
        public var requestsPerSecond: Double?
        public var timeout: String?

        public init(requestsPerSecond: Double? = nil, timeout: String? = nil) {
            self.requestsPerSecond = requestsPerSecond
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteJobId: Hashable, Sendable, JSON.Coded {
        public var requestsPerSecond: Double?
        public var timeout: Elastic.Elasticsearch.Duration?

        public init(requestsPerSecond: Double? = nil, timeout: Elastic.Elasticsearch.Duration? = nil) {
            self.requestsPerSecond = requestsPerSecond
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery2: Hashable, Sendable, Form.Coded {
        public var requestsPerSecond: Double?
        public var timeout: String?

        public init(requestsPerSecond: Double? = nil, timeout: String? = nil) {
            self.requestsPerSecond = requestsPerSecond
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteQuery: Hashable, Sendable, JSON.Coded {
        public var requestsPerSecond: Double?
        public var timeout: Elastic.Elasticsearch.Duration?

        public init(requestsPerSecond: Double? = nil, timeout: Elastic.Elasticsearch.Duration? = nil) {
            self.requestsPerSecond = requestsPerSecond
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DeleteExpiredData {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteJobId: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DeleteExpiredData.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteQuery: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}
