public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dangling: Dangling.Interface, Sendable {
        public protocol Interface {
            func update(
                indexUuid: String,
                _ query: ElasticElasticsearchContracts2.Dangling.Request.UpdateQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                indexUuid: String,
                _ query: ElasticElasticsearchContracts2.Dangling.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Dangling.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts2.Dangling: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Dangling.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_dangling"
        \.indexUuid
        HTTP.Query.form(ElasticElasticsearchContracts2.Dangling.Request.UpdateQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Dangling.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_dangling"
        \.indexUuid
        HTTP.Query.form(ElasticElasticsearchContracts2.Dangling.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Dangling.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_dangling"
    }
}

extension ElasticElasticsearchContracts2.Dangling {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Dangling.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var acceptDataLoss: Bool?
        public var masterTimeout: String?
        public var timeout: String?

        public init(acceptDataLoss: Bool? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.acceptDataLoss = acceptDataLoss
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts2.Dangling.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var acceptDataLoss: Bool?
        public var masterTimeout: String?
        public var timeout: String?

        public init(acceptDataLoss: Bool? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.acceptDataLoss = acceptDataLoss
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts2.Dangling {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Dangling.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var danglingIndices: [Elastic.Elasticsearch.DanglingIndicesListDanglingIndicesDanglingIndex]

        public init(danglingIndices: [Elastic.Elasticsearch.DanglingIndicesListDanglingIndicesDanglingIndex]) {
            self.danglingIndices = danglingIndices
        }
    }
}
