public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlEsqlQuerySettings: Hashable, Sendable, JSON.Coded {
        public var timeZone: String?
        public var approximation: Elastic.Elasticsearch.EsqlEsqlApproximation?
        public var columnMetadata: Elastic.Elasticsearch.Stringifiedboolean?
        public var unmappedFields: Elastic.Elasticsearch.EsqlEsqlQuerySettings.UnmappedFields?
        public var wildcardsMatchViews: Bool?
        public var wildcardsMatchDatasets: Bool?
        public var exemplars: Elastic.Elasticsearch.EsqlEsqlExemplars?
        public var paramAnyValue: String?

        public init(
            timeZone: String? = nil,
            approximation: Elastic.Elasticsearch.EsqlEsqlApproximation? = nil,
            columnMetadata: Elastic.Elasticsearch.Stringifiedboolean? = nil,
            unmappedFields: Elastic.Elasticsearch.EsqlEsqlQuerySettings.UnmappedFields? = nil,
            wildcardsMatchViews: Bool? = nil,
            wildcardsMatchDatasets: Bool? = nil,
            exemplars: Elastic.Elasticsearch.EsqlEsqlExemplars? = nil,
            paramAnyValue: String? = nil
        ) {
            self.timeZone = timeZone
            self.approximation = approximation
            self.columnMetadata = columnMetadata
            self.unmappedFields = unmappedFields
            self.wildcardsMatchViews = wildcardsMatchViews
            self.wildcardsMatchDatasets = wildcardsMatchDatasets
            self.exemplars = exemplars
            self.paramAnyValue = paramAnyValue
        }
    }
}

extension Elastic.Elasticsearch.EsqlEsqlQuerySettings.UnmappedFields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT": .`default`
            case "NULLIFY": .nullify
            case "LOAD": .load
            case "LOAD_ALL": .loadAll
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "DEFAULT"
        case .nullify: "NULLIFY"
        case .load: "LOAD"
        case .loadAll: "LOAD_ALL"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.EsqlEsqlQuerySettings {
    public enum UnmappedFields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case nullify
        case load
        case loadAll
        case other(String)
    }
}
