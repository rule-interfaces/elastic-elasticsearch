import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatMlDatafeedsDatafeedsRecord: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var state: Elastic.Elasticsearch.CatMlDatafeedsDatafeedsRecord.State?
        public var assignmentExplanation: String?
        @Named("buckets.count")
        public var bucketsCount: String?
        @Named("search.count")
        public var searchCount: String?
        @Named("search.time")
        public var searchTime: String?
        @Named("search.bucket_avg")
        public var searchBucketAvg: String?
        @Named("search.exp_avg_hour")
        public var searchExpAvgHour: String?
        @Named("node.id")
        public var nodeId: String?
        @Named("node.name")
        public var nodeName: String?
        @Named("node.ephemeral_id")
        public var nodeEphemeralId: String?
        @Named("node.address")
        public var nodeAddress: String?

        public init(
            id: String? = nil,
            state: Elastic.Elasticsearch.CatMlDatafeedsDatafeedsRecord.State? = nil,
            assignmentExplanation: String? = nil,
            bucketsCount: String? = nil,
            searchCount: String? = nil,
            searchTime: String? = nil,
            searchBucketAvg: String? = nil,
            searchExpAvgHour: String? = nil,
            nodeId: String? = nil,
            nodeName: String? = nil,
            nodeEphemeralId: String? = nil,
            nodeAddress: String? = nil
        ) {
            self.id = id
            self.state = state
            self.assignmentExplanation = assignmentExplanation
            self.bucketsCount = bucketsCount
            self.searchCount = searchCount
            self.searchTime = searchTime
            self.searchBucketAvg = searchBucketAvg
            self.searchExpAvgHour = searchExpAvgHour
            self.nodeId = nodeId
            self.nodeName = nodeName
            self.nodeEphemeralId = nodeEphemeralId
            self.nodeAddress = nodeAddress
        }
    }
}

extension Elastic.Elasticsearch.CatMlDatafeedsDatafeedsRecord.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "started": .started
            case "stopped": .stopped
            case "starting": .starting
            case "stopping": .stopping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "started"
        case .stopped: "stopped"
        case .starting: "starting"
        case .stopping: "stopping"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.CatMlDatafeedsDatafeedsRecord {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case stopped
        case starting
        case stopping
        case other(String)
    }
}
