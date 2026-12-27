public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts7.Security.Profile {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                uid: String,
                _ query: ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func put(
                uid: String,
                _ query: ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.PutQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Disable: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Profile.Disable.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/profile"
        \.uid
        "_disable"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Disable.Put: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/profile"
        \.uid
        "_disable"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.PutQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Disable {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.CallAsFunctionQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.CallAsFunctionQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutQuery: Hashable, Sendable, Form.Coded {
        public var refresh: ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.PutQuery.Refresh?

        public init(refresh: ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.PutQuery.Refresh? = nil) {
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.CallAsFunctionQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.CallAsFunctionQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.PutQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Profile.Disable.RequestValues.PutQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
