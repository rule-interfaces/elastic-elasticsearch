public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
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
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            func post(
                index: String,
                name: String,
                _ query: ElasticElasticsearchContracts3.Aliases.Request.PostQuery,
                _ request: ElasticElasticsearchContracts3.Aliases.Request.Post
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody
            func replace(
                index: String,
                name: String,
                _ query: ElasticElasticsearchContracts3.Aliases.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts3.Aliases.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody
            func delete(
                index: String,
                name: String,
                _ query: ElasticElasticsearchContracts3.Aliases.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesAliasesResponseBody
            func create(
                _ query: ElasticElasticsearchContracts3.Aliases.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts3.Aliases.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesUpdateAliasesIndicesUpdateAliasesResponseBody
        }
    }
}

extension ElasticElasticsearchContracts3.Aliases: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Aliases.Post: HTTP.Operation {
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
        "_aliases"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Aliases.Request.PostQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Aliases.Request.Post.self)
    }
}

extension ElasticElasticsearchContracts3.Aliases.Replace: HTTP.Operation {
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
        "_aliases"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Aliases.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Aliases.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts3.Aliases.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("_data_stream/{}/_lifecycle", "_data_stream/{}/_options", "_inference/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_aliases"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Aliases.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Aliases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_aliases"
        HTTP.Query.form(ElasticElasticsearchContracts3.Aliases.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Aliases.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts3.Aliases {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.Aliases.Request {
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

extension ElasticElasticsearchContracts3.Aliases.Request {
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

extension ElasticElasticsearchContracts3.Aliases.Request {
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

extension ElasticElasticsearchContracts3.Aliases.Request {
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

extension ElasticElasticsearchContracts3.Aliases.Request {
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

extension ElasticElasticsearchContracts3.Aliases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.Aliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actions: [Elastic.Elasticsearch.IndicesUpdateAliasesAction]?

        public init(actions: [Elastic.Elasticsearch.IndicesUpdateAliasesAction]? = nil) {
            self.actions = actions
        }
    }
}
