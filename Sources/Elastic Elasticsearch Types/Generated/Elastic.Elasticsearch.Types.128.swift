public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingUnsignedLongNumberProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.SyntheticSourceKeep?
        public var copyTo: Elastic.Elasticsearch.Fields?
        public var store: Bool?
        public var docValues: Elastic.Elasticsearch.MappingDocValues?
        public var boost: Double?
        public var coerce: Bool?
        public var ignoreMalformed: Bool?
        public var index: Bool?
        public var onScriptError: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.OnScriptError?
        public var script: Elastic.Elasticsearch.Script?
        public var timeSeriesMetric: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.TimeSeriesMetric?
        public var timeSeriesDimension: Bool?
        public var nullValue: Int64?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.SyntheticSourceKeep? = nil,
            copyTo: Elastic.Elasticsearch.Fields? = nil,
            store: Bool? = nil,
            docValues: Elastic.Elasticsearch.MappingDocValues? = nil,
            boost: Double? = nil,
            coerce: Bool? = nil,
            ignoreMalformed: Bool? = nil,
            index: Bool? = nil,
            onScriptError: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.OnScriptError? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            timeSeriesMetric: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.TimeSeriesMetric? = nil,
            timeSeriesDimension: Bool? = nil,
            nullValue: Int64? = nil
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
            self.coerce = coerce
            self.ignoreMalformed = ignoreMalformed
            self.index = index
            self.onScriptError = onScriptError
            self.script = script
            self.timeSeriesMetric = timeSeriesMetric
            self.timeSeriesDimension = timeSeriesDimension
            self.nullValue = nullValue
            self.type = .unsignedLong
        }

        private init(
            type: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.SyntheticSourceKeep?,
            copyTo: Elastic.Elasticsearch.Fields?,
            store: Bool?,
            docValues: Elastic.Elasticsearch.MappingDocValues?,
            boost: Double?,
            coerce: Bool?,
            ignoreMalformed: Bool?,
            index: Bool?,
            onScriptError: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.OnScriptError?,
            script: Elastic.Elasticsearch.Script?,
            timeSeriesMetric: Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.TimeSeriesMetric?,
            timeSeriesDimension: Bool?,
            nullValue: Int64?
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
            self.coerce = coerce
            self.ignoreMalformed = ignoreMalformed
            self.index = index
            self.onScriptError = onScriptError
            self.script = script
            self.timeSeriesMetric = timeSeriesMetric
            self.timeSeriesDimension = timeSeriesDimension
            self.nullValue = nullValue
        }
    }
}

extension Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.Dynamic {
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

extension Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.SyntheticSourceKeep {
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

extension Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.OnScriptError {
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

extension Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.TimeSeriesMetric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gauge": .gauge
            case "counter": .counter
            case "summary": .summary
            case "histogram": .histogram
            case "position": .position
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gauge: "gauge"
        case .counter: "counter"
        case .summary: "summary"
        case .histogram: "histogram"
        case .position: "position"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingUnsignedLongNumberProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingUnsignedLongNumberProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingUnsignedLongNumberProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingUnsignedLongNumberProperty {
    public enum OnScriptError: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case `continue`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingUnsignedLongNumberProperty {
    public enum TimeSeriesMetric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gauge
        case counter
        case summary
        case histogram
        case position
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingUnsignedLongNumberProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unsignedLong = "unsigned_long"
    }
}
