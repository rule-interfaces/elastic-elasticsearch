public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlFilterRef: Hashable, Sendable, JSON.Coded {
        public var filterId: String
        public var filterType: Elastic.Elasticsearch.MlFilterRef.FilterType?

        public init(filterId: String, filterType: Elastic.Elasticsearch.MlFilterRef.FilterType? = nil) {
            self.filterId = filterId
            self.filterType = filterType
        }
    }
}

extension Elastic.Elasticsearch.MlFilterRef.FilterType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "include": .include
            case "exclude": .exclude
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .include: "include"
        case .exclude: "exclude"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlFilterRef {
    public enum FilterType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case include
        case exclude
        case other(String)
    }
}
