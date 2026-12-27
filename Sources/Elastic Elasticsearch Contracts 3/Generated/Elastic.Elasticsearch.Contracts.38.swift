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
import JSON

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refresh: Refresh.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts3.Refresh.RequestValues.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase
            func callAsFunction(
                _ query: ElasticElasticsearchContracts3.Refresh.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts3.Refresh.RequestValues.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts3.Refresh.RequestValues.CallAsFunctionIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ShardsOperationResponseBase
        }
    }
}

extension ElasticElasticsearchContracts3.Refresh: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Refresh.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_refresh"
        HTTP.Query.form(ElasticElasticsearchContracts3.Refresh.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Refresh.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_refresh"
        HTTP.Query.form(ElasticElasticsearchContracts3.Refresh.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Refresh.GetIndex: HTTP.Operation {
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
        "_refresh"
        HTTP.Query.form(ElasticElasticsearchContracts3.Refresh.RequestValues.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Refresh.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_refresh"
        HTTP.Query.form(ElasticElasticsearchContracts3.Refresh.RequestValues.CallAsFunctionIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Refresh {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.Refresh.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
        }
    }
}

extension ElasticElasticsearchContracts3.Refresh.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
        }
    }
}

extension ElasticElasticsearchContracts3.Refresh.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
        }
    }
}

extension ElasticElasticsearchContracts3.Refresh.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
        }
    }
}
