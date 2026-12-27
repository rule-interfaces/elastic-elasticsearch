import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EsqlEsqlClusterDetails: Hashable, Sendable, JSON.Coded {
        public var status: Elastic.Elasticsearch.EsqlEsqlClusterDetails.Status
        public var indices: String
        public var took: Int64?
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.EsqlEsqlShardInfo?
        public var failures: [Elastic.Elasticsearch.EsqlEsqlShardFailure]?

        public init(
            status: Elastic.Elasticsearch.EsqlEsqlClusterDetails.Status,
            indices: String,
            took: Int64? = nil,
            shards: Elastic.Elasticsearch.EsqlEsqlShardInfo? = nil,
            failures: [Elastic.Elasticsearch.EsqlEsqlShardFailure]? = nil
        ) {
            self.status = status
            self.indices = indices
            self.took = took
            self.shards = shards
            self.failures = failures
        }
    }
}

extension Elastic.Elasticsearch.EsqlEsqlClusterDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "successful": .successful
            case "partial": .partial
            case "skipped": .skipped
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .successful: "successful"
        case .partial: "partial"
        case .skipped: "skipped"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.EsqlEsqlClusterDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case successful
        case partial
        case skipped
        case failed
        case other(String)
    }
}
