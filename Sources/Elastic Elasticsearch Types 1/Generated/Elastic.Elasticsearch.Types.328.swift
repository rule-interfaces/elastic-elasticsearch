import Coder_Macros
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesRecoveryRecoveryOrigin: Hashable, Sendable, JSON.Coded {
        public var hostname: String?
        public var host: String?
        public var transportAddress: String?
        public var id: String?
        public var ip: String?
        public var name: String?
        public var bootstrapNewHistoryUuid: Bool?
        public var repository: String?
        public var snapshot: String?
        public var version: String?
        @Named("restoreUUID")
        public var restoreUuid: String?
        public var index: String?

        public init(
            hostname: String? = nil,
            host: String? = nil,
            transportAddress: String? = nil,
            id: String? = nil,
            ip: String? = nil,
            name: String? = nil,
            bootstrapNewHistoryUuid: Bool? = nil,
            repository: String? = nil,
            snapshot: String? = nil,
            version: String? = nil,
            restoreUuid: String? = nil,
            index: String? = nil
        ) {
            self.hostname = hostname
            self.host = host
            self.transportAddress = transportAddress
            self.id = id
            self.ip = ip
            self.name = name
            self.bootstrapNewHistoryUuid = bootstrapNewHistoryUuid
            self.repository = repository
            self.snapshot = snapshot
            self.version = version
            self.restoreUuid = restoreUuid
            self.index = index
        }
    }
}
