public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesMappingLimitSettings: Hashable, Sendable, JSON.Coded {
        public var coerce: Bool?
        public var totalFields: Elastic.Elasticsearch.IndicesMappingLimitSettingsTotalFields?
        public var depth: Elastic.Elasticsearch.IndicesMappingLimitSettingsDepth?
        public var nestedFields: Elastic.Elasticsearch.IndicesMappingLimitSettingsNestedFields?
        public var nestedObjects: Elastic.Elasticsearch.IndicesMappingLimitSettingsNestedObjects?
        public var fieldNameLength: Elastic.Elasticsearch.IndicesMappingLimitSettingsFieldNameLength?
        public var dimensionFields: Elastic.Elasticsearch.IndicesMappingLimitSettingsDimensionFields?
        public var source: Elastic.Elasticsearch.IndicesMappingLimitSettingsSourceFields?
        public var ignoreMalformed: Elastic.Elasticsearch.IndicesMappingLimitSettings.IgnoreMalformed?

        public init(
            coerce: Bool? = nil,
            totalFields: Elastic.Elasticsearch.IndicesMappingLimitSettingsTotalFields? = nil,
            depth: Elastic.Elasticsearch.IndicesMappingLimitSettingsDepth? = nil,
            nestedFields: Elastic.Elasticsearch.IndicesMappingLimitSettingsNestedFields? = nil,
            nestedObjects: Elastic.Elasticsearch.IndicesMappingLimitSettingsNestedObjects? = nil,
            fieldNameLength: Elastic.Elasticsearch.IndicesMappingLimitSettingsFieldNameLength? = nil,
            dimensionFields: Elastic.Elasticsearch.IndicesMappingLimitSettingsDimensionFields? = nil,
            source: Elastic.Elasticsearch.IndicesMappingLimitSettingsSourceFields? = nil,
            ignoreMalformed: Elastic.Elasticsearch.IndicesMappingLimitSettings.IgnoreMalformed? = nil
        ) {
            self.coerce = coerce
            self.totalFields = totalFields
            self.depth = depth
            self.nestedFields = nestedFields
            self.nestedObjects = nestedObjects
            self.fieldNameLength = fieldNameLength
            self.dimensionFields = dimensionFields
            self.source = source
            self.ignoreMalformed = ignoreMalformed
        }
    }
}

extension Elastic.Elasticsearch.IndicesMappingLimitSettings.IgnoreMalformed {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.IndicesMappingLimitSettings {
    public enum IgnoreMalformed: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case text(String)
        case other(JSON)
    }
}
