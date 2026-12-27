public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotS3Repository: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.SnapshotS3Repository.TypeValue
        public var settings: Elastic.Elasticsearch.SnapshotS3RepositorySettings
        public var uuid: String?

        public init(settings: Elastic.Elasticsearch.SnapshotS3RepositorySettings, uuid: String? = nil) {
            self.settings = settings
            self.uuid = uuid
            self.type = .s3
        }

        private init(type: Elastic.Elasticsearch.SnapshotS3Repository.TypeValue, settings: Elastic.Elasticsearch.SnapshotS3RepositorySettings, uuid: String?) {
            self.type = type
            self.settings = settings
            self.uuid = uuid
        }
    }
}

extension Elastic.Elasticsearch.SnapshotS3Repository.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SnapshotS3Repository {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}
