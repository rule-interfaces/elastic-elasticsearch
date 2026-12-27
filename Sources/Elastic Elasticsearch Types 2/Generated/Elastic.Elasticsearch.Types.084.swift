public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageIndexModeUsage: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var indicesCount: Int64
        public var indicesWithSyntheticSource: Int64
        public var numDocs: Int64
        public var sizeInBytes: Int64
        public var dataStreamsCount: Int64
        public var dataStreamsManagedByDlm: Int64
        public var dataStreamsManagedByIlm: Int64?
        public var dataStreamsManagedByMinimumLifecycle: Int64?

        public init(
            available: Bool,
            enabled: Bool,
            indicesCount: Int64,
            indicesWithSyntheticSource: Int64,
            numDocs: Int64,
            sizeInBytes: Int64,
            dataStreamsCount: Int64,
            dataStreamsManagedByDlm: Int64,
            dataStreamsManagedByIlm: Int64? = nil,
            dataStreamsManagedByMinimumLifecycle: Int64? = nil
        ) {
            self.available = available
            self.enabled = enabled
            self.indicesCount = indicesCount
            self.indicesWithSyntheticSource = indicesWithSyntheticSource
            self.numDocs = numDocs
            self.sizeInBytes = sizeInBytes
            self.dataStreamsCount = dataStreamsCount
            self.dataStreamsManagedByDlm = dataStreamsManagedByDlm
            self.dataStreamsManagedByIlm = dataStreamsManagedByIlm
            self.dataStreamsManagedByMinimumLifecycle = dataStreamsManagedByMinimumLifecycle
        }
    }
}
