import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingTypeMapping: Hashable, Sendable, JSON.Coded {
        public var allField: Elastic.Elasticsearch.MappingAllField?
        public var dateDetection: Bool?
        public var dynamic: Elastic.Elasticsearch.MappingTypeMapping.Dynamic?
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
        public var subobjects: Elastic.Elasticsearch.MappingTypeMapping.Subobjects?
        @Named("_data_stream_timestamp")
        public var dataStreamTimestamp: Elastic.Elasticsearch.MappingDataStreamTimestamp?

        public init(
            allField: Elastic.Elasticsearch.MappingAllField? = nil,
            dateDetection: Bool? = nil,
            dynamic: Elastic.Elasticsearch.MappingTypeMapping.Dynamic? = nil,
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
            subobjects: Elastic.Elasticsearch.MappingTypeMapping.Subobjects? = nil,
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

extension Elastic.Elasticsearch.MappingTypeMapping.Dynamic {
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

extension Elastic.Elasticsearch.MappingTypeMapping.Subobjects {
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

extension Elastic.Elasticsearch.MappingTypeMapping {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingTypeMapping {
    public enum Subobjects: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}
