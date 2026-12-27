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
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.Profile {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Data: Data.Interface, Sendable {
        public protocol Interface {
            func create(
                uid: String,
                _ query: ElasticElasticsearchContracts7.Security.Profile.Data.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts7.Security.Profile.Data.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func replace(
                uid: String,
                _ query: ElasticElasticsearchContracts7.Security.Profile.Data.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts7.Security.Profile.Data.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Data: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Profile.Data.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_security/profile"
        \.uid
        "_data"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Profile.Data.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Profile.Data.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Data.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_security/profile"
        \.uid
        "_data"
        HTTP.Query.form(ElasticElasticsearchContracts7.Security.Profile.Data.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts7.Security.Profile.Data.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Data {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Security.Profile.Data.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var ifSeqNo: Int64?
        public var ifPrimaryTerm: Int64?
        public var refresh: ElasticElasticsearchContracts7.Security.Profile.Data.Request.CreateQuery.Refresh?

        public init(ifSeqNo: Int64? = nil, ifPrimaryTerm: Int64? = nil, refresh: ElasticElasticsearchContracts7.Security.Profile.Data.Request.CreateQuery.Refresh? = nil) {
            self.ifSeqNo = ifSeqNo
            self.ifPrimaryTerm = ifPrimaryTerm
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Data.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var labels: [String: JSON]?
        public var data: [String: JSON]?

        public init(labels: [String: JSON]? = nil, data: [String: JSON]? = nil) {
            self.labels = labels
            self.data = data
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Data.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var ifSeqNo: Int64?
        public var ifPrimaryTerm: Int64?
        public var refresh: ElasticElasticsearchContracts7.Security.Profile.Data.Request.ReplaceQuery.Refresh?

        public init(ifSeqNo: Int64? = nil, ifPrimaryTerm: Int64? = nil, refresh: ElasticElasticsearchContracts7.Security.Profile.Data.Request.ReplaceQuery.Refresh? = nil) {
            self.ifSeqNo = ifSeqNo
            self.ifPrimaryTerm = ifPrimaryTerm
            self.refresh = refresh
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Data.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var labels: [String: JSON]?
        public var data: [String: JSON]?

        public init(labels: [String: JSON]? = nil, data: [String: JSON]? = nil) {
            self.labels = labels
            self.data = data
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Data.Request.CreateQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Profile.Data.Request.CreateQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}

extension ElasticElasticsearchContracts7.Security.Profile.Data.Request.ReplaceQuery.Refresh {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts7.Security.Profile.Data.Request.ReplaceQuery {
    public enum Refresh: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
        case waitFor = "wait_for"
    }
}
