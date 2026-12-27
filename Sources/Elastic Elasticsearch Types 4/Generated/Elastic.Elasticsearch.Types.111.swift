import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateUpdateWriteResponseBase: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        @Named("_index")
        public var index: String
        public var result: Elastic.Elasticsearch.UpdateUpdateWriteResponseBase.Result
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics
        @Named("_version")
        public var version: Int64
        @Named("_primary_term")
        public var primaryTerm: Int64?
        @Named("_seq_no")
        public var seqNo: Int64?
        public var failureStore: Elastic.Elasticsearch.UpdateUpdateWriteResponseBase.FailureStore?
        public var forcedRefresh: Bool?
        public var get: Elastic.Elasticsearch.InlineGet?

        public init(
            id: String,
            index: String,
            result: Elastic.Elasticsearch.UpdateUpdateWriteResponseBase.Result,
            shards: Elastic.Elasticsearch.ShardStatistics,
            version: Int64,
            primaryTerm: Int64? = nil,
            seqNo: Int64? = nil,
            failureStore: Elastic.Elasticsearch.UpdateUpdateWriteResponseBase.FailureStore? = nil,
            forcedRefresh: Bool? = nil,
            get: Elastic.Elasticsearch.InlineGet? = nil
        ) {
            self.id = id
            self.index = index
            self.result = result
            self.shards = shards
            self.version = version
            self.primaryTerm = primaryTerm
            self.seqNo = seqNo
            self.failureStore = failureStore
            self.forcedRefresh = forcedRefresh
            self.get = get
        }
    }
}

extension Elastic.Elasticsearch.UpdateUpdateWriteResponseBase.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "updated": .updated
            case "deleted": .deleted
            case "not_found": .notFound
            case "noop": .noop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .updated: "updated"
        case .deleted: "deleted"
        case .notFound: "not_found"
        case .noop: "noop"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.UpdateUpdateWriteResponseBase.FailureStore {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_applicable_or_unknown": .notApplicableOrUnknown
            case "used": .used
            case "not_enabled": .notEnabled
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notApplicableOrUnknown: "not_applicable_or_unknown"
        case .used: "used"
        case .notEnabled: "not_enabled"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.UpdateUpdateWriteResponseBase {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case notFound
        case noop
        case other(String)
    }
}

extension Elastic.Elasticsearch.UpdateUpdateWriteResponseBase {
    public enum FailureStore: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notApplicableOrUnknown
        case used
        case notEnabled
        case failed
        case other(String)
    }
}
