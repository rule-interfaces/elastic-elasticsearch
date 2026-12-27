public import Elastic_Elasticsearch_Types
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

extension ElasticElasticsearchContracts2.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GlobalCheckpoints: GlobalCheckpoints.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_fleet/global_checkpoints"
        HTTP.Query.form(ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var waitForAdvance: Bool?
        public var waitForIndex: Bool?
        public var checkpoints: [Int64]?
        public var timeout: String?

        public init(waitForAdvance: Bool? = nil, waitForIndex: Bool? = nil, checkpoints: [Int64]? = nil, timeout: String? = nil) {
            self.waitForAdvance = waitForAdvance
            self.waitForIndex = waitForIndex
            self.checkpoints = checkpoints
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Fleet.GlobalCheckpoints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var globalCheckpoints: [Int64]
        public var timedOut: Bool

        public init(globalCheckpoints: [Int64], timedOut: Bool) {
            self.globalCheckpoints = globalCheckpoints
            self.timedOut = timedOut
        }
    }
}
