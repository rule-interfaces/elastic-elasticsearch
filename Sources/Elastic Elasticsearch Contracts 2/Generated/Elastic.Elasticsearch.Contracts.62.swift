public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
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

extension ElasticElasticsearchContracts2.Ilm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policy: Policy.Interface, Sendable {
        public protocol Interface {
            func get(
                policy: String,
                _ query: ElasticElasticsearchContracts2.Ilm.Policy.Request.GetPolicyQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IlmGetLifecycleLifecycle]
            func replace(
                policy: String,
                _ query: ElasticElasticsearchContracts2.Ilm.Policy.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts2.Ilm.Policy.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                policy: String,
                _ query: ElasticElasticsearchContracts2.Ilm.Policy.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(_ query: ElasticElasticsearchContracts2.Ilm.Policy.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IlmGetLifecycleLifecycle]
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm.Policy: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Ilm.Policy.GetPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ilm/policy"
        \.policy
        HTTP.Query.form(ElasticElasticsearchContracts2.Ilm.Policy.Request.GetPolicyQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Ilm.Policy.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ilm/policy"
        \.policy
        HTTP.Query.form(ElasticElasticsearchContracts2.Ilm.Policy.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Ilm.Policy.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts2.Ilm.Policy.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ilm/policy"
        \.policy
        HTTP.Query.form(ElasticElasticsearchContracts2.Ilm.Policy.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Ilm.Policy.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ilm/policy"
        HTTP.Query.form(ElasticElasticsearchContracts2.Ilm.Policy.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Ilm.Policy {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Ilm.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetPolicyQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm.Policy.Request {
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

extension ElasticElasticsearchContracts2.Ilm.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var policy: Elastic.Elasticsearch.IlmPolicy?

        @inline(never)
        public init(policy: Elastic.Elasticsearch.IlmPolicy? = nil) {
            self.policy = policy
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm.Policy.Request {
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

extension ElasticElasticsearchContracts2.Ilm.Policy.Request {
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
