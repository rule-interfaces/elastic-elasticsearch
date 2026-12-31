import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ComponentTemplate: ComponentTemplate.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts1.ComponentTemplate.Request.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.ComponentTemplate.Reply.GetName
            func post(
                name: String,
                _ query: ElasticElasticsearchContracts1.ComponentTemplate.Request.PostQuery,
                _ request: ElasticElasticsearchContracts1.ComponentTemplate.Request.Post
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts1.ComponentTemplate.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts1.ComponentTemplate.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                name: String,
                _ query: ElasticElasticsearchContracts1.ComponentTemplate.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func head(name: String, _ query: ElasticElasticsearchContracts1.ComponentTemplate.Request.HeadQuery) async throws(Elastic.Elasticsearch.Failure)
            func get(
                _ query: ElasticElasticsearchContracts1.ComponentTemplate.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.ComponentTemplate.Reply.GetQuery
        }
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate: HTTP.Interface {}

extension ElasticElasticsearchContracts1.ComponentTemplate.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_component_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts1.ComponentTemplate.Request.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_component_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts1.ComponentTemplate.Request.PostQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.ComponentTemplate.Request.Post.self)
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_component_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts1.ComponentTemplate.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.ComponentTemplate.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_component_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts1.ComponentTemplate.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "_component_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts1.ComponentTemplate.Request.HeadQuery.self)
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_component_template"
        HTTP.Query.form(ElasticElasticsearchContracts1.ComponentTemplate.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var flatSettings: Bool?
        public var settingsFilter: ElasticElasticsearchContracts1.ComponentTemplate.Request.GetNameQuery.SettingsFilter?
        public var includeDefaults: Bool?
        public var local: Bool?
        public var masterTimeout: String?

        public init(
            flatSettings: Bool? = nil,
            settingsFilter: ElasticElasticsearchContracts1.ComponentTemplate.Request.GetNameQuery.SettingsFilter? = nil,
            includeDefaults: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil
        ) {
            self.flatSettings = flatSettings
            self.settingsFilter = settingsFilter
            self.includeDefaults = includeDefaults
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostQuery: Hashable, Sendable, Form.Coded {
        public var create: Bool?
        public var cause: String?
        public var masterTimeout: String?

        public init(create: Bool? = nil, cause: String? = nil, masterTimeout: String? = nil) {
            self.create = create
            self.cause = cause
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping
        public var version: Int64?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var deprecated: Bool?

        @inline(never)
        public init(template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping, version: Int64? = nil, meta: [String: JSON]? = nil, deprecated: Bool? = nil) {
            self.template = template
            self.version = version
            self.meta = meta
            self.deprecated = deprecated
        }
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var create: Bool?
        public var cause: String?
        public var masterTimeout: String?

        public init(create: Bool? = nil, cause: String? = nil, masterTimeout: String? = nil) {
            self.create = create
            self.cause = cause
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping
        public var version: Int64?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var deprecated: Bool?

        @inline(never)
        public init(template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping, version: Int64? = nil, meta: [String: JSON]? = nil, deprecated: Bool? = nil) {
            self.template = template
            self.version = version
            self.meta = meta
            self.deprecated = deprecated
        }
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Request {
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

extension ElasticElasticsearchContracts1.ComponentTemplate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var local: Bool?

        public init(masterTimeout: String? = nil, local: Bool? = nil) {
            self.masterTimeout = masterTimeout
            self.local = local
        }
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var flatSettings: Bool?
        public var settingsFilter: ElasticElasticsearchContracts1.ComponentTemplate.Request.GetQuery.SettingsFilter?
        public var includeDefaults: Bool?
        public var local: Bool?
        public var masterTimeout: String?

        public init(
            flatSettings: Bool? = nil,
            settingsFilter: ElasticElasticsearchContracts1.ComponentTemplate.Request.GetQuery.SettingsFilter? = nil,
            includeDefaults: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil
        ) {
            self.flatSettings = flatSettings
            self.settingsFilter = settingsFilter
            self.includeDefaults = includeDefaults
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetName: Hashable, Sendable, JSON.Coded {
        public var componentTemplates: [Elastic.Elasticsearch.ClusterComponentTemplate]

        public init(componentTemplates: [Elastic.Elasticsearch.ClusterComponentTemplate]) {
            self.componentTemplates = componentTemplates
        }
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var componentTemplates: [Elastic.Elasticsearch.ClusterComponentTemplate]

        public init(componentTemplates: [Elastic.Elasticsearch.ClusterComponentTemplate]) {
            self.componentTemplates = componentTemplates
        }
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Request.GetNameQuery.SettingsFilter {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Request.GetNameQuery {
    public indirect enum SettingsFilter: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Request.GetQuery.SettingsFilter {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts1.ComponentTemplate.Request.GetQuery {
    public indirect enum SettingsFilter: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
