public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotAzureRepository: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.SnapshotAzureRepository.TypeValue
        public var uuid: String?
        public var settings: Elastic.Elasticsearch.SnapshotAzureRepositorySettings?

        public init(uuid: String? = nil, settings: Elastic.Elasticsearch.SnapshotAzureRepositorySettings? = nil) {
            self.uuid = uuid
            self.settings = settings
            self.type = .azure
        }

        private init(type: Elastic.Elasticsearch.SnapshotAzureRepository.TypeValue, uuid: String?, settings: Elastic.Elasticsearch.SnapshotAzureRepositorySettings?) {
            self.type = type
            self.uuid = uuid
            self.settings = settings
        }
    }
}

extension Elastic.Elasticsearch.SnapshotAzureRepository.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SnapshotAzureRepository {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azure
    }
}
