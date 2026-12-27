public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcrFollowInfoFollowerIndex: Hashable, Sendable, JSON.Coded {
        public var followerIndex: String
        public var leaderIndex: String
        public var remoteCluster: String
        public var status: Elastic.Elasticsearch.CcrFollowInfoFollowerIndex.Status
        public var parameters: Elastic.Elasticsearch.CcrFollowInfoFollowerIndexParameters?

        public init(
            followerIndex: String,
            leaderIndex: String,
            remoteCluster: String,
            status: Elastic.Elasticsearch.CcrFollowInfoFollowerIndex.Status,
            parameters: Elastic.Elasticsearch.CcrFollowInfoFollowerIndexParameters? = nil
        ) {
            self.followerIndex = followerIndex
            self.leaderIndex = leaderIndex
            self.remoteCluster = remoteCluster
            self.status = status
            self.parameters = parameters
        }
    }
}

extension Elastic.Elasticsearch.CcrFollowInfoFollowerIndex.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.CcrFollowInfoFollowerIndex {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}
