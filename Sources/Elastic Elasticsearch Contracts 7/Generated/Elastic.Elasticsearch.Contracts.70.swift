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

extension ElasticElasticsearchContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Streams: Streams.Interface, Sendable {
        public protocol Interface {
            var status: ElasticElasticsearchContracts7.Streams.Status { get }
            func disable(
                name: String,
                _ query: ElasticElasticsearchContracts7.Streams.Request.DisableQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func enable(name: String, _ query: ElasticElasticsearchContracts7.Streams.Request.EnableQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts7.Streams: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Streams.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_streams"
        \.name
        "_disable"
        HTTP.Query.form(ElasticElasticsearchContracts7.Streams.Request.DisableQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Streams.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_streams"
        \.name
        "_enable"
        HTTP.Query.form(ElasticElasticsearchContracts7.Streams.Request.EnableQuery.self)
    }
}

extension ElasticElasticsearchContracts7.Streams {
    public enum Request {}
}

extension ElasticElasticsearchContracts7.Streams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DisableQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts7.Streams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct EnableQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}
