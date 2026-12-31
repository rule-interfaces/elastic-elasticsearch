import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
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

extension ElasticElasticsearchContracts3.DataStream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mappings: Mappings.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Mappings.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Mappings.Reply.Get
            func replace(
                name: String,
                _ query: ElasticElasticsearchContracts3.DataStream.Mappings.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Mappings.Reply.Replace
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Mappings: HTTP.Interface {}

extension ElasticElasticsearchContracts3.DataStream.Mappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_data_stream"
        \.name
        "_mappings"
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Mappings.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Mappings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_data_stream"
        \.name
        "_mappings"
        HTTP.Query.form(ElasticElasticsearchContracts3.DataStream.Mappings.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Mappings {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.DataStream.Mappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Mappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?
        public var masterTimeout: String?
        public var timeout: String?

        public init(dryRun: Bool? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.dryRun = dryRun
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Mappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var allField: Elastic.Elasticsearch.MappingAllField?
        public var dateDetection: Bool?
        public var dynamic: ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace.Dynamic?
        public var dynamicDateFormats: [String]?
        public var dynamicTemplates: [[String: Elastic.Elasticsearch.MappingDynamicTemplate]]?
        @Named("_field_names")
        public var fieldNames: Elastic.Elasticsearch.MappingFieldNamesField?
        public var indexField: Elastic.Elasticsearch.MappingIndexField?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var numericDetection: Bool?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        @Named("_routing")
        public var routing: Elastic.Elasticsearch.MappingRoutingField?
        @Named("_size")
        public var size: Elastic.Elasticsearch.MappingSizeField?
        @Named("_source")
        public var source: Elastic.Elasticsearch.MappingSourceField?
        public var runtime: [String: Elastic.Elasticsearch.MappingRuntimeField]?
        public var enabled: Bool?
        public var subobjects: ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace.Subobjects?
        @Named("_data_stream_timestamp")
        public var dataStreamTimestamp: Elastic.Elasticsearch.MappingDataStreamTimestamp?

        public init(
            allField: Elastic.Elasticsearch.MappingAllField? = nil,
            dateDetection: Bool? = nil,
            dynamic: ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace.Dynamic? = nil,
            dynamicDateFormats: [String]? = nil,
            dynamicTemplates: [[String: Elastic.Elasticsearch.MappingDynamicTemplate]]? = nil,
            fieldNames: Elastic.Elasticsearch.MappingFieldNamesField? = nil,
            indexField: Elastic.Elasticsearch.MappingIndexField? = nil,
            meta: [String: JSON]? = nil,
            numericDetection: Bool? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            routing: Elastic.Elasticsearch.MappingRoutingField? = nil,
            size: Elastic.Elasticsearch.MappingSizeField? = nil,
            source: Elastic.Elasticsearch.MappingSourceField? = nil,
            runtime: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
            enabled: Bool? = nil,
            subobjects: ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace.Subobjects? = nil,
            dataStreamTimestamp: Elastic.Elasticsearch.MappingDataStreamTimestamp? = nil
        ) {
            self.allField = allField
            self.dateDetection = dateDetection
            self.dynamic = dynamic
            self.dynamicDateFormats = dynamicDateFormats
            self.dynamicTemplates = dynamicTemplates
            self.fieldNames = fieldNames
            self.indexField = indexField
            self.meta = meta
            self.numericDetection = numericDetection
            self.properties = properties
            self.routing = routing
            self.size = size
            self.source = source
            self.runtime = runtime
            self.enabled = enabled
            self.subobjects = subobjects
            self.dataStreamTimestamp = dataStreamTimestamp
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Mappings {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.DataStream.Mappings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var dataStreams: [Elastic.Elasticsearch.IndicesGetDataStreamMappingsDataStreamMappings]

        public init(dataStreams: [Elastic.Elasticsearch.IndicesGetDataStreamMappingsDataStreamMappings]) {
            self.dataStreams = dataStreams
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Mappings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var dataStreams: [Elastic.Elasticsearch.IndicesPutDataStreamMappingsUpdatedDataStreamMappings]

        public init(dataStreams: [Elastic.Elasticsearch.IndicesPutDataStreamMappingsUpdatedDataStreamMappings]) {
            self.dataStreams = dataStreams
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace.Dynamic {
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

extension ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace.Subobjects {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace {
    public enum Subobjects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}
