public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityDelegatePkiAuthentication: Hashable, Sendable, JSON.Coded {
        public var username: String
        public var roles: [String]
        public var fullName: Elastic.Elasticsearch.SecurityDelegatePkiAuthentication.FullName
        public var email: Elastic.Elasticsearch.SecurityDelegatePkiAuthentication.Email
        public var metadata: [String: JSON]
        public var enabled: Bool
        public var authenticationRealm: Elastic.Elasticsearch.SecurityDelegatePkiAuthenticationRealm
        public var lookupRealm: Elastic.Elasticsearch.SecurityDelegatePkiAuthenticationRealm
        public var authenticationType: String
        public var token: [String: String]?
        public var apiKey: [String: String]?

        public init(
            username: String,
            roles: [String],
            fullName: Elastic.Elasticsearch.SecurityDelegatePkiAuthentication.FullName,
            email: Elastic.Elasticsearch.SecurityDelegatePkiAuthentication.Email,
            metadata: [String: JSON],
            enabled: Bool,
            authenticationRealm: Elastic.Elasticsearch.SecurityDelegatePkiAuthenticationRealm,
            lookupRealm: Elastic.Elasticsearch.SecurityDelegatePkiAuthenticationRealm,
            authenticationType: String,
            token: [String: String]? = nil,
            apiKey: [String: String]? = nil
        ) {
            self.username = username
            self.roles = roles
            self.fullName = fullName
            self.email = email
            self.metadata = metadata
            self.enabled = enabled
            self.authenticationRealm = authenticationRealm
            self.lookupRealm = lookupRealm
            self.authenticationType = authenticationType
            self.token = token
            self.apiKey = apiKey
        }
    }
}

extension Elastic.Elasticsearch.SecurityDelegatePkiAuthentication.FullName {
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

extension Elastic.Elasticsearch.SecurityDelegatePkiAuthentication.Email {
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

extension Elastic.Elasticsearch.SecurityDelegatePkiAuthentication {
    public enum FullName: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SecurityDelegatePkiAuthentication {
    public enum Email: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}
