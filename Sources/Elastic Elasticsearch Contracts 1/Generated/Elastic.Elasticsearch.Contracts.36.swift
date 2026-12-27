public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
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

extension ElasticElasticsearchContracts1.Ccr {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Info: Info.Interface, Sendable {
        public protocol Interface {
            func get(index: String, _ query: ElasticElasticsearchContracts1.Ccr.Info.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.Info.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.Info: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Ccr.Info.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_ccr/info"
        HTTP.Query.form(ElasticElasticsearchContracts1.Ccr.Info.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Ccr.Info {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Ccr.Info.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.Info {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Ccr.Info.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var followerIndices: [Elastic.Elasticsearch.CcrFollowInfoFollowerIndex]

        public init(followerIndices: [Elastic.Elasticsearch.CcrFollowInfoFollowerIndex]) {
            self.followerIndices = followerIndices
        }
    }
}
