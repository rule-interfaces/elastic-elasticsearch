public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReindexDestination: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var opType: Elastic.Elasticsearch.ReindexDestination.OpType?
        public var pipeline: String?
        public var routing: String?
        public var versionType: Elastic.Elasticsearch.ReindexDestination.VersionType?

        public init(
            index: String,
            opType: Elastic.Elasticsearch.ReindexDestination.OpType? = nil,
            pipeline: String? = nil,
            routing: String? = nil,
            versionType: Elastic.Elasticsearch.ReindexDestination.VersionType? = nil
        ) {
            self.index = index
            self.opType = opType
            self.pipeline = pipeline
            self.routing = routing
            self.versionType = versionType
        }
    }
}

extension Elastic.Elasticsearch.ReindexDestination.OpType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "index": .index
            case "create": .create
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .index: "index"
        case .create: "create"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ReindexDestination.VersionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "internal": .`internal`
            case "external": .external
            case "external_gte": .externalGte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`internal`: "internal"
        case .external: "external"
        case .externalGte: "external_gte"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.ReindexDestination {
    public enum OpType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case index
        case create
        case other(String)
    }
}

extension Elastic.Elasticsearch.ReindexDestination {
    public enum VersionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case externalGte
        case other(String)
    }
}
