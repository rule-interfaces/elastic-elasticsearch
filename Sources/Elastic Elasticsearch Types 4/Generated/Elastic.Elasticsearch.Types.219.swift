public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotGcsRepository: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.SnapshotGcsRepository.TypeValue
        public var settings: Elastic.Elasticsearch.SnapshotGcsRepositorySettings
        public var uuid: String?

        public init(settings: Elastic.Elasticsearch.SnapshotGcsRepositorySettings, uuid: String? = nil) {
            self.settings = settings
            self.uuid = uuid
            self.type = .gcs
        }

        private init(type: Elastic.Elasticsearch.SnapshotGcsRepository.TypeValue, settings: Elastic.Elasticsearch.SnapshotGcsRepositorySettings, uuid: String?) {
            self.type = type
            self.settings = settings
            self.uuid = uuid
        }
    }
}

extension Elastic.Elasticsearch.SnapshotGcsRepository.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SnapshotGcsRepository {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcs
    }
}
