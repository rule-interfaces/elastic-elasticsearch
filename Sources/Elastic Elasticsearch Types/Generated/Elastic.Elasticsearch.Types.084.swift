public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingBooleanProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingBooleanProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingBooleanProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingBooleanProperty.SyntheticSourceKeep?
        public var copyTo: Elastic.Elasticsearch.Fields?
        public var store: Bool?
        public var docValues: Elastic.Elasticsearch.MappingDocValues?
        public var boost: Double?
        public var fielddata: Elastic.Elasticsearch.IndicesNumericFielddata?
        public var index: Bool?
        public var nullValue: Bool?
        public var ignoreMalformed: Bool?
        public var script: Elastic.Elasticsearch.Script?
        public var onScriptError: Elastic.Elasticsearch.MappingBooleanProperty.OnScriptError?
        public var timeSeriesDimension: Bool?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingBooleanProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingBooleanProperty.SyntheticSourceKeep? = nil,
            copyTo: Elastic.Elasticsearch.Fields? = nil,
            store: Bool? = nil,
            docValues: Elastic.Elasticsearch.MappingDocValues? = nil,
            boost: Double? = nil,
            fielddata: Elastic.Elasticsearch.IndicesNumericFielddata? = nil,
            index: Bool? = nil,
            nullValue: Bool? = nil,
            ignoreMalformed: Bool? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            onScriptError: Elastic.Elasticsearch.MappingBooleanProperty.OnScriptError? = nil,
            timeSeriesDimension: Bool? = nil
        ) {
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.copyTo = copyTo
            self.store = store
            self.docValues = docValues
            self.boost = boost
            self.fielddata = fielddata
            self.index = index
            self.nullValue = nullValue
            self.ignoreMalformed = ignoreMalformed
            self.script = script
            self.onScriptError = onScriptError
            self.timeSeriesDimension = timeSeriesDimension
            self.type = .boolean
        }

        private init(
            type: Elastic.Elasticsearch.MappingBooleanProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingBooleanProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingBooleanProperty.SyntheticSourceKeep?,
            copyTo: Elastic.Elasticsearch.Fields?,
            store: Bool?,
            docValues: Elastic.Elasticsearch.MappingDocValues?,
            boost: Double?,
            fielddata: Elastic.Elasticsearch.IndicesNumericFielddata?,
            index: Bool?,
            nullValue: Bool?,
            ignoreMalformed: Bool?,
            script: Elastic.Elasticsearch.Script?,
            onScriptError: Elastic.Elasticsearch.MappingBooleanProperty.OnScriptError?,
            timeSeriesDimension: Bool?
        ) {
            self.type = type
            self.meta = meta
            self.properties = properties
            self.ignoreAbove = ignoreAbove
            self.dynamic = dynamic
            self.fields = fields
            self.syntheticSourceKeep = syntheticSourceKeep
            self.copyTo = copyTo
            self.store = store
            self.docValues = docValues
            self.boost = boost
            self.fielddata = fielddata
            self.index = index
            self.nullValue = nullValue
            self.ignoreMalformed = ignoreMalformed
            self.script = script
            self.onScriptError = onScriptError
            self.timeSeriesDimension = timeSeriesDimension
        }
    }
}

extension Elastic.Elasticsearch.MappingBooleanProperty.Dynamic {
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

extension Elastic.Elasticsearch.MappingBooleanProperty.SyntheticSourceKeep {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "arrays": .arrays
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .arrays: "arrays"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingBooleanProperty.OnScriptError {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fail": .fail
            case "continue": .`continue`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "fail"
        case .`continue`: "continue"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingBooleanProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingBooleanProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingBooleanProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingBooleanProperty {
    public enum OnScriptError: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case `continue`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingBooleanProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean
    }
}
