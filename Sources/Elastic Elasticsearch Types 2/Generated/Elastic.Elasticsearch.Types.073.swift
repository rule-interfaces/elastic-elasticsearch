public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityUser: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: JSON]
        public var roles: [String]
        public var username: String
        public var enabled: Bool
        public var email: Elastic.Elasticsearch.SecurityUser.Email?
        public var fullName: Elastic.Elasticsearch.SecurityUser.FullName?
        public var profileUid: String?

        public init(
            metadata: [String: JSON],
            roles: [String],
            username: String,
            enabled: Bool,
            email: Elastic.Elasticsearch.SecurityUser.Email? = nil,
            fullName: Elastic.Elasticsearch.SecurityUser.FullName? = nil,
            profileUid: String? = nil
        ) {
            self.metadata = metadata
            self.roles = roles
            self.username = username
            self.enabled = enabled
            self.email = email
            self.fullName = fullName
            self.profileUid = profileUid
        }
    }
}

extension Elastic.Elasticsearch.SecurityUser.Email {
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

extension Elastic.Elasticsearch.SecurityUser.FullName {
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

extension Elastic.Elasticsearch.SecurityUser {
    public enum Email: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SecurityUser {
    public enum FullName: Hashable, Sendable, JSON.Coded {
        indirect case typesName(String)
        indirect case text(String)
        case other(JSON)
    }
}
