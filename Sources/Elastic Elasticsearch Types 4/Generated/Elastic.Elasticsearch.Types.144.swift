import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterDetails: Hashable, Sendable, JSON.Coded {
        public var status: Elastic.Elasticsearch.ClusterDetails.Status
        public var indices: String
        public var timedOut: Bool
        public var took: Int64?
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics?
        public var failures: [Elastic.Elasticsearch.ShardFailure]?

        public init(
            status: Elastic.Elasticsearch.ClusterDetails.Status,
            indices: String,
            timedOut: Bool,
            took: Int64? = nil,
            shards: Elastic.Elasticsearch.ShardStatistics? = nil,
            failures: [Elastic.Elasticsearch.ShardFailure]? = nil
        ) {
            self.status = status
            self.indices = indices
            self.timedOut = timedOut
            self.took = took
            self.shards = shards
            self.failures = failures
        }
    }
}

extension Elastic.Elasticsearch.ClusterDetails.Status {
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

extension Elastic.Elasticsearch.ClusterDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case successful
        case partial
        case skipped
        case failed
        case other(String)
    }
}
