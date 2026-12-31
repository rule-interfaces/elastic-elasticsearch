import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkIndexOperation: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String?
        @Named("_index")
        public var index: String?
        public var routing: String?
        public var ifPrimaryTerm: Int64?
        public var ifSeqNo: Int64?
        public var version: Int64?
        public var versionType: Elastic.Elasticsearch.BulkIndexOperation.VersionType?
        public var dynamicTemplates: [String: String]?
        public var dynamicTemplateParams: [String: [String: String]]?
        public var pipeline: String?
        public var requireAlias: Bool?
        public var requireDataStream: Bool?
        public var listExecutedPipelines: Bool?
        public var opType: Elastic.Elasticsearch.BulkIndexOperation.OpType?

        public init(
            id: String? = nil,
            index: String? = nil,
            routing: String? = nil,
            ifPrimaryTerm: Int64? = nil,
            ifSeqNo: Int64? = nil,
            version: Int64? = nil,
            versionType: Elastic.Elasticsearch.BulkIndexOperation.VersionType? = nil,
            dynamicTemplates: [String: String]? = nil,
            dynamicTemplateParams: [String: [String: String]]? = nil,
            pipeline: String? = nil,
            requireAlias: Bool? = nil,
            requireDataStream: Bool? = nil,
            listExecutedPipelines: Bool? = nil,
            opType: Elastic.Elasticsearch.BulkIndexOperation.OpType? = nil
        ) {
            self.id = id
            self.index = index
            self.routing = routing
            self.ifPrimaryTerm = ifPrimaryTerm
            self.ifSeqNo = ifSeqNo
            self.version = version
            self.versionType = versionType
            self.dynamicTemplates = dynamicTemplates
            self.dynamicTemplateParams = dynamicTemplateParams
            self.pipeline = pipeline
            self.requireAlias = requireAlias
            self.requireDataStream = requireDataStream
            self.listExecutedPipelines = listExecutedPipelines
            self.opType = opType
        }
    }
}

extension Elastic.Elasticsearch.BulkIndexOperation.VersionType {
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

extension Elastic.Elasticsearch.BulkIndexOperation.OpType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "index": .index
            case "create": .create
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .index: "index"
        case .create: "create"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.BulkIndexOperation {
    public enum VersionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case external
        case externalGte
        case other(String)
    }
}

extension Elastic.Elasticsearch.BulkIndexOperation {
    public enum OpType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case index
        case create
        case other(String)
    }
}
