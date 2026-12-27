public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotSourceOnlyRepositorySettingsForAzure: Hashable, Sendable, JSON.Coded {
        public let delegateType: Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForAzure.DelegateType
        public var basePath: String?
        public var client: String?
        public var container: String?
        public var dataAccessTier: String?
        public var deleteObjectsMaxSize: Int64?
        public var locationMode: String?
        public var maxConcurrentBatchDeletes: Int64?
        public var metadataAccessTier: String?
        public var readonly: Bool?

        public init(
            basePath: String? = nil,
            client: String? = nil,
            container: String? = nil,
            dataAccessTier: String? = nil,
            deleteObjectsMaxSize: Int64? = nil,
            locationMode: String? = nil,
            maxConcurrentBatchDeletes: Int64? = nil,
            metadataAccessTier: String? = nil,
            readonly: Bool? = nil
        ) {
            self.basePath = basePath
            self.client = client
            self.container = container
            self.dataAccessTier = dataAccessTier
            self.deleteObjectsMaxSize = deleteObjectsMaxSize
            self.locationMode = locationMode
            self.maxConcurrentBatchDeletes = maxConcurrentBatchDeletes
            self.metadataAccessTier = metadataAccessTier
            self.readonly = readonly
            self.delegateType = .azure
        }

        private init(
            delegateType: Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForAzure.DelegateType,
            basePath: String?,
            client: String?,
            container: String?,
            dataAccessTier: String?,
            deleteObjectsMaxSize: Int64?,
            locationMode: String?,
            maxConcurrentBatchDeletes: Int64?,
            metadataAccessTier: String?,
            readonly: Bool?
        ) {
            self.delegateType = delegateType
            self.basePath = basePath
            self.client = client
            self.container = container
            self.dataAccessTier = dataAccessTier
            self.deleteObjectsMaxSize = deleteObjectsMaxSize
            self.locationMode = locationMode
            self.maxConcurrentBatchDeletes = maxConcurrentBatchDeletes
            self.metadataAccessTier = metadataAccessTier
            self.readonly = readonly
        }
    }
}

extension Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForAzure.DelegateType {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForAzure {
    public enum DelegateType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azure
    }
}
