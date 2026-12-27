public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesResolveIndexResolveIndexItem: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var attributes: [String]
        public var aliases: [String]?
        public var dataStream: String?
        public var mode: Elastic.Elasticsearch.IndicesResolveIndexResolveIndexItem.Mode?

        public init(name: String, attributes: [String], aliases: [String]? = nil, dataStream: String? = nil, mode: Elastic.Elasticsearch.IndicesResolveIndexResolveIndexItem.Mode? = nil) {
            self.name = name
            self.attributes = attributes
            self.aliases = aliases
            self.dataStream = dataStream
            self.mode = mode
        }
    }
}

extension Elastic.Elasticsearch.IndicesResolveIndexResolveIndexItem.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "time_series": .timeSeries
            case "logsdb": .logsdb
            case "lookup": .lookup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .timeSeries: "time_series"
        case .logsdb: "logsdb"
        case .lookup: "lookup"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesResolveIndexResolveIndexItem {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case timeSeries
        case logsdb
        case lookup
        case other(String)
    }
}
