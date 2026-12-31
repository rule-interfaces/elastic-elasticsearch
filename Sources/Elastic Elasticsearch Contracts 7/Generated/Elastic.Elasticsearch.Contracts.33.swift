import Coder_Macros
public import Elastic_Elasticsearch_Types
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

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts7.Security.Settings.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Settings.Reply.Get
            func replace(
                _ query: ElasticElasticsearchContracts7.Security.Settings.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts7.Security.Settings.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Settings.Reply.Replace
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Settings: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/settings"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Settings.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/settings"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Settings.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Settings.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Settings {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Settings.Request {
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

extension ElasticElasticsearchContracts7.Security.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var security: Elastic.Elasticsearch.SecuritySecuritySettings?
        @Named("security-profile")
        public var securityProfile: Elastic.Elasticsearch.SecuritySecuritySettings?
        @Named("security-tokens")
        public var securityTokens: Elastic.Elasticsearch.SecuritySecuritySettings?

        @inline(never)
        public init(
            security: Elastic.Elasticsearch.SecuritySecuritySettings? = nil,
            securityProfile: Elastic.Elasticsearch.SecuritySecuritySettings? = nil,
            securityTokens: Elastic.Elasticsearch.SecuritySecuritySettings? = nil
        ) {
            self.security = security
            self.securityProfile = securityProfile
            self.securityTokens = securityTokens
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Settings {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var security: Elastic.Elasticsearch.SecuritySecuritySettings
        @Named("security-profile")
        public var securityProfile: Elastic.Elasticsearch.SecuritySecuritySettings
        @Named("security-tokens")
        public var securityTokens: Elastic.Elasticsearch.SecuritySecuritySettings

        @inline(never)
        public init(
            security: Elastic.Elasticsearch.SecuritySecuritySettings,
            securityProfile: Elastic.Elasticsearch.SecuritySecuritySettings,
            securityTokens: Elastic.Elasticsearch.SecuritySecuritySettings
        ) {
            self.security = security
            self.securityProfile = securityProfile
            self.securityTokens = securityTokens
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool

        public init(acknowledged: Bool) {
            self.acknowledged = acknowledged
        }
    }
}
