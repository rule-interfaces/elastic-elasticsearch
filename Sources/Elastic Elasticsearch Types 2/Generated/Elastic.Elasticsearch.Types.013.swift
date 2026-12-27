import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatHealthHealthRecord: Hashable, Sendable, JSON.Coded {
        public var epoch: Elastic.Elasticsearch.StringifiedEpochTimeUnitSeconds?
        public var timestamp: String?
        public var cluster: String?
        public var status: String?
        @Named("node.total")
        public var nodeTotal: String?
        @Named("node.data")
        public var nodeData: String?
        public var shards: String?
        public var pri: String?
        public var relo: String?
        public var `init`: String?
        @Named("unassign.pri")
        public var unassignPri: String?
        public var unassign: String?
        public var pendingTasks: String?
        public var maxTaskWaitTime: String?
        public var activeShardsPercent: String?

        public init(
            epoch: Elastic.Elasticsearch.StringifiedEpochTimeUnitSeconds? = nil,
            timestamp: String? = nil,
            cluster: String? = nil,
            status: String? = nil,
            nodeTotal: String? = nil,
            nodeData: String? = nil,
            shards: String? = nil,
            pri: String? = nil,
            relo: String? = nil,
            init: String? = nil,
            unassignPri: String? = nil,
            unassign: String? = nil,
            pendingTasks: String? = nil,
            maxTaskWaitTime: String? = nil,
            activeShardsPercent: String? = nil
        ) {
            self.epoch = epoch
            self.timestamp = timestamp
            self.cluster = cluster
            self.status = status
            self.nodeTotal = nodeTotal
            self.nodeData = nodeData
            self.shards = shards
            self.pri = pri
            self.relo = relo
            self.`init` = `init`
            self.unassignPri = unassignPri
            self.unassign = unassign
            self.pendingTasks = pendingTasks
            self.maxTaskWaitTime = maxTaskWaitTime
            self.activeShardsPercent = activeShardsPercent
        }
    }
}
