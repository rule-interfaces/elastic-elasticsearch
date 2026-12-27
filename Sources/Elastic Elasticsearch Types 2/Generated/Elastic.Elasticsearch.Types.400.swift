public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotSourceOnlyRepositorySettingsForGcs: Hashable, Sendable, JSON.Coded {
        public let delegateType: Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForGcs.DelegateType
        public var bucket: String
        public var applicationName: String?
        public var basePath: String?
        public var client: String?
        public var readonly: Bool?

        public init(bucket: String, applicationName: String? = nil, basePath: String? = nil, client: String? = nil, readonly: Bool? = nil) {
            self.bucket = bucket
            self.applicationName = applicationName
            self.basePath = basePath
            self.client = client
            self.readonly = readonly
            self.delegateType = .gcs
        }

        private init(
            delegateType: Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForGcs.DelegateType,
            bucket: String,
            applicationName: String?,
            basePath: String?,
            client: String?,
            readonly: Bool?
        ) {
            self.delegateType = delegateType
            self.bucket = bucket
            self.applicationName = applicationName
            self.basePath = basePath
            self.client = client
            self.readonly = readonly
        }
    }
}

extension Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForGcs.DelegateType {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForGcs {
    public enum DelegateType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcs
    }
}
