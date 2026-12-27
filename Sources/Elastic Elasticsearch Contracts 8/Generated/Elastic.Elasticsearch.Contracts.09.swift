public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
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

extension ElasticElasticsearchContracts8.Transform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(
                transformId: String,
                _ query: ElasticElasticsearchContracts8.Transform.Stats.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Stats.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Transform.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_transform"
        \.transformId
        "_stats"
        HTTP.Query.form(ElasticElasticsearchContracts8.Transform.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Transform.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts8.Transform.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var basic: Bool?
        public var from: Int64?
        public var size: Int64?
        public var timeout: String?

        public init(allowNoMatch: Bool? = nil, basic: Bool? = nil, from: Int64? = nil, size: Int64? = nil, timeout: String? = nil) {
            self.allowNoMatch = allowNoMatch
            self.basic = basic
            self.from = from
            self.size = size
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts8.Transform.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Transform.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var transforms: [Elastic.Elasticsearch.TransformGetTransformStatsTransformStats]

        public init(count: Int64, transforms: [Elastic.Elasticsearch.TransformGetTransformStatsTransformStats]) {
            self.count = count
            self.transforms = transforms
        }
    }
}
