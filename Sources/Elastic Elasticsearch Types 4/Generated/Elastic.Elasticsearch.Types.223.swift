public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotSourceOnlyRepository: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.SnapshotSourceOnlyRepository.TypeValue
        public var settings: Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettings
        public var uuid: String?

        public init(settings: Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettings, uuid: String? = nil) {
            self.settings = settings
            self.uuid = uuid
            self.type = .source
        }

        private init(type: Elastic.Elasticsearch.SnapshotSourceOnlyRepository.TypeValue, settings: Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettings, uuid: String?) {
            self.type = type
            self.settings = settings
            self.uuid = uuid
        }
    }
}

extension Elastic.Elasticsearch.SnapshotSourceOnlyRepository.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SnapshotSourceOnlyRepository {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case source
    }
}
