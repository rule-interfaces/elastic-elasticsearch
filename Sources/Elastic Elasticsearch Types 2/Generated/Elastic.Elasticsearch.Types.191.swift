public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityUserProfileUser: Hashable, Sendable, JSON.Coded {
        public var realmName: String
        public var roles: [String]
        public var username: String
        public var email: Elastic.Elasticsearch.SecurityUserProfileUser.Email?
        public var fullName: Elastic.Elasticsearch.SecurityUserProfileUser.FullName?
        public var realmDomain: String?

        public init(
            realmName: String,
            roles: [String],
            username: String,
            email: Elastic.Elasticsearch.SecurityUserProfileUser.Email? = nil,
            fullName: Elastic.Elasticsearch.SecurityUserProfileUser.FullName? = nil,
            realmDomain: String? = nil
        ) {
            self.realmName = realmName
            self.roles = roles
            self.username = username
            self.email = email
            self.fullName = fullName
            self.realmDomain = realmDomain
        }
    }
}

extension Elastic.Elasticsearch.SecurityUserProfileUser.Email {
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

extension Elastic.Elasticsearch.SecurityUserProfileUser.FullName {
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

extension Elastic.Elasticsearch.SecurityUserProfileUser {
    public enum Email: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SecurityUserProfileUser {
    public enum FullName: Hashable, Sendable, JSON.Coded {
        indirect case typesName(String)
        indirect case text(String)
        case other(JSON)
    }
}
