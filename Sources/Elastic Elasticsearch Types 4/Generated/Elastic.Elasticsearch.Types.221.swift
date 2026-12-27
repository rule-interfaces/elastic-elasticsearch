public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotSharedFileSystemRepository: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.SnapshotSharedFileSystemRepository.TypeValue
        public var settings: Elastic.Elasticsearch.SnapshotSharedFileSystemRepositorySettings
        public var uuid: String?

        public init(settings: Elastic.Elasticsearch.SnapshotSharedFileSystemRepositorySettings, uuid: String? = nil) {
            self.settings = settings
            self.uuid = uuid
            self.type = .fs
        }

        private init(type: Elastic.Elasticsearch.SnapshotSharedFileSystemRepository.TypeValue, settings: Elastic.Elasticsearch.SnapshotSharedFileSystemRepositorySettings, uuid: String?) {
            self.type = type
            self.settings = settings
            self.uuid = uuid
        }
    }
}

extension Elastic.Elasticsearch.SnapshotSharedFileSystemRepository.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SnapshotSharedFileSystemRepository {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fs
    }
}
