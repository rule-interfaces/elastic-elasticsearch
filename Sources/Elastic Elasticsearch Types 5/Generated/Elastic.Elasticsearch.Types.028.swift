public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesStatsIndicesStats: Hashable, Sendable, JSON.Coded {
        public var primaries: Elastic.Elasticsearch.IndicesStatsIndexStats?
        public var shards: [String: [Elastic.Elasticsearch.IndicesStatsShardStats]]?
        public var total: Elastic.Elasticsearch.IndicesStatsIndexStats?
        public var uuid: String?
        public var health: Elastic.Elasticsearch.IndicesStatsIndicesStats.Health?
        public var status: Elastic.Elasticsearch.IndicesStatsIndicesStats.Status?

        @inline(never)
        public init(
            primaries: Elastic.Elasticsearch.IndicesStatsIndexStats? = nil,
            shards: [String: [Elastic.Elasticsearch.IndicesStatsShardStats]]? = nil,
            total: Elastic.Elasticsearch.IndicesStatsIndexStats? = nil,
            uuid: String? = nil,
            health: Elastic.Elasticsearch.IndicesStatsIndicesStats.Health? = nil,
            status: Elastic.Elasticsearch.IndicesStatsIndicesStats.Status? = nil
        ) {
            self.primaries = primaries
            self.shards = shards
            self.total = total
            self.uuid = uuid
            self.health = health
            self.status = status
        }
    }
}

extension Elastic.Elasticsearch.IndicesStatsIndicesStats.Health {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "green": .green
            case "GREEN": .green2
            case "yellow": .yellow
            case "YELLOW": .yellow2
            case "red": .red
            case "RED": .red2
            case "unknown": .unknown
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .green: "green"
        case .green2: "GREEN"
        case .yellow: "yellow"
        case .yellow2: "YELLOW"
        case .red: "red"
        case .red2: "RED"
        case .unknown: "unknown"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesStatsIndicesStats.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "close": .close
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .close: "close"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesStatsIndicesStats {
    public enum Health: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case green
        case green2
        case yellow
        case yellow2
        case red
        case red2
        case unknown
        case unavailable
        case other(String)
    }
}

extension Elastic.Elasticsearch.IndicesStatsIndicesStats {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case close
        case other(String)
    }
}
