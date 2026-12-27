import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestDocumentSimulation: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        @Named("_index")
        public var index: String
        @Named("_ingest")
        public var ingest: Elastic.Elasticsearch.IngestIngest
        @Named("_source")
        public var source: [String: JSON]
        @Named("_routing")
        public var routing: String?
        @Named("_version")
        public var version: Elastic.Elasticsearch.StringifiedVersionNumber?
        @Named("_version_type")
        public var versionType: Elastic.Elasticsearch.IngestDocumentSimulation.VersionType?
        @Rest
        public var additional: [String: String]

        public init(
            id: String,
            index: String,
            ingest: Elastic.Elasticsearch.IngestIngest,
            source: [String: JSON],
            routing: String? = nil,
            version: Elastic.Elasticsearch.StringifiedVersionNumber? = nil,
            versionType: Elastic.Elasticsearch.IngestDocumentSimulation.VersionType? = nil,
            additional: [String: String] = [:]
        ) {
            self.id = id
            self.index = index
            self.ingest = ingest
            self.source = source
            self.routing = routing
            self.version = version
            self.versionType = versionType
            self.additional = additional
        }
    }
}

extension Elastic.Elasticsearch.IngestDocumentSimulation.VersionType {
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

extension Elastic.Elasticsearch.IngestDocumentSimulation {
    public enum VersionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case externalGte
        case other(String)
    }
}
