public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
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

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Template: Template.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts3.Template.RequestValues.GetNameQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesTemplateMapping]
            func callAsFunction(
                name: String,
                _ query: ElasticElasticsearchContracts3.Template.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts3.Template.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func put(
                name: String,
                _ query: ElasticElasticsearchContracts3.Template.RequestValues.PutQuery,
                _ request: ElasticElasticsearchContracts3.Template.RequestValues.Put
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(
                name: String,
                _ query: ElasticElasticsearchContracts3.Template.RequestValues.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func head(name: String, _ query: ElasticElasticsearchContracts3.Template.RequestValues.HeadQuery) async throws(Elastic.Elasticsearch.Failure)
            func get(_ query: ElasticElasticsearchContracts3.Template.RequestValues.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesTemplateMapping]
        }
    }
}

extension ElasticElasticsearchContracts3.Template: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Template.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Template.RequestValues.GetNameQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Template.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Template.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Template.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts3.Template.Put: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Template.RequestValues.PutQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Template.RequestValues.Put.self)
    }
}

extension ElasticElasticsearchContracts3.Template.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Template.RequestValues.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Template.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "_template"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Template.RequestValues.HeadQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Template.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_template"
        HTTP.Query.form(ElasticElasticsearchContracts3.Template.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Template {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.Template.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var flatSettings: Bool?
        public var local: Bool?
        public var masterTimeout: String?

        public init(flatSettings: Bool? = nil, local: Bool? = nil, masterTimeout: String? = nil) {
            self.flatSettings = flatSettings
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Template.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var create: Bool?
        public var masterTimeout: String?
        public var order: Int64?
        public var cause: String?

        public init(create: Bool? = nil, masterTimeout: String? = nil, order: Int64? = nil, cause: String? = nil) {
            self.create = create
            self.masterTimeout = masterTimeout
            self.order = order
            self.cause = cause
        }
    }
}

extension ElasticElasticsearchContracts3.Template.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var aliases: [String: Elastic.Elasticsearch.IndicesAlias]?
        public var indexPatterns: ElasticElasticsearchContracts3.Template.RequestValues.CallAsFunction.IndexPatterns?
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping?
        public var order: Int64?
        public var settings: Elastic.Elasticsearch.IndicesIndexSettings?
        public var version: Int64?

        @inline(never)
        public init(
            aliases: [String: Elastic.Elasticsearch.IndicesAlias]? = nil,
            indexPatterns: ElasticElasticsearchContracts3.Template.RequestValues.CallAsFunction.IndexPatterns? = nil,
            mappings: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            order: Int64? = nil,
            settings: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
            version: Int64? = nil
        ) {
            self.aliases = aliases
            self.indexPatterns = indexPatterns
            self.mappings = mappings
            self.order = order
            self.settings = settings
            self.version = version
        }
    }
}

extension ElasticElasticsearchContracts3.Template.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutQuery: Hashable, Sendable, Form.Coded {
        public var create: Bool?
        public var masterTimeout: String?
        public var order: Int64?
        public var cause: String?

        public init(create: Bool? = nil, masterTimeout: String? = nil, order: Int64? = nil, cause: String? = nil) {
            self.create = create
            self.masterTimeout = masterTimeout
            self.order = order
            self.cause = cause
        }
    }
}

extension ElasticElasticsearchContracts3.Template.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Put: Hashable, Sendable, JSON.Coded {
        public var aliases: [String: Elastic.Elasticsearch.IndicesAlias]?
        public var indexPatterns: ElasticElasticsearchContracts3.Template.RequestValues.Put.IndexPatterns?
        public var mappings: Elastic.Elasticsearch.MappingTypeMapping?
        public var order: Int64?
        public var settings: Elastic.Elasticsearch.IndicesIndexSettings?
        public var version: Int64?

        @inline(never)
        public init(
            aliases: [String: Elastic.Elasticsearch.IndicesAlias]? = nil,
            indexPatterns: ElasticElasticsearchContracts3.Template.RequestValues.Put.IndexPatterns? = nil,
            mappings: Elastic.Elasticsearch.MappingTypeMapping? = nil,
            order: Int64? = nil,
            settings: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
            version: Int64? = nil
        ) {
            self.aliases = aliases
            self.indexPatterns = indexPatterns
            self.mappings = mappings
            self.order = order
            self.settings = settings
            self.version = version
        }
    }
}

extension ElasticElasticsearchContracts3.Template.RequestValues {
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

extension ElasticElasticsearchContracts3.Template.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadQuery: Hashable, Sendable, Form.Coded {
        public var flatSettings: Bool?
        public var local: Bool?
        public var masterTimeout: String?

        public init(flatSettings: Bool? = nil, local: Bool? = nil, masterTimeout: String? = nil) {
            self.flatSettings = flatSettings
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Template.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var flatSettings: Bool?
        public var local: Bool?
        public var masterTimeout: String?

        public init(flatSettings: Bool? = nil, local: Bool? = nil, masterTimeout: String? = nil) {
            self.flatSettings = flatSettings
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Template.RequestValues.CallAsFunction.IndexPatterns {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Template.RequestValues.CallAsFunction {
    public enum IndexPatterns: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts3.Template.RequestValues.Put.IndexPatterns {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Template.RequestValues.Put {
    public enum IndexPatterns: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
