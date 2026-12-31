public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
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

extension ElasticElasticsearchContracts7.Security.ApiKey {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grant: Grant.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Grant.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Grant: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.ApiKey.Grant.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/api_key/grant"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Grant {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunctionQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunctionQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var apiKey: Elastic.Elasticsearch.SecurityGrantApiKeyGrantApiKey
        public var grantType: ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunction.GrantType
        public var accessToken: String?
        public var clientAuthentication: Elastic.Elasticsearch.SecurityGrantApiKeyGrantApiKeyClientAuthentication?
        public var serviceAccountToken: String?
        public var username: String?
        public var password: String?
        public var runAs: String?

        public init(
            apiKey: Elastic.Elasticsearch.SecurityGrantApiKeyGrantApiKey,
            grantType: ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunction.GrantType,
            accessToken: String? = nil,
            clientAuthentication: Elastic.Elasticsearch.SecurityGrantApiKeyGrantApiKeyClientAuthentication? = nil,
            serviceAccountToken: String? = nil,
            username: String? = nil,
            password: String? = nil,
            runAs: String? = nil
        ) {
            self.apiKey = apiKey
            self.grantType = grantType
            self.accessToken = accessToken
            self.clientAuthentication = clientAuthentication
            self.serviceAccountToken = serviceAccountToken
            self.username = username
            self.password = password
            self.runAs = runAs
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Grant {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Grant.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var id: String
        public var name: String
        public var encoded: String
        public var expiration: Int64?

        public init(apiKey: String, id: String, name: String, encoded: String, expiration: Int64? = nil) {
            self.apiKey = apiKey
            self.id = id
            self.name = name
            self.encoded = encoded
            self.expiration = expiration
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunctionQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunctionQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunction.GrantType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "access_token": .accessToken
            case "password": .password
            case "_user_managed_service_account": .userManagedServiceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessToken: "access_token"
        case .password: "password"
        case .userManagedServiceAccount: "_user_managed_service_account"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunction {
    public enum GrantType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessToken
        case password
        case userManagedServiceAccount
        case other(String)
    }
}
