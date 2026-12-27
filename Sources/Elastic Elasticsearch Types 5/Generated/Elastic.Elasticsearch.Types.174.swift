public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestGeoGridProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var tileType: Elastic.Elasticsearch.IngestGeoGridProcessor.TileType
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var targetField: String?
        public var parentField: String?
        public var childrenField: String?
        public var nonChildrenField: String?
        public var precisionField: String?
        public var ignoreMissing: Bool?
        public var targetFormat: Elastic.Elasticsearch.IngestGeoGridProcessor.TargetFormat?

        public init(
            field: String,
            tileType: Elastic.Elasticsearch.IngestGeoGridProcessor.TileType,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            targetField: String? = nil,
            parentField: String? = nil,
            childrenField: String? = nil,
            nonChildrenField: String? = nil,
            precisionField: String? = nil,
            ignoreMissing: Bool? = nil,
            targetFormat: Elastic.Elasticsearch.IngestGeoGridProcessor.TargetFormat? = nil
        ) {
            self.field = field
            self.tileType = tileType
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.targetField = targetField
            self.parentField = parentField
            self.childrenField = childrenField
            self.nonChildrenField = nonChildrenField
            self.precisionField = precisionField
            self.ignoreMissing = ignoreMissing
            self.targetFormat = targetFormat
        }
    }
}

extension Elastic.Elasticsearch.IngestGeoGridProcessor.TileType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "geotile": .geotile
            case "geohex": .geohex
            case "geohash": .geohash
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .geotile: "geotile"
        case .geohex: "geohex"
        case .geohash: "geohash"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IngestGeoGridProcessor.TargetFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "geojson": .geojson
            case "wkt": .wkt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .geojson: "geojson"
        case .wkt: "wkt"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IngestGeoGridProcessor {
    public enum TileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case geotile
        case geohex
        case geohash
        case other(String)
    }
}

extension Elastic.Elasticsearch.IngestGeoGridProcessor {
    public enum TargetFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case geojson
        case wkt
        case other(String)
    }
}
