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

extension ElasticElasticsearchContracts3.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Explain: Explain.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts3.Lifecycle.Explain.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Lifecycle.Explain.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts3.Lifecycle.Explain: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Lifecycle.Explain.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_lifecycle/explain"
        HTTP.Query.form(ElasticElasticsearchContracts3.Lifecycle.Explain.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Lifecycle.Explain {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.Lifecycle.Explain.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeDefaults: Bool?
        public var masterTimeout: String?

        public init(includeDefaults: Bool? = nil, masterTimeout: String? = nil) {
            self.includeDefaults = includeDefaults
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Lifecycle.Explain {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.Lifecycle.Explain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var indices: [String: Elastic.Elasticsearch.IndicesExplainDataLifecycleDataStreamLifecycleExplain]

        public init(indices: [String: Elastic.Elasticsearch.IndicesExplainDataLifecycleDataStreamLifecycleExplain]) {
            self.indices = indices
        }
    }
}
