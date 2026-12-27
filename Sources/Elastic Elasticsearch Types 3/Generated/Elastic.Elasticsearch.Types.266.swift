public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslGeoShapeFieldQuery: Hashable, Sendable, JSON.Coded {
        public var shape: JSON?
        public var indexedShape: Elastic.Elasticsearch.QueryDslFieldLookup?
        public var relation: Elastic.Elasticsearch.QueryDslGeoShapeFieldQuery.Relation?

        public init(shape: JSON? = nil, indexedShape: Elastic.Elasticsearch.QueryDslFieldLookup? = nil, relation: Elastic.Elasticsearch.QueryDslGeoShapeFieldQuery.Relation? = nil) {
            self.shape = shape
            self.indexedShape = indexedShape
            self.relation = relation
        }
    }
}

extension Elastic.Elasticsearch.QueryDslGeoShapeFieldQuery.Relation {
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

extension Elastic.Elasticsearch.QueryDslGeoShapeFieldQuery {
    public enum Relation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case intersects
        case disjoint
        case within
        case contains
        case other(String)
    }
}
