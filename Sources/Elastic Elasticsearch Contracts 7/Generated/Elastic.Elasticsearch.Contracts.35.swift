public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: ElasticElasticsearchContracts7.Security.Oauth2.Token.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Oauth2.Token.Reply.Create
            func delete(
                _ request: ElasticElasticsearchContracts7.Security.Oauth2.Token.Request.Delete
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Oauth2.Token.Reply.Delete
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oauth2.Token: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Oauth2.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/oauth2/token"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Oauth2.Token.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Oauth2.Token.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_security/oauth2/token"
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Oauth2.Token.Request.Delete.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Oauth2.Token {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.Oauth2.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var grantType: ElasticElasticsearchContracts7.Security.Oauth2.Token.Request.Create.GrantType?
        public var scope: String?
        public var password: String?
        public var kerberosTicket: String?
        public var refreshToken: String?
        public var serviceAccountToken: String?
        public var username: String?

        public init(
            grantType: ElasticElasticsearchContracts7.Security.Oauth2.Token.Request.Create.GrantType? = nil,
            scope: String? = nil,
            password: String? = nil,
            kerberosTicket: String? = nil,
            refreshToken: String? = nil,
            serviceAccountToken: String? = nil,
            username: String? = nil
        ) {
            self.grantType = grantType
            self.scope = scope
            self.password = password
            self.kerberosTicket = kerberosTicket
            self.refreshToken = refreshToken
            self.serviceAccountToken = serviceAccountToken
            self.username = username
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oauth2.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var refreshToken: String?
        public var realmName: String?
        public var username: String?

        public init(token: String? = nil, refreshToken: String? = nil, realmName: String? = nil, username: String? = nil) {
            self.token = token
            self.refreshToken = refreshToken
            self.realmName = realmName
            self.username = username
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oauth2.Token {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Oauth2.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accessToken: String
        public var expiresIn: Int64
        public var type: String
        public var authentication: Elastic.Elasticsearch.SecurityGetTokenAuthenticatedUser
        public var scope: String?
        public var refreshToken: String?
        public var kerberosAuthenticationResponseToken: String?

        public init(
            accessToken: String,
            expiresIn: Int64,
            type: String,
            authentication: Elastic.Elasticsearch.SecurityGetTokenAuthenticatedUser,
            scope: String? = nil,
            refreshToken: String? = nil,
            kerberosAuthenticationResponseToken: String? = nil
        ) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.type = type
            self.authentication = authentication
            self.scope = scope
            self.refreshToken = refreshToken
            self.kerberosAuthenticationResponseToken = kerberosAuthenticationResponseToken
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oauth2.Token.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errorCount: Int64
        public var invalidatedTokens: Int64
        public var previouslyInvalidatedTokens: Int64
        public var errorDetails: [Elastic.Elasticsearch.ErrorCause]?

        public init(errorCount: Int64, invalidatedTokens: Int64, previouslyInvalidatedTokens: Int64, errorDetails: [Elastic.Elasticsearch.ErrorCause]? = nil) {
            self.errorCount = errorCount
            self.invalidatedTokens = invalidatedTokens
            self.previouslyInvalidatedTokens = previouslyInvalidatedTokens
            self.errorDetails = errorDetails
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oauth2.Token.Request.Create.GrantType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "password": .password
            case "client_credentials": .clientCredentials
            case "_kerberos": .kerberos
            case "refresh_token": .refreshToken
            case "_user_managed_service_account": .userManagedServiceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .password: "password"
        case .clientCredentials: "client_credentials"
        case .kerberos: "_kerberos"
        case .refreshToken: "refresh_token"
        case .userManagedServiceAccount: "_user_managed_service_account"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Oauth2.Token.Request.Create {
    public enum GrantType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case password
        case clientCredentials
        case kerberos
        case refreshToken
        case userManagedServiceAccount
        case other(String)
    }
}
