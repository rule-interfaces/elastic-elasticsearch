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

extension ElasticElasticsearchContracts7.Security.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(username: String, _ query: ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.CallAsFunctionQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func put(username: String, _ query: ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.PutQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Disable: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.User.Disable.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/user"
        \.username
        "_disable"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Disable.Put: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/user"
        \.username
        "_disable"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.PutQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Disable {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.User.Disable.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.CallAsFunctionQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.CallAsFunctionQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Disable.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.PutQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.PutQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.CallAsFunctionQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.CallAsFunctionQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.PutQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.PutQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
