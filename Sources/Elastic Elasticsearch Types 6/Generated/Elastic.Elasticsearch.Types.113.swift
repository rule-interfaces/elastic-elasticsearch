public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingIpProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingIpProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingIpProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingIpProperty.SyntheticSourceKeep?
        public var copyTo: Elastic.Elasticsearch.Fields?
        public var store: Bool?
        public var docValues: Elastic.Elasticsearch.MappingDocValues?
        public var boost: Double?
        public var index: Bool?
        public var ignoreMalformed: Bool?
        public var nullValue: String?
        public var onScriptError: Elastic.Elasticsearch.MappingIpProperty.OnScriptError?
        public var script: Elastic.Elasticsearch.Script?
        public var timeSeriesDimension: Bool?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingIpProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingIpProperty.SyntheticSourceKeep? = nil,
            copyTo: Elastic.Elasticsearch.Fields? = nil,
            store: Bool? = nil,
            docValues: Elastic.Elasticsearch.MappingDocValues? = nil,
            boost: Double? = nil,
            index: Bool? = nil,
            ignoreMalformed: Bool? = nil,
            nullValue: String? = nil,
            onScriptError: Elastic.Elasticsearch.MappingIpProperty.OnScriptError? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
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
            self.index = index
            self.ignoreMalformed = ignoreMalformed
            self.nullValue = nullValue
            self.onScriptError = onScriptError
            self.script = script
            self.timeSeriesDimension = timeSeriesDimension
            self.type = .ip
        }

        private init(
            type: Elastic.Elasticsearch.MappingIpProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingIpProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingIpProperty.SyntheticSourceKeep?,
            copyTo: Elastic.Elasticsearch.Fields?,
            store: Bool?,
            docValues: Elastic.Elasticsearch.MappingDocValues?,
            boost: Double?,
            index: Bool?,
            ignoreMalformed: Bool?,
            nullValue: String?,
            onScriptError: Elastic.Elasticsearch.MappingIpProperty.OnScriptError?,
            script: Elastic.Elasticsearch.Script?,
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
            self.index = index
            self.ignoreMalformed = ignoreMalformed
            self.nullValue = nullValue
            self.onScriptError = onScriptError
            self.script = script
            self.timeSeriesDimension = timeSeriesDimension
        }
    }
}

extension Elastic.Elasticsearch.MappingIpProperty.Dynamic {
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

extension Elastic.Elasticsearch.MappingIpProperty.SyntheticSourceKeep {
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

extension Elastic.Elasticsearch.MappingIpProperty.OnScriptError {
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

extension Elastic.Elasticsearch.MappingIpProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingIpProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingIpProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingIpProperty {
    public enum OnScriptError: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case `continue`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingIpProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ip
    }
}
