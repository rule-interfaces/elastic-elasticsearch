public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingGeoPointProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingGeoPointProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingGeoPointProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingGeoPointProperty.SyntheticSourceKeep?
        public var copyTo: Elastic.Elasticsearch.Fields?
        public var store: Bool?
        public var docValues: Elastic.Elasticsearch.MappingDocValues?
        public var ignoreMalformed: Bool?
        public var ignoreZValue: Bool?
        public var nullValue: Elastic.Elasticsearch.GeoLocation?
        public var index: Bool?
        public var onScriptError: Elastic.Elasticsearch.MappingGeoPointProperty.OnScriptError?
        public var script: Elastic.Elasticsearch.Script?
        public var timeSeriesMetric: Elastic.Elasticsearch.MappingGeoPointProperty.TimeSeriesMetric?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingGeoPointProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingGeoPointProperty.SyntheticSourceKeep? = nil,
            copyTo: Elastic.Elasticsearch.Fields? = nil,
            store: Bool? = nil,
            docValues: Elastic.Elasticsearch.MappingDocValues? = nil,
            ignoreMalformed: Bool? = nil,
            ignoreZValue: Bool? = nil,
            nullValue: Elastic.Elasticsearch.GeoLocation? = nil,
            index: Bool? = nil,
            onScriptError: Elastic.Elasticsearch.MappingGeoPointProperty.OnScriptError? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            timeSeriesMetric: Elastic.Elasticsearch.MappingGeoPointProperty.TimeSeriesMetric? = nil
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
            self.ignoreMalformed = ignoreMalformed
            self.ignoreZValue = ignoreZValue
            self.nullValue = nullValue
            self.index = index
            self.onScriptError = onScriptError
            self.script = script
            self.timeSeriesMetric = timeSeriesMetric
            self.type = .geoPoint
        }

        private init(
            type: Elastic.Elasticsearch.MappingGeoPointProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingGeoPointProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingGeoPointProperty.SyntheticSourceKeep?,
            copyTo: Elastic.Elasticsearch.Fields?,
            store: Bool?,
            docValues: Elastic.Elasticsearch.MappingDocValues?,
            ignoreMalformed: Bool?,
            ignoreZValue: Bool?,
            nullValue: Elastic.Elasticsearch.GeoLocation?,
            index: Bool?,
            onScriptError: Elastic.Elasticsearch.MappingGeoPointProperty.OnScriptError?,
            script: Elastic.Elasticsearch.Script?,
            timeSeriesMetric: Elastic.Elasticsearch.MappingGeoPointProperty.TimeSeriesMetric?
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
            self.ignoreMalformed = ignoreMalformed
            self.ignoreZValue = ignoreZValue
            self.nullValue = nullValue
            self.index = index
            self.onScriptError = onScriptError
            self.script = script
            self.timeSeriesMetric = timeSeriesMetric
        }
    }
}

extension Elastic.Elasticsearch.MappingGeoPointProperty.Dynamic {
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

extension Elastic.Elasticsearch.MappingGeoPointProperty.SyntheticSourceKeep {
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

extension Elastic.Elasticsearch.MappingGeoPointProperty.OnScriptError {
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

extension Elastic.Elasticsearch.MappingGeoPointProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingGeoPointProperty.TimeSeriesMetric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gauge": .gauge
            case "counter": .counter
            case "position": .position
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gauge: "gauge"
        case .counter: "counter"
        case .position: "position"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingGeoPointProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingGeoPointProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingGeoPointProperty {
    public enum OnScriptError: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case `continue`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingGeoPointProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case geoPoint = "geo_point"
    }
}

extension Elastic.Elasticsearch.MappingGeoPointProperty {
    public enum TimeSeriesMetric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gauge
        case counter
        case position
        case other(String)
    }
}
