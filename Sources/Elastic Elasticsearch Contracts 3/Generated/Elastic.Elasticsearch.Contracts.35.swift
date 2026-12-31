import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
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
    public struct Mapping: Mapping.Interface, Sendable {
        public protocol Interface {
            var field: ElasticElasticsearchContracts3.Mapping.Field { get }
            func get(
                _ query: ElasticElasticsearchContracts3.Mapping.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetMappingIndexMappingRecord]
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts3.Mapping.Request.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetMappingIndexMappingRecord]
            func create(
                index: String,
                _ query: ElasticElasticsearchContracts3.Mapping.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts3.Mapping.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesResponseBase
            func replace(
                index: String,
                _ query: ElasticElasticsearchContracts3.Mapping.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts3.Mapping.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesResponseBase
        }
    }
}

extension ElasticElasticsearchContracts3.Mapping: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Mapping.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_mapping"
        HTTP.Query.form(ElasticElasticsearchContracts3.Mapping.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Mapping.GetIndex: HTTP.Operation {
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
        "_mapping"
        HTTP.Query.form(ElasticElasticsearchContracts3.Mapping.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Mapping.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_mapping"
        HTTP.Query.form(ElasticElasticsearchContracts3.Mapping.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Mapping.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts3.Mapping.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except(
            "_component_template/{}",
            "_connector/{}",
            "_data_stream/{}",
            "_index_template/{}",
            "_inference/{}",
            "_query_rules/{}",
            "_scripts/{}",
            "_snapshot/{}",
            "_synonyms/{}",
            "_template/{}",
            "_transform/{}"
        )
        \.index
        "_mapping"
        HTTP.Query.form(ElasticElasticsearchContracts3.Mapping.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Mapping.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts3.Mapping {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.Mapping.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var local: Bool?
        public var masterTimeout: String?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil, local: Bool? = nil, masterTimeout: String? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Mapping.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var local: Bool?
        public var masterTimeout: String?

        public init(allowNoIndices: Bool? = nil, expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil, ignoreUnavailable: Bool? = nil, local: Bool? = nil, masterTimeout: String? = nil) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.local = local
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.Mapping.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?
        public var timeout: String?
        public var writeIndexOnly: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            masterTimeout: String? = nil,
            timeout: String? = nil,
            writeIndexOnly: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.writeIndexOnly = writeIndexOnly
        }
    }
}

extension ElasticElasticsearchContracts3.Mapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dateDetection: Bool?
        public var dynamic: ElasticElasticsearchContracts3.Mapping.Request.Create.Dynamic?
        public var dynamicDateFormats: [String]?
        public var dynamicTemplates: [[String: Elastic.Elasticsearch.MappingDynamicTemplate]]?
        @Named("_field_names")
        public var fieldNames: Elastic.Elasticsearch.MappingFieldNamesField?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var numericDetection: Bool?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        @Named("_routing")
        public var routing: Elastic.Elasticsearch.MappingRoutingField?
        @Named("_source")
        public var source: Elastic.Elasticsearch.MappingSourceField?
        public var runtime: [String: Elastic.Elasticsearch.MappingRuntimeField]?

        public init(
            dateDetection: Bool? = nil,
            dynamic: ElasticElasticsearchContracts3.Mapping.Request.Create.Dynamic? = nil,
            dynamicDateFormats: [String]? = nil,
            dynamicTemplates: [[String: Elastic.Elasticsearch.MappingDynamicTemplate]]? = nil,
            fieldNames: Elastic.Elasticsearch.MappingFieldNamesField? = nil,
            meta: [String: JSON]? = nil,
            numericDetection: Bool? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            routing: Elastic.Elasticsearch.MappingRoutingField? = nil,
            source: Elastic.Elasticsearch.MappingSourceField? = nil,
            runtime: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil
        ) {
            self.dateDetection = dateDetection
            self.dynamic = dynamic
            self.dynamicDateFormats = dynamicDateFormats
            self.dynamicTemplates = dynamicTemplates
            self.fieldNames = fieldNames
            self.meta = meta
            self.numericDetection = numericDetection
            self.properties = properties
            self.routing = routing
            self.source = source
            self.runtime = runtime
        }
    }
}

extension ElasticElasticsearchContracts3.Mapping.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?
        public var timeout: String?
        public var writeIndexOnly: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            masterTimeout: String? = nil,
            timeout: String? = nil,
            writeIndexOnly: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.writeIndexOnly = writeIndexOnly
        }
    }
}

extension ElasticElasticsearchContracts3.Mapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var dateDetection: Bool?
        public var dynamic: ElasticElasticsearchContracts3.Mapping.Request.Replace.Dynamic?
        public var dynamicDateFormats: [String]?
        public var dynamicTemplates: [[String: Elastic.Elasticsearch.MappingDynamicTemplate]]?
        @Named("_field_names")
        public var fieldNames: Elastic.Elasticsearch.MappingFieldNamesField?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var numericDetection: Bool?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        @Named("_routing")
        public var routing: Elastic.Elasticsearch.MappingRoutingField?
        @Named("_source")
        public var source: Elastic.Elasticsearch.MappingSourceField?
        public var runtime: [String: Elastic.Elasticsearch.MappingRuntimeField]?

        public init(
            dateDetection: Bool? = nil,
            dynamic: ElasticElasticsearchContracts3.Mapping.Request.Replace.Dynamic? = nil,
            dynamicDateFormats: [String]? = nil,
            dynamicTemplates: [[String: Elastic.Elasticsearch.MappingDynamicTemplate]]? = nil,
            fieldNames: Elastic.Elasticsearch.MappingFieldNamesField? = nil,
            meta: [String: JSON]? = nil,
            numericDetection: Bool? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            routing: Elastic.Elasticsearch.MappingRoutingField? = nil,
            source: Elastic.Elasticsearch.MappingSourceField? = nil,
            runtime: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil
        ) {
            self.dateDetection = dateDetection
            self.dynamic = dynamic
            self.dynamicDateFormats = dynamicDateFormats
            self.dynamicTemplates = dynamicTemplates
            self.fieldNames = fieldNames
            self.meta = meta
            self.numericDetection = numericDetection
            self.properties = properties
            self.routing = routing
            self.source = source
            self.runtime = runtime
        }
    }
}

extension ElasticElasticsearchContracts3.Mapping.Request.Create.Dynamic {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strict": .strict
            case "runtime": .runtime
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strict: "strict"
        case .runtime: "runtime"
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts3.Mapping.Request.Create {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension ElasticElasticsearchContracts3.Mapping.Request.Replace.Dynamic {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strict": .strict
            case "runtime": .runtime
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strict: "strict"
        case .runtime: "runtime"
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts3.Mapping.Request.Replace {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}
