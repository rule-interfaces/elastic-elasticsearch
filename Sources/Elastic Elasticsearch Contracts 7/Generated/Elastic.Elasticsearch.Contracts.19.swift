public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var password: ElasticElasticsearchContracts7.Security.User.Password { get }
            var disable: ElasticElasticsearchContracts7.Security.User.Disable { get }
            var enable: ElasticElasticsearchContracts7.Security.User.Enable { get }
            var privileges: ElasticElasticsearchContracts7.Security.User.Privileges { get }
            var hasPrivileges: ElasticElasticsearchContracts7.Security.User.HasPrivileges { get }
            func get(
                username: String,
                _ query: ElasticElasticsearchContracts7.Security.User.Request.GetUsernameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityUser]
            func post(
                username: String,
                _ query: ElasticElasticsearchContracts7.Security.User.Request.PostQuery,
                _ request: ElasticElasticsearchContracts7.Security.User.Request.Post
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.Reply.Post
            func replace(
                username: String,
                _ query: ElasticElasticsearchContracts7.Security.User.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts7.Security.User.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.Reply.Replace
            func delete(
                username: String,
                _ query: ElasticElasticsearchContracts7.Security.User.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.Reply.Delete
            func get(_ query: ElasticElasticsearchContracts7.Security.User.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityUser]
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.User.GetUsername: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_security/user/_has_privileges", "_security/user/_privileges")
        "_security/user"
        \.username
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.User.Request.GetUsernameQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_security/user/_has_privileges", "_security/user/_password")
        "_security/user"
        \.username
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.User.Request.PostQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.User.Request.Post.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_security/user/_password")
        "_security/user"
        \.username
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.User.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.User.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_security/user"
        \.username
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.User.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/user"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.User.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetUsernameQuery: Hashable, Sendable, Form.Coded {
        public var withProfileUid: Bool?

        public init(withProfileUid: Bool? = nil) {
            self.withProfileUid = withProfileUid
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.User.Request.PostQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.User.Request.PostQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var username: String?
        public var email: ElasticElasticsearchContracts7.Security.User.Request.Post.Email?
        public var fullName: ElasticElasticsearchContracts7.Security.User.Request.Post.FullName?
        public var metadata: [String: JSON]?
        public var password: String?
        public var passwordHash: String?
        public var roles: [String]?
        public var enabled: Bool?

        public init(
            username: String? = nil,
            email: ElasticElasticsearchContracts7.Security.User.Request.Post.Email? = nil,
            fullName: ElasticElasticsearchContracts7.Security.User.Request.Post.FullName? = nil,
            metadata: [String: JSON]? = nil,
            password: String? = nil,
            passwordHash: String? = nil,
            roles: [String]? = nil,
            enabled: Bool? = nil
        ) {
            self.username = username
            self.email = email
            self.fullName = fullName
            self.metadata = metadata
            self.password = password
            self.passwordHash = passwordHash
            self.roles = roles
            self.enabled = enabled
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.User.Request.ReplaceQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.User.Request.ReplaceQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var username: String?
        public var email: ElasticElasticsearchContracts7.Security.User.Request.Replace.Email?
        public var fullName: ElasticElasticsearchContracts7.Security.User.Request.Replace.FullName?
        public var metadata: [String: JSON]?
        public var password: String?
        public var passwordHash: String?
        public var roles: [String]?
        public var enabled: Bool?

        public init(
            username: String? = nil,
            email: ElasticElasticsearchContracts7.Security.User.Request.Replace.Email? = nil,
            fullName: ElasticElasticsearchContracts7.Security.User.Request.Replace.FullName? = nil,
            metadata: [String: JSON]? = nil,
            password: String? = nil,
            passwordHash: String? = nil,
            roles: [String]? = nil,
            enabled: Bool? = nil
        ) {
            self.username = username
            self.email = email
            self.fullName = fullName
            self.metadata = metadata
            self.password = password
            self.passwordHash = passwordHash
            self.roles = roles
            self.enabled = enabled
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.User.Request.DeleteQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.User.Request.DeleteQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var withProfileUid: Bool?

        public init(withProfileUid: Bool? = nil) {
            self.withProfileUid = withProfileUid
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var created: Bool

        public init(created: Bool) {
            self.created = created
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var created: Bool

        public init(created: Bool) {
            self.created = created
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var found: Bool

        public init(found: Bool) {
            self.found = found
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Request.PostQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.User.Request.PostQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.User.Request.Post.Email {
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

extension ElasticElasticsearchContracts7.Security.User.Request.Post.FullName {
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

extension ElasticElasticsearchContracts7.Security.User.Request.Post {
    public enum Email: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Request.Post {
    public enum FullName: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Request.ReplaceQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.User.Request.ReplaceQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.User.Request.Replace.Email {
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

extension ElasticElasticsearchContracts7.Security.User.Request.Replace.FullName {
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

extension ElasticElasticsearchContracts7.Security.User.Request.Replace {
    public enum Email: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Request.Replace {
    public enum FullName: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Request.DeleteQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.User.Request.DeleteQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
