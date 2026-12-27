public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsGeoLineAggregation: Hashable, Sendable, JSON.Coded {
        public var point: Elastic.Elasticsearch.AggregationsGeoLinePoint
        public var sort: Elastic.Elasticsearch.AggregationsGeoLineSort?
        public var includeSort: Bool?
        public var sortOrder: Elastic.Elasticsearch.AggregationsGeoLineAggregation.SortOrder?
        public var size: Int64?

        public init(
            point: Elastic.Elasticsearch.AggregationsGeoLinePoint,
            sort: Elastic.Elasticsearch.AggregationsGeoLineSort? = nil,
            includeSort: Bool? = nil,
            sortOrder: Elastic.Elasticsearch.AggregationsGeoLineAggregation.SortOrder? = nil,
            size: Int64? = nil
        ) {
            self.point = point
            self.sort = sort
            self.includeSort = includeSort
            self.sortOrder = sortOrder
            self.size = size
        }
    }
}

extension Elastic.Elasticsearch.AggregationsGeoLineAggregation.SortOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.AggregationsGeoLineAggregation {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
