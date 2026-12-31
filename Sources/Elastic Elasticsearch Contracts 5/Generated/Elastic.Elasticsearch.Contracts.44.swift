public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts5.Msearch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Template: Template.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetQuery,
                _ request: [Elastic.Elasticsearch.MsearchTemplateRequestItem]
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult
            func callAsFunction(
                _ query: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionQuery,
                _ request: [Elastic.Elasticsearch.MsearchTemplateRequestItem]
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetIndexQuery,
                _ request: [Elastic.Elasticsearch.MsearchTemplateRequestItem]
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionIndexQuery,
                _ request: [Elastic.Elasticsearch.MsearchTemplateRequestItem]
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult
        }
    }
}

extension ElasticElasticsearchContracts5.Msearch.Template: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Msearch.Template.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_msearch/template"
        HTTP.Query.form(ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.MsearchTemplateRequestItem.self)
    }
}

extension ElasticElasticsearchContracts5.Msearch.Template.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_msearch/template"
        HTTP.Query.form(ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.MsearchTemplateRequestItem.self)
    }
}

extension ElasticElasticsearchContracts5.Msearch.Template.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_msearch/template"
        HTTP.Query.form(ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetIndexQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.MsearchTemplateRequestItem.self)
    }
}

extension ElasticElasticsearchContracts5.Msearch.Template.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}")
        \.index
        "_msearch/template"
        HTTP.Query.form(ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.lines(Elastic.Elasticsearch.MsearchTemplateRequestItem.self)
    }
}

extension ElasticElasticsearchContracts5.Msearch.Template {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts5.Msearch.Template.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ccsMinimizeRoundtrips: Bool?
        public var maxConcurrentSearches: Int64?
        public var searchType: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetQuery.SearchType?
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?

        public init(
            ccsMinimizeRoundtrips: Bool? = nil,
            maxConcurrentSearches: Int64? = nil,
            searchType: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetQuery.SearchType? = nil,
            restTotalHitsAsInt: Bool? = nil,
            typedKeys: Bool? = nil
        ) {
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.maxConcurrentSearches = maxConcurrentSearches
            self.searchType = searchType
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts5.Msearch.Template.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var ccsMinimizeRoundtrips: Bool?
        public var maxConcurrentSearches: Int64?
        public var searchType: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionQuery.SearchType?
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?

        public init(
            ccsMinimizeRoundtrips: Bool? = nil,
            maxConcurrentSearches: Int64? = nil,
            searchType: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionQuery.SearchType? = nil,
            restTotalHitsAsInt: Bool? = nil,
            typedKeys: Bool? = nil
        ) {
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.maxConcurrentSearches = maxConcurrentSearches
            self.searchType = searchType
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts5.Msearch.Template.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var ccsMinimizeRoundtrips: Bool?
        public var maxConcurrentSearches: Int64?
        public var searchType: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetIndexQuery.SearchType?
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?

        public init(
            ccsMinimizeRoundtrips: Bool? = nil,
            maxConcurrentSearches: Int64? = nil,
            searchType: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetIndexQuery.SearchType? = nil,
            restTotalHitsAsInt: Bool? = nil,
            typedKeys: Bool? = nil
        ) {
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.maxConcurrentSearches = maxConcurrentSearches
            self.searchType = searchType
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts5.Msearch.Template.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var ccsMinimizeRoundtrips: Bool?
        public var maxConcurrentSearches: Int64?
        public var searchType: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionIndexQuery.SearchType?
        public var restTotalHitsAsInt: Bool?
        public var typedKeys: Bool?

        public init(
            ccsMinimizeRoundtrips: Bool? = nil,
            maxConcurrentSearches: Int64? = nil,
            searchType: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionIndexQuery.SearchType? = nil,
            restTotalHitsAsInt: Bool? = nil,
            typedKeys: Bool? = nil
        ) {
            self.ccsMinimizeRoundtrips = ccsMinimizeRoundtrips
            self.maxConcurrentSearches = maxConcurrentSearches
            self.searchType = searchType
            self.restTotalHitsAsInt = restTotalHitsAsInt
            self.typedKeys = typedKeys
        }
    }
}

extension ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}

extension ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionIndexQuery.SearchType {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionIndexQuery {
    public enum SearchType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queryThenFetch = "query_then_fetch"
        case dfsQueryThenFetch = "dfs_query_then_fetch"
    }
}
