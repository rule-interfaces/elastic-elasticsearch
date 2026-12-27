public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesTranslog: Hashable, Sendable, JSON.Coded {
        public var syncInterval: Elastic.Elasticsearch.Duration?
        public var durability: Elastic.Elasticsearch.IndicesTranslog.Durability?
        public var flushThresholdSize: Elastic.Elasticsearch.ByteSize?
        public var retention: Elastic.Elasticsearch.IndicesTranslogRetention?

        public init(
            syncInterval: Elastic.Elasticsearch.Duration? = nil,
            durability: Elastic.Elasticsearch.IndicesTranslog.Durability? = nil,
            flushThresholdSize: Elastic.Elasticsearch.ByteSize? = nil,
            retention: Elastic.Elasticsearch.IndicesTranslogRetention? = nil
        ) {
            self.syncInterval = syncInterval
            self.durability = durability
            self.flushThresholdSize = flushThresholdSize
            self.retention = retention
        }
    }
}

extension Elastic.Elasticsearch.IndicesTranslog.Durability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request": .request
            case "REQUEST": .request2
            case "async": .async
            case "ASYNC": .async2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .request: "request"
        case .request2: "REQUEST"
        case .async: "async"
        case .async2: "ASYNC"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IndicesTranslog {
    public enum Durability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case request
        case request2
        case async
        case async2
        case other(String)
    }
}
