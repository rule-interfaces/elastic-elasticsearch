public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthReportProjectEncryptionKeyDetails: Hashable, Sendable, JSON.Coded {
        public var activePasswordId: String
        public var encryptionRequired: Bool
        public var state: String
        public var activeKeyId: String?
        public var keyCount: Int64?
        public var metadataPasswordId: String?

        public init(activePasswordId: String, encryptionRequired: Bool, state: String, activeKeyId: String? = nil, keyCount: Int64? = nil, metadataPasswordId: String? = nil) {
            self.activePasswordId = activePasswordId
            self.encryptionRequired = encryptionRequired
            self.state = state
            self.activeKeyId = activeKeyId
            self.keyCount = keyCount
            self.metadataPasswordId = metadataPasswordId
        }
    }
}
