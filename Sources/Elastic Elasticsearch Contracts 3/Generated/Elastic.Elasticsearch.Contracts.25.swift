import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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
    public struct IndexTemplate: IndexTemplate.Interface, Sendable {
        public protocol Interface {
            var simulateIndex: ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex { get }
            var simulate: ElasticElasticsearchContracts3.IndexTemplate.Simulate { get }
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts3.IndexTemplate.Request.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.IndexTemplate.Reply.GetName
            func post(
                name: String,
                _ query: ElasticElasticsearchContracts3.IndexTemplate.Request.PostQuery,
                _ request: ElasticElasticsearchContracts3.IndexTemplate.Request.Post
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts3.IndexTemplate.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts3.IndexTemplate.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                name: String,
                _ query: ElasticElasticsearchContracts3.IndexTemplate.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func head(name: String, _ query: ElasticElasticsearchContracts3.IndexTemplate.Request.HeadQuery) async throws(Elastic.Elasticsearch.Failure)
            func get(_ query: ElasticElasticsearchContracts3.IndexTemplate.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.IndexTemplate.Reply.GetQuery
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate: HTTP.Interface {}

extension ElasticElasticsearchContracts3.IndexTemplate.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_index_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.IndexTemplate.Request.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_index_template/_simulate")
        "_index_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.IndexTemplate.Request.PostQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.IndexTemplate.Request.Post.self)
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_index_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.IndexTemplate.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.IndexTemplate.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_index_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.IndexTemplate.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "_index_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.IndexTemplate.Request.HeadQuery.self)
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_index_template"
        HTTP.Query.form(ElasticElasticsearchContracts3.IndexTemplate.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.IndexTemplate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var local: Bool?
        public var flatSettings: Bool?
        public var masterTimeout: String?
        public var includeDefaults: Bool?
        public var includeManagedFields: Bool?

        public init(local: Bool? = nil, flatSettings: Bool? = nil, masterTimeout: String? = nil, includeDefaults: Bool? = nil, includeManagedFields: Bool? = nil) {
            self.local = local
            self.flatSettings = flatSettings
            self.masterTimeout = masterTimeout
            self.includeDefaults = includeDefaults
            self.includeManagedFields = includeManagedFields
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostQuery: Hashable, Sendable, Form.Coded {
        public var create: Bool?
        public var masterTimeout: String?
        public var cause: String?

        public init(create: Bool? = nil, masterTimeout: String? = nil, cause: String? = nil) {
            self.create = create
            self.masterTimeout = masterTimeout
            self.cause = cause
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var indexPatterns: Elastic.Elasticsearch.Indices?
        public var composedOf: [String]?
        public var template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping?
        public var dataStream: Elastic.Elasticsearch.IndicesDataStreamVisibility?
        public var priority: Int64?
        public var version: Int64?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var allowAutoCreate: Bool?
        public var ignoreMissingComponentTemplates: [String]?
        public var deprecated: Bool?

        @inline(never)
        public init(
            indexPatterns: Elastic.Elasticsearch.Indices? = nil,
            composedOf: [String]? = nil,
            template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping? = nil,
            dataStream: Elastic.Elasticsearch.IndicesDataStreamVisibility? = nil,
            priority: Int64? = nil,
            version: Int64? = nil,
            meta: [String: JSON]? = nil,
            allowAutoCreate: Bool? = nil,
            ignoreMissingComponentTemplates: [String]? = nil,
            deprecated: Bool? = nil
        ) {
            self.indexPatterns = indexPatterns
            self.composedOf = composedOf
            self.template = template
            self.dataStream = dataStream
            self.priority = priority
            self.version = version
            self.meta = meta
            self.allowAutoCreate = allowAutoCreate
            self.ignoreMissingComponentTemplates = ignoreMissingComponentTemplates
            self.deprecated = deprecated
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var create: Bool?
        public var masterTimeout: String?
        public var cause: String?

        public init(create: Bool? = nil, masterTimeout: String? = nil, cause: String? = nil) {
            self.create = create
            self.masterTimeout = masterTimeout
            self.cause = cause
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var indexPatterns: Elastic.Elasticsearch.Indices?
        public var composedOf: [String]?
        public var template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping?
        public var dataStream: Elastic.Elasticsearch.IndicesDataStreamVisibility?
        public var priority: Int64?
        public var version: Int64?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var allowAutoCreate: Bool?
        public var ignoreMissingComponentTemplates: [String]?
        public var deprecated: Bool?

        @inline(never)
        public init(
            indexPatterns: Elastic.Elasticsearch.Indices? = nil,
            composedOf: [String]? = nil,
            template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping? = nil,
            dataStream: Elastic.Elasticsearch.IndicesDataStreamVisibility? = nil,
            priority: Int64? = nil,
            version: Int64? = nil,
            meta: [String: JSON]? = nil,
            allowAutoCreate: Bool? = nil,
            ignoreMissingComponentTemplates: [String]? = nil,
            deprecated: Bool? = nil
        ) {
            self.indexPatterns = indexPatterns
            self.composedOf = composedOf
            self.template = template
            self.dataStream = dataStream
            self.priority = priority
            self.version = version
            self.meta = meta
            self.allowAutoCreate = allowAutoCreate
            self.ignoreMissingComponentTemplates = ignoreMissingComponentTemplates
            self.deprecated = deprecated
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Request {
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

extension ElasticElasticsearchContracts3.IndexTemplate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadQuery: Hashable, Sendable, Form.Coded {
        public var local: Bool?
        public var flatSettings: Bool?
        public var masterTimeout: String?

        public init(local: Bool? = nil, flatSettings: Bool? = nil, masterTimeout: String? = nil) {
            self.local = local
            self.flatSettings = flatSettings
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var local: Bool?
        public var flatSettings: Bool?
        public var masterTimeout: String?
        public var includeDefaults: Bool?
        public var includeManagedFields: Bool?

        public init(local: Bool? = nil, flatSettings: Bool? = nil, masterTimeout: String? = nil, includeDefaults: Bool? = nil, includeManagedFields: Bool? = nil) {
            self.local = local
            self.flatSettings = flatSettings
            self.masterTimeout = masterTimeout
            self.includeDefaults = includeDefaults
            self.includeManagedFields = includeManagedFields
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.IndexTemplate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetName: Hashable, Sendable, JSON.Coded {
        public var indexTemplates: [Elastic.Elasticsearch.IndicesGetIndexTemplateIndexTemplateItem]

        public init(indexTemplates: [Elastic.Elasticsearch.IndicesGetIndexTemplateIndexTemplateItem]) {
            self.indexTemplates = indexTemplates
        }
    }
}

extension ElasticElasticsearchContracts3.IndexTemplate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var indexTemplates: [Elastic.Elasticsearch.IndicesGetIndexTemplateIndexTemplateItem]

        public init(indexTemplates: [Elastic.Elasticsearch.IndicesGetIndexTemplateIndexTemplateItem]) {
            self.indexTemplates = indexTemplates
        }
    }
}
