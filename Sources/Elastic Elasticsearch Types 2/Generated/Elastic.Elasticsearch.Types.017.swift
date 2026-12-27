public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatRecoveryRecoveryRecord: Hashable, Sendable, JSON.Coded {
        public var index: String?
        public var shard: String?
        public var startTime: Elastic.Elasticsearch.DateTime?
        public var startTimeMillis: Int64?
        public var stopTime: Elastic.Elasticsearch.DateTime?
        public var stopTimeMillis: Int64?
        public var time: Elastic.Elasticsearch.Duration?
        public var type: String?
        public var stage: String?
        public var localRetries: String?
        public var priority: String?
        public var gate: String?
        public var blockedForMillis: String?
        public var sourceHost: String?
        public var sourceNode: String?
        public var targetHost: String?
        public var targetNode: String?
        public var repository: String?
        public var snapshot: String?
        public var files: String?
        public var filesRecovered: String?
        public var filesPercent: Elastic.Elasticsearch.Percentage?
        public var filesTotal: String?
        public var bytes: String?
        public var bytesRecovered: String?
        public var bytesPercent: Elastic.Elasticsearch.Percentage?
        public var bytesTotal: String?
        public var translogOps: String?
        public var translogOpsRecovered: String?
        public var translogOpsPercent: Elastic.Elasticsearch.Percentage?

        public init(
            index: String? = nil,
            shard: String? = nil,
            startTime: Elastic.Elasticsearch.DateTime? = nil,
            startTimeMillis: Int64? = nil,
            stopTime: Elastic.Elasticsearch.DateTime? = nil,
            stopTimeMillis: Int64? = nil,
            time: Elastic.Elasticsearch.Duration? = nil,
            type: String? = nil,
            stage: String? = nil,
            localRetries: String? = nil,
            priority: String? = nil,
            gate: String? = nil,
            blockedForMillis: String? = nil,
            sourceHost: String? = nil,
            sourceNode: String? = nil,
            targetHost: String? = nil,
            targetNode: String? = nil,
            repository: String? = nil,
            snapshot: String? = nil,
            files: String? = nil,
            filesRecovered: String? = nil,
            filesPercent: Elastic.Elasticsearch.Percentage? = nil,
            filesTotal: String? = nil,
            bytes: String? = nil,
            bytesRecovered: String? = nil,
            bytesPercent: Elastic.Elasticsearch.Percentage? = nil,
            bytesTotal: String? = nil,
            translogOps: String? = nil,
            translogOpsRecovered: String? = nil,
            translogOpsPercent: Elastic.Elasticsearch.Percentage? = nil
        ) {
            self.index = index
            self.shard = shard
            self.startTime = startTime
            self.startTimeMillis = startTimeMillis
            self.stopTime = stopTime
            self.stopTimeMillis = stopTimeMillis
            self.time = time
            self.type = type
            self.stage = stage
            self.localRetries = localRetries
            self.priority = priority
            self.gate = gate
            self.blockedForMillis = blockedForMillis
            self.sourceHost = sourceHost
            self.sourceNode = sourceNode
            self.targetHost = targetHost
            self.targetNode = targetNode
            self.repository = repository
            self.snapshot = snapshot
            self.files = files
            self.filesRecovered = filesRecovered
            self.filesPercent = filesPercent
            self.filesTotal = filesTotal
            self.bytes = bytes
            self.bytesRecovered = bytesRecovered
            self.bytesPercent = bytesPercent
            self.bytesTotal = bytesTotal
            self.translogOps = translogOps
            self.translogOpsRecovered = translogOpsRecovered
            self.translogOpsPercent = translogOpsPercent
        }
    }
}
