public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts2.Enrich {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policy: Policy.Interface, Sendable {
        public protocol Interface {
            var execute: ElasticElasticsearchContracts2.Enrich.Policy.Execute { get }
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts2.Enrich.Policy.Request.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Enrich.Policy.Reply.GetName
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts2.Enrich.Policy.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts2.Enrich.Policy.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                name: String,
                _ query: ElasticElasticsearchContracts2.Enrich.Policy.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(_ query: ElasticElasticsearchContracts2.Enrich.Policy.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Enrich.Policy.Reply.GetQuery
        }
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Enrich.Policy.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_enrich/policy"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts2.Enrich.Policy.Request.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_enrich/policy"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts2.Enrich.Policy.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Enrich.Policy.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_enrich/policy"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts2.Enrich.Policy.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_enrich/policy"
        HTTP.Query.form(ElasticElasticsearchContracts2.Enrich.Policy.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var geoMatch: Elastic.Elasticsearch.EnrichPolicy?
        public var match: Elastic.Elasticsearch.EnrichPolicy?
        public var range: Elastic.Elasticsearch.EnrichPolicy?

        public init(geoMatch: Elastic.Elasticsearch.EnrichPolicy? = nil, match: Elastic.Elasticsearch.EnrichPolicy? = nil, range: Elastic.Elasticsearch.EnrichPolicy? = nil) {
            self.geoMatch = geoMatch
            self.match = match
            self.range = range
        }
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetName: Hashable, Sendable, JSON.Coded {
        public var policies: [Elastic.Elasticsearch.EnrichSummary]

        public init(policies: [Elastic.Elasticsearch.EnrichSummary]) {
            self.policies = policies
        }
    }
}

extension ElasticElasticsearchContracts2.Enrich.Policy.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var policies: [Elastic.Elasticsearch.EnrichSummary]

        public init(policies: [Elastic.Elasticsearch.EnrichSummary]) {
            self.policies = policies
        }
    }
}
