import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MtermvectorsOperation: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String?
        @Named("_index")
        public var index: String?
        public var doc: JSON?
        public var fields: Elastic.Elasticsearch.Fields?
        public var fieldStatistics: Bool?
        public var filter: Elastic.Elasticsearch.TermvectorsFilter?
        public var offsets: Bool?
        public var payloads: Bool?
        public var positions: Bool?
        public var routing: String?
        public var termStatistics: Bool?
        public var version: Int64?
        public var versionType: Elastic.Elasticsearch.MtermvectorsOperation.VersionType?

        public init(
            id: String? = nil,
            index: String? = nil,
            doc: JSON? = nil,
            fields: Elastic.Elasticsearch.Fields? = nil,
            fieldStatistics: Bool? = nil,
            filter: Elastic.Elasticsearch.TermvectorsFilter? = nil,
            offsets: Bool? = nil,
            payloads: Bool? = nil,
            positions: Bool? = nil,
            routing: String? = nil,
            termStatistics: Bool? = nil,
            version: Int64? = nil,
            versionType: Elastic.Elasticsearch.MtermvectorsOperation.VersionType? = nil
        ) {
            self.id = id
            self.index = index
            self.doc = doc
            self.fields = fields
            self.fieldStatistics = fieldStatistics
            self.filter = filter
            self.offsets = offsets
            self.payloads = payloads
            self.positions = positions
            self.routing = routing
            self.termStatistics = termStatistics
            self.version = version
            self.versionType = versionType
        }
    }
}

extension Elastic.Elasticsearch.MtermvectorsOperation.VersionType {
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

extension Elastic.Elasticsearch.MtermvectorsOperation {
    public enum VersionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case externalGte
        case other(String)
    }
}
