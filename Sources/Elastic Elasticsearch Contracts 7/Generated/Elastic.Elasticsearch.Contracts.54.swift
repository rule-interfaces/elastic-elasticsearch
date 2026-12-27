public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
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

extension ElasticElasticsearchContracts7.Slm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policy: Policy.Interface, Sendable {
        public protocol Interface {
            var execute: ElasticElasticsearchContracts7.Slm.Policy.Execute { get }
            func get(
                policyId: String,
                _ query: ElasticElasticsearchContracts7.Slm.Policy.Request.GetPolicyIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SlmSnapshotLifecycle]
            func replace(
                policyId: String,
                _ query: ElasticElasticsearchContracts7.Slm.Policy.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts7.Slm.Policy.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                policyId: String,
                _ query: ElasticElasticsearchContracts7.Slm.Policy.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(_ query: ElasticElasticsearchContracts7.Slm.Policy.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SlmSnapshotLifecycle]
        }
    }
}

extension ElasticElasticsearchContracts7.Slm.Policy: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Slm.Policy.GetPolicyId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_slm/policy"
        \.policyId
        HTTP.Query.form(ElasticElasticsearchContracts7.Slm.Policy.Request.GetPolicyIdQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Slm.Policy.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_slm/policy"
        \.policyId
        HTTP.Query.form(ElasticElasticsearchContracts7.Slm.Policy.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Slm.Policy.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts7.Slm.Policy.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_slm/policy"
        \.policyId
        HTTP.Query.form(ElasticElasticsearchContracts7.Slm.Policy.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Slm.Policy.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_slm/policy"
        HTTP.Query.form(ElasticElasticsearchContracts7.Slm.Policy.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Slm.Policy {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Slm.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPolicyIdQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts7.Slm.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts7.Slm.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: Elastic.Elasticsearch.SlmConfiguration?
        public var name: String?
        public var repository: String?
        public var retention: Elastic.Elasticsearch.SlmRetention?
        public var schedule: String?

        public init(
            config: Elastic.Elasticsearch.SlmConfiguration? = nil,
            name: String? = nil,
            repository: String? = nil,
            retention: Elastic.Elasticsearch.SlmRetention? = nil,
            schedule: String? = nil
        ) {
            self.config = config
            self.name = name
            self.repository = repository
            self.retention = retention
            self.schedule = schedule
        }
    }
}

extension ElasticElasticsearchContracts7.Slm.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts7.Slm.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}
