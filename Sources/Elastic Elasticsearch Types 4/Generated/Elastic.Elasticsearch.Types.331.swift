public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesTransport: Hashable, Sendable, JSON.Coded {
        public var inboundHandlingTimeHistogram: [Elastic.Elasticsearch.NodesTransportHistogram]?
        public var outboundHandlingTimeHistogram: [Elastic.Elasticsearch.NodesTransportHistogram]?
        public var rxCount: Int64?
        public var rxSize: String?
        public var rxSizeInBytes: Int64?
        public var serverOpen: Int64?
        public var txCount: Int64?
        public var txSize: String?
        public var txSizeInBytes: Int64?
        public var totalOutboundConnections: Int64?
        public var actions: [String: Elastic.Elasticsearch.NodesTransportActionStats]?

        public init(
            inboundHandlingTimeHistogram: [Elastic.Elasticsearch.NodesTransportHistogram]? = nil,
            outboundHandlingTimeHistogram: [Elastic.Elasticsearch.NodesTransportHistogram]? = nil,
            rxCount: Int64? = nil,
            rxSize: String? = nil,
            rxSizeInBytes: Int64? = nil,
            serverOpen: Int64? = nil,
            txCount: Int64? = nil,
            txSize: String? = nil,
            txSizeInBytes: Int64? = nil,
            totalOutboundConnections: Int64? = nil,
            actions: [String: Elastic.Elasticsearch.NodesTransportActionStats]? = nil
        ) {
            self.inboundHandlingTimeHistogram = inboundHandlingTimeHistogram
            self.outboundHandlingTimeHistogram = outboundHandlingTimeHistogram
            self.rxCount = rxCount
            self.rxSize = rxSize
            self.rxSizeInBytes = rxSizeInBytes
            self.serverOpen = serverOpen
            self.txCount = txCount
            self.txSize = txSize
            self.txSizeInBytes = txSizeInBytes
            self.totalOutboundConnections = totalOutboundConnections
            self.actions = actions
        }
    }
}
