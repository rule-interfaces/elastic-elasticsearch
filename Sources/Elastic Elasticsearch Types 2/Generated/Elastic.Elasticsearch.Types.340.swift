import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslLikeDocument: Hashable, Sendable, JSON.Coded {
        public var doc: JSON?
        public var fields: [String]?
        @Named("_id")
        public var id: String?
        @Named("_index")
        public var index: String?
        public var perFieldAnalyzer: [String: String]?
        public var routing: String?
        public var version: Int64?
        public var versionType: Elastic.Elasticsearch.QueryDslLikeDocument.VersionType?

        public init(
            doc: JSON? = nil,
            fields: [String]? = nil,
            id: String? = nil,
            index: String? = nil,
            perFieldAnalyzer: [String: String]? = nil,
            routing: String? = nil,
            version: Int64? = nil,
            versionType: Elastic.Elasticsearch.QueryDslLikeDocument.VersionType? = nil
        ) {
            self.doc = doc
            self.fields = fields
            self.id = id
            self.index = index
            self.perFieldAnalyzer = perFieldAnalyzer
            self.routing = routing
            self.version = version
            self.versionType = versionType
        }
    }
}

extension Elastic.Elasticsearch.QueryDslLikeDocument.VersionType {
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

extension Elastic.Elasticsearch.QueryDslLikeDocument {
    public enum VersionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case externalGte
        case other(String)
    }
}
