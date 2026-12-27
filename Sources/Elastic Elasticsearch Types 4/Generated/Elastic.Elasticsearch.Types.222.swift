public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotReadOnlyUrlRepository: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.SnapshotReadOnlyUrlRepository.TypeValue
        public var settings: Elastic.Elasticsearch.SnapshotReadOnlyUrlRepositorySettings
        public var uuid: String?

        public init(settings: Elastic.Elasticsearch.SnapshotReadOnlyUrlRepositorySettings, uuid: String? = nil) {
            self.settings = settings
            self.uuid = uuid
            self.type = .url
        }

        private init(type: Elastic.Elasticsearch.SnapshotReadOnlyUrlRepository.TypeValue, settings: Elastic.Elasticsearch.SnapshotReadOnlyUrlRepositorySettings, uuid: String?) {
            self.type = type
            self.settings = settings
            self.uuid = uuid
        }
    }
}

extension Elastic.Elasticsearch.SnapshotReadOnlyUrlRepository.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SnapshotReadOnlyUrlRepository {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}
