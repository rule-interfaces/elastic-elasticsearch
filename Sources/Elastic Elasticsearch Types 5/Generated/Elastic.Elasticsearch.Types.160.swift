public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestCircleProcessor: Hashable, Sendable, JSON.Coded {
        public var errorDistance: Double
        public var field: String
        public var shapeType: Elastic.Elasticsearch.IngestCircleProcessor.ShapeType
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var ignoreMissing: Bool?
        public var targetField: String?

        public init(
            errorDistance: Double,
            field: String,
            shapeType: Elastic.Elasticsearch.IngestCircleProcessor.ShapeType,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            ignoreMissing: Bool? = nil,
            targetField: String? = nil
        ) {
            self.errorDistance = errorDistance
            self.field = field
            self.shapeType = shapeType
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.ignoreMissing = ignoreMissing
            self.targetField = targetField
        }
    }
}

extension Elastic.Elasticsearch.IngestCircleProcessor.ShapeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "geo_shape": .geoShape
            case "shape": .shape
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .geoShape: "geo_shape"
        case .shape: "shape"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IngestCircleProcessor {
    public enum ShapeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case geoShape
        case shape
        case other(String)
    }
}
