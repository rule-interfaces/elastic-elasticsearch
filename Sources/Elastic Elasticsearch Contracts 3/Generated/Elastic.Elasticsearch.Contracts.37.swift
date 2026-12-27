public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recovery: Recovery.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts3.Recovery.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesRecoveryRecoveryStatus]
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts3.Recovery.Request.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesRecoveryRecoveryStatus]
        }
    }
}

extension ElasticElasticsearchContracts3.Recovery: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Recovery.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_recovery"
        HTTP.Query.form(ElasticElasticsearchContracts3.Recovery.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Recovery.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_alias/{}",
            "_async_search/{}",
            "_component_template/{}",
            "_connector/{}",
            "_data_stream/{}",
            "_health_report/{}",
            "_index_template/{}",
            "_inference/{}",
            "_info/{}",
            "_nodes/{}",
            "_query_rules/{}",
            "_reindex/{}",
            "_scripts/{}",
            "_settings/{}",
            "_snapshot/{}",
            "_stats/{}",
            "_synonyms/{}",
            "_tasks/{}",
            "_template/{}",
            "_transform/{}"
        )
        \.index
        "_recovery"
        HTTP.Query.form(ElasticElasticsearchContracts3.Recovery.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Recovery {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.Recovery.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var activeOnly: Bool?
        public var detailed: Bool?
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?

        public init(activeOnly: Bool? = nil, detailed: Bool? = nil, allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil) {
            self.activeOnly = activeOnly
            self.detailed = detailed
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
        }
    }
}

extension ElasticElasticsearchContracts3.Recovery.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var activeOnly: Bool?
        public var detailed: Bool?
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?

        public init(activeOnly: Bool? = nil, detailed: Bool? = nil, allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil) {
            self.activeOnly = activeOnly
            self.detailed = detailed
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
        }
    }
}
