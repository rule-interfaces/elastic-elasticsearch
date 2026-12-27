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

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clear: Clear.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.RequestValues.CallAsFunctionQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.RequestValues.CallAsFunctionIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear: HTTP.Interface {}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_searchable_snapshots/cache/clear"
        HTTP.Query.form(ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        \.index
        "_searchable_snapshots/cache/clear"
        HTTP.Query.form(ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.RequestValues.CallAsFunctionIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var allowNoIndices: Bool?
        public var ignoreUnavailable: Bool?

        public init(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, allowNoIndices: Bool? = nil, ignoreUnavailable: Bool? = nil) {
            self.expandWildcards = expandWildcards
            self.allowNoIndices = allowNoIndices
            self.ignoreUnavailable = ignoreUnavailable
        }
    }
}

extension ElasticElasticsearchContracts6.SearchableSnapshots.Cache.Clear.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var allowNoIndices: Bool?
        public var ignoreUnavailable: Bool?

        public init(expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, allowNoIndices: Bool? = nil, ignoreUnavailable: Bool? = nil) {
            self.expandWildcards = expandWildcards
            self.allowNoIndices = allowNoIndices
            self.ignoreUnavailable = ignoreUnavailable
        }
    }
}
