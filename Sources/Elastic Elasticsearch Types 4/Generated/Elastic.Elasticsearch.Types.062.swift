import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MgetOperation: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        @Named("_index")
        public var index: String?
        public var routing: String?
        @Named("_source")
        public var source: Elastic.Elasticsearch.SearchSourceConfig?
        public var storedFields: Elastic.Elasticsearch.Fields?
        public var version: Int64?
        public var versionType: Elastic.Elasticsearch.MgetOperation.VersionType?

        public init(
            id: String,
            index: String? = nil,
            routing: String? = nil,
            source: Elastic.Elasticsearch.SearchSourceConfig? = nil,
            storedFields: Elastic.Elasticsearch.Fields? = nil,
            version: Int64? = nil,
            versionType: Elastic.Elasticsearch.MgetOperation.VersionType? = nil
        ) {
            self.id = id
            self.index = index
            self.routing = routing
            self.source = source
            self.storedFields = storedFields
            self.version = version
            self.versionType = versionType
        }
    }
}

extension Elastic.Elasticsearch.MgetOperation.VersionType {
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

extension Elastic.Elasticsearch.MgetOperation {
    public enum VersionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case externalGte
        case other(String)
    }
}
