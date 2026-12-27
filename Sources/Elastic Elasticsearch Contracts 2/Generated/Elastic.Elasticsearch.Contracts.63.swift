public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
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

extension ElasticElasticsearchContracts2.Ilm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Explain: Explain.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts2.Ilm.Explain.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Ilm.Explain.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm.Explain: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Ilm.Explain.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_ilm/explain"
        HTTP.Query.form(ElasticElasticsearchContracts2.Ilm.Explain.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Ilm.Explain {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Ilm.Explain.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var onlyErrors: Bool?
        public var onlyManaged: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var masterTimeout: String?

        public init(onlyErrors: Bool? = nil, onlyManaged: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, masterTimeout: String? = nil) {
            self.onlyErrors = onlyErrors
            self.onlyManaged = onlyManaged
            self.expandWildcards = expandWildcards
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Ilm.Explain {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Ilm.Explain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var indices: [String: Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplain]

        public init(indices: [String: Elastic.Elasticsearch.IlmExplainLifecycleLifecycleExplain]) {
            self.indices = indices
        }
    }
}
