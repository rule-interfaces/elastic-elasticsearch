import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestPipeline: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var processors: [Elastic.Elasticsearch.IngestProcessorContainer]?
        public var version: Int64?
        public var deprecated: Bool?
        @Named("_meta")
        public var meta: [String: JSON]?
        public var createdDate: Elastic.Elasticsearch.DateTime?
        public var createdDateMillis: Int64?
        public var modifiedDate: Elastic.Elasticsearch.DateTime?
        public var modifiedDateMillis: Int64?
        public var fieldAccessPattern: Elastic.Elasticsearch.IngestPipeline.FieldAccessPattern?

        public init(
            description: String? = nil,
            onFailure: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            processors: [Elastic.Elasticsearch.IngestProcessorContainer]? = nil,
            version: Int64? = nil,
            deprecated: Bool? = nil,
            meta: [String: JSON]? = nil,
            createdDate: Elastic.Elasticsearch.DateTime? = nil,
            createdDateMillis: Int64? = nil,
            modifiedDate: Elastic.Elasticsearch.DateTime? = nil,
            modifiedDateMillis: Int64? = nil,
            fieldAccessPattern: Elastic.Elasticsearch.IngestPipeline.FieldAccessPattern? = nil
        ) {
            self.description = description
            self.onFailure = onFailure
            self.processors = processors
            self.version = version
            self.deprecated = deprecated
            self.meta = meta
            self.createdDate = createdDate
            self.createdDateMillis = createdDateMillis
            self.modifiedDate = modifiedDate
            self.modifiedDateMillis = modifiedDateMillis
            self.fieldAccessPattern = fieldAccessPattern
        }
    }
}

extension Elastic.Elasticsearch.IngestPipeline.FieldAccessPattern {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "classic": .classic
            case "flexible": .flexible
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .classic: "classic"
        case .flexible: "flexible"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.IngestPipeline {
    public enum FieldAccessPattern: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case classic
        case flexible
        case other(String)
    }
}
