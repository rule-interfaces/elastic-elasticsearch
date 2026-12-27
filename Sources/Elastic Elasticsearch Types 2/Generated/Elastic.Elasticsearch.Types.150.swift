public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesClient: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var agent: String?
        public var localAddress: String?
        public var remoteAddress: String?
        public var lastUri: String?
        public var openedTime: String?
        public var openedTimeMillis: Int64?
        public var closedTime: String?
        public var closedTimeMillis: Int64?
        public var lastRequestTime: String?
        public var lastRequestTimeMillis: Int64?
        public var requestCount: Int64?
        public var requestSizeBytes: Int64?
        public var xOpaqueId: String?

        public init(
            id: Int64? = nil,
            agent: String? = nil,
            localAddress: String? = nil,
            remoteAddress: String? = nil,
            lastUri: String? = nil,
            openedTime: String? = nil,
            openedTimeMillis: Int64? = nil,
            closedTime: String? = nil,
            closedTimeMillis: Int64? = nil,
            lastRequestTime: String? = nil,
            lastRequestTimeMillis: Int64? = nil,
            requestCount: Int64? = nil,
            requestSizeBytes: Int64? = nil,
            xOpaqueId: String? = nil
        ) {
            self.id = id
            self.agent = agent
            self.localAddress = localAddress
            self.remoteAddress = remoteAddress
            self.lastUri = lastUri
            self.openedTime = openedTime
            self.openedTimeMillis = openedTimeMillis
            self.closedTime = closedTime
            self.closedTimeMillis = closedTimeMillis
            self.lastRequestTime = lastRequestTime
            self.lastRequestTimeMillis = lastRequestTimeMillis
            self.requestCount = requestCount
            self.requestSizeBytes = requestSizeBytes
            self.xOpaqueId = xOpaqueId
        }
    }
}
