public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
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
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alias: Alias.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                name: String,
                _ query: ElasticElasticsearchContracts3.Alias.Request.GetIndexNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetAliasIndexAliases]
            func post(
                index: String,
                name: String,
                _ query: ElasticElasticsearchContracts3.Alias.Request.PostQuery,
                _ request: ElasticElasticsearchContracts3.Alias.Request.Post
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody
            func replace(
                index: String,
                name: String,
                _ query: ElasticElasticsearchContracts3.Alias.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts3.Alias.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody
            func delete(
                index: String,
                name: String,
                _ query: ElasticElasticsearchContracts3.Alias.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody
            func head(index: String, name: String, _ query: ElasticElasticsearchContracts3.Alias.Request.HeadIndexQuery) async throws(Elastic.Elasticsearch.Failure)
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts3.Alias.Request.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetAliasIndexAliases]
            func head(name: String, _ query: ElasticElasticsearchContracts3.Alias.Request.HeadNameQuery) async throws(Elastic.Elasticsearch.Failure)
            func get(_ query: ElasticElasticsearchContracts3.Alias.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetAliasIndexAliases]
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts3.Alias.Request.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetAliasIndexAliases]
        }
    }
}

extension ElasticElasticsearchContracts3.Alias: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Alias.GetIndexName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_data_stream/{}/_lifecycle",
            "_data_stream/{}/_mappings",
            "_data_stream/{}/_options",
            "_data_stream/{}/_settings",
            "_data_stream/{}/_stats",
            "_inference/{}/_all",
            "_inference/{}/{}",
            "_ingest/{}/_simulate",
            "_nodes/{}/_repositories_metering",
            "_nodes/{}/hot_threads",
            "_nodes/{}/stats",
            "_nodes/{}/usage",
            "_nodes/{}/{}",
            "_snapshot/{}/_status",
            "_snapshot/{}/{}",
            "_synonyms/{}/{}",
            "_transform/{}/_preview",
            "_transform/{}/_stats"
        )
        \.index
        "_alias"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Alias.Request.GetIndexNameQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Alias.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "_create_from/{}/{}",
            "_delete_by_query/{}/_rethrottle",
            "_inference/{}/{}",
            "_ingest/{}/_simulate",
            "_nodes/{}/reload_secure_settings",
            "_query_rules/{}/_test",
            "_reindex/{}/_cancel",
            "_reindex/{}/_rethrottle",
            "_scripts/{}/{}",
            "_snapshot/{}/_analyze",
            "_snapshot/{}/_cleanup",
            "_snapshot/{}/_verify",
            "_snapshot/{}/_verify_integrity",
            "_snapshot/{}/{}",
            "_streams/{}/_disable",
            "_streams/{}/_enable",
            "_tasks/{}/_cancel",
            "_transform/{}/_preview",
            "_transform/{}/_reset",
            "_transform/{}/_schedule_now",
            "_transform/{}/_start",
            "_transform/{}/_stop",
            "_transform/{}/_update",
            "_update_by_query/{}/_rethrottle"
        )
        \.index
        "_alias"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Alias.Request.PostQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Alias.Request.Post.self)
    }
}

extension ElasticElasticsearchContracts3.Alias.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except(
            "_connector/{}/_api_key_id",
            "_connector/{}/_check_in",
            "_connector/{}/_configuration",
            "_connector/{}/_error",
            "_connector/{}/_features",
            "_connector/{}/_filtering",
            "_connector/{}/_index_name",
            "_connector/{}/_name",
            "_connector/{}/_native",
            "_connector/{}/_pipeline",
            "_connector/{}/_scheduling",
            "_connector/{}/_service_type",
            "_connector/{}/_status",
            "_create_from/{}/{}",
            "_data_stream/{}/_lifecycle",
            "_data_stream/{}/_mappings",
            "_data_stream/{}/_options",
            "_data_stream/{}/_settings",
            "_inference/{}/_update",
            "_inference/{}/{}",
            "_scripts/{}/{}",
            "_snapshot/{}/{}",
            "_synonyms/{}/{}"
        )
        \.index
        "_alias"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Alias.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Alias.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts3.Alias.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("_data_stream/{}/_lifecycle", "_data_stream/{}/_options", "_inference/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_alias"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Alias.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Alias.HeadIndex: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        \.index
        "_alias"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Alias.Request.HeadIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Alias.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_alias"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Alias.Request.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Alias.HeadName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "_alias"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Alias.Request.HeadNameQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Alias.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_alias"
        HTTP.Query.form(ElasticElasticsearchContracts3.Alias.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Alias.GetIndexQuery: HTTP.Operation {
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
        "_alias"
        HTTP.Query.form(ElasticElasticsearchContracts3.Alias.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Alias {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.Alias.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexNameQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil, masterTimeout: String? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Alias.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.Alias.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var indexRouting: String?
        public var isWriteIndex: Bool?
        public var routing: String?
        public var searchRouting: String?

        public init(
            filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            indexRouting: String? = nil,
            isWriteIndex: Bool? = nil,
            routing: String? = nil,
            searchRouting: String? = nil
        ) {
            self.filter = filter
            self.indexRouting = indexRouting
            self.isWriteIndex = isWriteIndex
            self.routing = routing
            self.searchRouting = searchRouting
        }
    }
}

extension ElasticElasticsearchContracts3.Alias.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.Alias.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var indexRouting: String?
        public var isWriteIndex: Bool?
        public var routing: String?
        public var searchRouting: String?

        public init(
            filter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            indexRouting: String? = nil,
            isWriteIndex: Bool? = nil,
            routing: String? = nil,
            searchRouting: String? = nil
        ) {
            self.filter = filter
            self.indexRouting = indexRouting
            self.isWriteIndex = isWriteIndex
            self.routing = routing
            self.searchRouting = searchRouting
        }
    }
}

extension ElasticElasticsearchContracts3.Alias.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.Alias.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil, masterTimeout: String? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Alias.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil, masterTimeout: String? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Alias.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadNameQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil, masterTimeout: String? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Alias.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil, masterTimeout: String? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Alias.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil, masterTimeout: String? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
        }
    }
}
