public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClusterStatsClusterNodeCount: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var coordinatingOnly: Int64?
        public var data: Int64?
        public var dataCold: Int64?
        public var dataContent: Int64?
        public var dataFrozen: Int64?
        public var dataHot: Int64?
        public var dataWarm: Int64?
        public var index: Int64?
        public var ingest: Int64?
        public var master: Int64?
        public var ml: Int64?
        public var remoteClusterClient: Int64?
        public var search: Int64?
        public var transform: Int64?
        public var votingOnly: Int64?

        public init(
            total: Int64,
            coordinatingOnly: Int64? = nil,
            data: Int64? = nil,
            dataCold: Int64? = nil,
            dataContent: Int64? = nil,
            dataFrozen: Int64? = nil,
            dataHot: Int64? = nil,
            dataWarm: Int64? = nil,
            index: Int64? = nil,
            ingest: Int64? = nil,
            master: Int64? = nil,
            ml: Int64? = nil,
            remoteClusterClient: Int64? = nil,
            search: Int64? = nil,
            transform: Int64? = nil,
            votingOnly: Int64? = nil
        ) {
            self.total = total
            self.coordinatingOnly = coordinatingOnly
            self.data = data
            self.dataCold = dataCold
            self.dataContent = dataContent
            self.dataFrozen = dataFrozen
            self.dataHot = dataHot
            self.dataWarm = dataWarm
            self.index = index
            self.ingest = ingest
            self.master = master
            self.ml = ml
            self.remoteClusterClient = remoteClusterClient
            self.search = search
            self.transform = transform
            self.votingOnly = votingOnly
        }
    }
}
