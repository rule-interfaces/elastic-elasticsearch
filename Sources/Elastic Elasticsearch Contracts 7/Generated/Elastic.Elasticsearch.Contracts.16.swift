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
    public struct Enable: Enable.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(username: String, _ query: ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.CallAsFunctionQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func put(username: String, _ query: ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.PutQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Enable: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.User.Enable.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/user"
        \.username
        "_enable"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Enable.Put: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/user"
        \.username
        "_enable"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.PutQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.User.Enable {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.User.Enable.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.CallAsFunctionQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.CallAsFunctionQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Enable.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.PutQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.PutQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.CallAsFunctionQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.CallAsFunctionQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.PutQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.PutQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
