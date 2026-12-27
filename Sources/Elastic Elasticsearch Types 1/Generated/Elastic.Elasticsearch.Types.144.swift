public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesIndexRoutingRebalance: Hashable, Sendable, JSON.Coded {
        public var enable: Elastic.Elasticsearch.IndicesIndexRoutingRebalance.Enable

        public init(enable: Elastic.Elasticsearch.IndicesIndexRoutingRebalance.Enable) {
            self.enable = enable
        }
    }
}

extension Elastic.Elasticsearch.IndicesIndexRoutingRebalance.Enable {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "primaries": .primaries
            case "replicas": .replicas
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .primaries: "primaries"
        case .replicas: "replicas"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesIndexRoutingRebalance {
    public enum Enable: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case primaries
        case replicas
        case none
        case other(String)
    }
}
