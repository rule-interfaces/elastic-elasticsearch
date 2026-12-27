import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkResponseItem: Hashable, Sendable, JSON.Coded {
        @Named("_index")
        public var index: String
        public var status: Int64
        @Named("_id")
        public var id: Elastic.Elasticsearch.BulkResponseItem.Id?
        public var failureStore: Elastic.Elasticsearch.BulkResponseItem.FailureStore?
        public var error: Elastic.Elasticsearch.ErrorCause?
        @Named("_primary_term")
        public var primaryTerm: Int64?
        public var result: String?
        @Named("_seq_no")
        public var seqNo: Int64?
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics?
        @Named("_version")
        public var version: Int64?
        public var forcedRefresh: Bool?
        public var get: Elastic.Elasticsearch.InlineGetDictUserDefined?

        public init(
            index: String,
            status: Int64,
            id: Elastic.Elasticsearch.BulkResponseItem.Id? = nil,
            failureStore: Elastic.Elasticsearch.BulkResponseItem.FailureStore? = nil,
            error: Elastic.Elasticsearch.ErrorCause? = nil,
            primaryTerm: Int64? = nil,
            result: String? = nil,
            seqNo: Int64? = nil,
            shards: Elastic.Elasticsearch.ShardStatistics? = nil,
            version: Int64? = nil,
            forcedRefresh: Bool? = nil,
            get: Elastic.Elasticsearch.InlineGetDictUserDefined? = nil
        ) {
            self.index = index
            self.status = status
            self.id = id
            self.failureStore = failureStore
            self.error = error
            self.primaryTerm = primaryTerm
            self.result = result
            self.seqNo = seqNo
            self.shards = shards
            self.version = version
            self.forcedRefresh = forcedRefresh
            self.get = get
        }
    }
}

extension Elastic.Elasticsearch.BulkResponseItem.Id {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.BulkResponseItem.FailureStore {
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

extension Elastic.Elasticsearch.BulkResponseItem {
    public enum Id: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.BulkResponseItem {
    public enum FailureStore: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notApplicableOrUnknown
        case used
        case notEnabled
        case failed
        case other(String)
    }
}
