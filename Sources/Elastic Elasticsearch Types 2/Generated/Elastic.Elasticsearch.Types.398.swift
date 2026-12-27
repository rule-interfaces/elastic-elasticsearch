public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotSourceOnlyRepositorySettingsForSharedFileSystem: Hashable, Sendable, JSON.Coded {
        public let delegateType: Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForSharedFileSystem.DelegateType
        public var location: String
        public var maxNumberOfSnapshots: Int64?
        public var readonly: Bool?

        public init(location: String, maxNumberOfSnapshots: Int64? = nil, readonly: Bool? = nil) {
            self.location = location
            self.maxNumberOfSnapshots = maxNumberOfSnapshots
            self.readonly = readonly
            self.delegateType = .fs
        }

        private init(delegateType: Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForSharedFileSystem.DelegateType, location: String, maxNumberOfSnapshots: Int64?, readonly: Bool?) {
            self.delegateType = delegateType
            self.location = location
            self.maxNumberOfSnapshots = maxNumberOfSnapshots
            self.readonly = readonly
        }
    }
}

extension Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForSharedFileSystem.DelegateType {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForSharedFileSystem {
    public enum DelegateType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fs
    }
}
