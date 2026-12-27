public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingShapeProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingShapeProperty.TypeValue
        public var meta: [String: String]?
        public var properties: [String: Elastic.Elasticsearch.MappingProperty]?
        public var ignoreAbove: Int64?
        public var dynamic: Elastic.Elasticsearch.MappingShapeProperty.Dynamic?
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var syntheticSourceKeep: Elastic.Elasticsearch.MappingShapeProperty.SyntheticSourceKeep?
        public var copyTo: Elastic.Elasticsearch.Fields?
        public var store: Bool?
        public var docValues: Elastic.Elasticsearch.MappingDocValues?
        public var coerce: Bool?
        public var ignoreMalformed: Bool?
        public var ignoreZValue: Bool?
        public var orientation: Elastic.Elasticsearch.MappingShapeProperty.Orientation?

        public init(
            meta: [String: String]? = nil,
            properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            ignoreAbove: Int64? = nil,
            dynamic: Elastic.Elasticsearch.MappingShapeProperty.Dynamic? = nil,
            fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingShapeProperty.SyntheticSourceKeep? = nil,
            copyTo: Elastic.Elasticsearch.Fields? = nil,
            store: Bool? = nil,
            docValues: Elastic.Elasticsearch.MappingDocValues? = nil,
            coerce: Bool? = nil,
            ignoreMalformed: Bool? = nil,
            ignoreZValue: Bool? = nil,
            orientation: Elastic.Elasticsearch.MappingShapeProperty.Orientation? = nil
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
            self.coerce = coerce
            self.ignoreMalformed = ignoreMalformed
            self.ignoreZValue = ignoreZValue
            self.orientation = orientation
            self.type = .shape
        }

        private init(
            type: Elastic.Elasticsearch.MappingShapeProperty.TypeValue,
            meta: [String: String]?,
            properties: [String: Elastic.Elasticsearch.MappingProperty]?,
            ignoreAbove: Int64?,
            dynamic: Elastic.Elasticsearch.MappingShapeProperty.Dynamic?,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            syntheticSourceKeep: Elastic.Elasticsearch.MappingShapeProperty.SyntheticSourceKeep?,
            copyTo: Elastic.Elasticsearch.Fields?,
            store: Bool?,
            docValues: Elastic.Elasticsearch.MappingDocValues?,
            coerce: Bool?,
            ignoreMalformed: Bool?,
            ignoreZValue: Bool?,
            orientation: Elastic.Elasticsearch.MappingShapeProperty.Orientation?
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
            self.coerce = coerce
            self.ignoreMalformed = ignoreMalformed
            self.ignoreZValue = ignoreZValue
            self.orientation = orientation
        }
    }
}

extension Elastic.Elasticsearch.MappingShapeProperty.Dynamic {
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

extension Elastic.Elasticsearch.MappingShapeProperty.SyntheticSourceKeep {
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

extension Elastic.Elasticsearch.MappingShapeProperty.Orientation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "right": .right
            case "RIGHT": .right2
            case "counterclockwise": .counterclockwise
            case "ccw": .ccw
            case "left": .left
            case "LEFT": .left2
            case "clockwise": .clockwise
            case "cw": .cw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .right: "right"
        case .right2: "RIGHT"
        case .counterclockwise: "counterclockwise"
        case .ccw: "ccw"
        case .left: "left"
        case .left2: "LEFT"
        case .clockwise: "clockwise"
        case .cw: "cw"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MappingShapeProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingShapeProperty {
    public enum Dynamic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case runtime
        case `true`
        case `false`
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingShapeProperty {
    public enum SyntheticSourceKeep: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case arrays
        case all
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingShapeProperty {
    public enum Orientation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case right
        case right2
        case counterclockwise
        case ccw
        case left
        case left2
        case clockwise
        case cw
        case other(String)
    }
}

extension Elastic.Elasticsearch.MappingShapeProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shape
    }
}
