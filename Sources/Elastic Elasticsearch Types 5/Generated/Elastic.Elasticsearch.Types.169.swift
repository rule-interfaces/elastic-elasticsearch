public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestEnrichProcessor: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var policyName: String
        public var targetField: String
        public var description: String?
        public var `if`: Elastic.Elasticsearch.Script?
        public var ignoreFailure: Bool?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var tag: String?
        public var ignoreMissing: Bool?
        public var maxMatches: Int64?
        public var override: Bool?
        public var shapeRelation: Elastic.Elasticsearch.IngestEnrichProcessor.ShapeRelation?

        public init(
            field: String,
            policyName: String,
            targetField: String,
            description: String? = nil,
            if: Elastic.Elasticsearch.Script? = nil,
            ignoreFailure: Bool? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            tag: String? = nil,
            ignoreMissing: Bool? = nil,
            maxMatches: Int64? = nil,
            override: Bool? = nil,
            shapeRelation: Elastic.Elasticsearch.IngestEnrichProcessor.ShapeRelation? = nil
        ) {
            self.field = field
            self.policyName = policyName
            self.targetField = targetField
            self.description = description
            self.`if` = `if`
            self.ignoreFailure = ignoreFailure
            self.onFailure = onFailure
            self.tag = tag
            self.ignoreMissing = ignoreMissing
            self.maxMatches = maxMatches
            self.override = override
            self.shapeRelation = shapeRelation
        }
    }
}

extension Elastic.Elasticsearch.IngestEnrichProcessor.ShapeRelation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "intersects": .intersects
            case "disjoint": .disjoint
            case "within": .within
            case "contains": .contains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .intersects: "intersects"
        case .disjoint: "disjoint"
        case .within: "within"
        case .contains: "contains"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IngestEnrichProcessor {
    public enum ShapeRelation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case intersects
        case disjoint
        case within
        case contains
        case other(String)
    }
}
