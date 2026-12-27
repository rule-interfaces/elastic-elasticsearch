public import Elastic_Elasticsearch_Types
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

extension ElasticElasticsearchContracts7.Security.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Password: Password.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                username: String,
                _ query: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionUsernameQuery,
                _ request: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionUsername
            ) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func put(
                username: String,
                _ query: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutUsernameQuery,
                _ request: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutUsername
            ) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func callAsFunction(
                _ query: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func put(
                _ query: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutQuery2,
                _ request: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.User.Password.Username: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/user"
        \.username
        "_password"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionUsernameQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionUsername.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.PutUsername: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/user"
        \.username
        "_password"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutUsernameQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutUsername.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/user/_password"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.PutQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/user/_password"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionUsernameQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionUsernameQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionUsernameQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionUsername: Hashable, Sendable, JSON.Coded {
        public var password: String?
        public var passwordHash: String?

        public init(password: String? = nil, passwordHash: String? = nil) {
            self.password = password
            self.passwordHash = passwordHash
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutUsernameQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutUsernameQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutUsernameQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutUsername: Hashable, Sendable, JSON.Coded {
        public var password: String?
        public var passwordHash: String?

        public init(password: String? = nil, passwordHash: String? = nil) {
            self.password = password
            self.passwordHash = passwordHash
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionQuery2.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionQuery2.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var password: String?
        public var passwordHash: String?

        public init(password: String? = nil, passwordHash: String? = nil) {
            self.password = password
            self.passwordHash = passwordHash
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutQuery2: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutQuery2.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutQuery2.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutQuery: Hashable, Sendable, JSON.Coded {
        public var password: String?
        public var passwordHash: String?

        public init(password: String? = nil, passwordHash: String? = nil) {
            self.password = password
            self.passwordHash = passwordHash
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionUsernameQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionUsernameQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutUsernameQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutUsernameQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionQuery2.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionQuery2 {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutQuery2.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutQuery2 {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
