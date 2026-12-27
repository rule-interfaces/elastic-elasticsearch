public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityGetTokenAuthenticatedUser: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: JSON]
        public var roles: [String]
        public var username: String
        public var enabled: Bool
        public var authenticationRealm: Elastic.Elasticsearch.SecurityGetTokenUserRealm
        public var lookupRealm: Elastic.Elasticsearch.SecurityGetTokenUserRealm
        public var authenticationType: String
        public var email: Elastic.Elasticsearch.SecurityGetTokenAuthenticatedUser.Email?
        public var fullName: Elastic.Elasticsearch.SecurityGetTokenAuthenticatedUser.FullName?
        public var profileUid: String?
        public var authenticationProvider: Elastic.Elasticsearch.SecurityGetTokenAuthenticationProvider?
        public var apiKey: Elastic.Elasticsearch.SecurityAuthenticateAuthenticateApiKey?
        public var token: Elastic.Elasticsearch.SecurityAuthenticateToken?

        public init(
            metadata: [String: JSON],
            roles: [String],
            username: String,
            enabled: Bool,
            authenticationRealm: Elastic.Elasticsearch.SecurityGetTokenUserRealm,
            lookupRealm: Elastic.Elasticsearch.SecurityGetTokenUserRealm,
            authenticationType: String,
            email: Elastic.Elasticsearch.SecurityGetTokenAuthenticatedUser.Email? = nil,
            fullName: Elastic.Elasticsearch.SecurityGetTokenAuthenticatedUser.FullName? = nil,
            profileUid: String? = nil,
            authenticationProvider: Elastic.Elasticsearch.SecurityGetTokenAuthenticationProvider? = nil,
            apiKey: Elastic.Elasticsearch.SecurityAuthenticateAuthenticateApiKey? = nil,
            token: Elastic.Elasticsearch.SecurityAuthenticateToken? = nil
        ) {
            self.metadata = metadata
            self.roles = roles
            self.username = username
            self.enabled = enabled
            self.authenticationRealm = authenticationRealm
            self.lookupRealm = lookupRealm
            self.authenticationType = authenticationType
            self.email = email
            self.fullName = fullName
            self.profileUid = profileUid
            self.authenticationProvider = authenticationProvider
            self.apiKey = apiKey
            self.token = token
        }
    }
}

extension Elastic.Elasticsearch.SecurityGetTokenAuthenticatedUser.Email {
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

extension Elastic.Elasticsearch.SecurityGetTokenAuthenticatedUser.FullName {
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

extension Elastic.Elasticsearch.SecurityGetTokenAuthenticatedUser {
    public enum Email: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SecurityGetTokenAuthenticatedUser {
    public enum FullName: Hashable, Sendable, JSON.Coded {
        indirect case typesName(String)
        indirect case text(String)
        case other(JSON)
    }
}
