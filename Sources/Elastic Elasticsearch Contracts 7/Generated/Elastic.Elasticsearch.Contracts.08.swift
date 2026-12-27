public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Authenticate.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Authenticate: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Authenticate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/_authenticate"
    }
}

extension ElasticElasticsearchContracts7.Security.Authenticate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Authenticate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var authenticationRealm: Elastic.Elasticsearch.SecurityRealmInfo
        public var lookupRealm: Elastic.Elasticsearch.SecurityRealmInfo
        public var metadata: [String: JSON]
        public var roles: [String]
        public var username: String
        public var enabled: Bool
        public var authenticationType: String
        public var apiKey: Elastic.Elasticsearch.SecurityAuthenticateAuthenticateApiKey?
        public var email: ElasticElasticsearchContracts7.Security.Authenticate.Reply.Get.Email?
        public var fullName: ElasticElasticsearchContracts7.Security.Authenticate.Reply.Get.FullName?
        public var token: Elastic.Elasticsearch.SecurityAuthenticateToken?

        public init(
            authenticationRealm: Elastic.Elasticsearch.SecurityRealmInfo,
            lookupRealm: Elastic.Elasticsearch.SecurityRealmInfo,
            metadata: [String: JSON],
            roles: [String],
            username: String,
            enabled: Bool,
            authenticationType: String,
            apiKey: Elastic.Elasticsearch.SecurityAuthenticateAuthenticateApiKey? = nil,
            email: ElasticElasticsearchContracts7.Security.Authenticate.Reply.Get.Email? = nil,
            fullName: ElasticElasticsearchContracts7.Security.Authenticate.Reply.Get.FullName? = nil,
            token: Elastic.Elasticsearch.SecurityAuthenticateToken? = nil
        ) {
            self.authenticationRealm = authenticationRealm
            self.lookupRealm = lookupRealm
            self.metadata = metadata
            self.roles = roles
            self.username = username
            self.enabled = enabled
            self.authenticationType = authenticationType
            self.apiKey = apiKey
            self.email = email
            self.fullName = fullName
            self.token = token
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Authenticate.Reply.Get.Email {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts7.Security.Authenticate.Reply.Get.FullName {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .typesName(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .typesName(let value): try String.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts7.Security.Authenticate.Reply.Get {
    public enum Email: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts7.Security.Authenticate.Reply.Get {
    public enum FullName: Hashable, Sendable, JSON.Coded {
        indirect case typesName(String)
        indirect case text(String)
        case other(JSON)
    }
}
