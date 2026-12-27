public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum SnapshotRepository: Hashable, Sendable, JSON.Coded {
        indirect case snapshotAzureRepository(Elastic.Elasticsearch.SnapshotAzureRepository)
        indirect case snapshotGcsRepository(Elastic.Elasticsearch.SnapshotGcsRepository)
        indirect case snapshotS3Repository(Elastic.Elasticsearch.SnapshotS3Repository)
        indirect case snapshotSharedFileSystemRepository(Elastic.Elasticsearch.SnapshotSharedFileSystemRepository)
        indirect case snapshotReadOnlyUrlRepository(Elastic.Elasticsearch.SnapshotReadOnlyUrlRepository)
        indirect case snapshotSourceOnlyRepository(Elastic.Elasticsearch.SnapshotSourceOnlyRepository)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SnapshotRepository {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("gcs") { return .snapshotGcsRepository(try Elastic.Elasticsearch.SnapshotGcsRepository.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("s3") { return .snapshotS3Repository(try Elastic.Elasticsearch.SnapshotS3Repository.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("fs") { return .snapshotSharedFileSystemRepository(try Elastic.Elasticsearch.SnapshotSharedFileSystemRepository.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("url") { return .snapshotReadOnlyUrlRepository(try Elastic.Elasticsearch.SnapshotReadOnlyUrlRepository.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("source") { return .snapshotSourceOnlyRepository(try Elastic.Elasticsearch.SnapshotSourceOnlyRepository.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("azure") { return .snapshotAzureRepository(try Elastic.Elasticsearch.SnapshotAzureRepository.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .snapshotAzureRepository(let value): try Elastic.Elasticsearch.SnapshotAzureRepository.coder.json(value)
                case .snapshotGcsRepository(let value): try Elastic.Elasticsearch.SnapshotGcsRepository.coder.json(value)
                case .snapshotS3Repository(let value): try Elastic.Elasticsearch.SnapshotS3Repository.coder.json(value)
                case .snapshotSharedFileSystemRepository(let value): try Elastic.Elasticsearch.SnapshotSharedFileSystemRepository.coder.json(value)
                case .snapshotReadOnlyUrlRepository(let value): try Elastic.Elasticsearch.SnapshotReadOnlyUrlRepository.coder.json(value)
                case .snapshotSourceOnlyRepository(let value): try Elastic.Elasticsearch.SnapshotSourceOnlyRepository.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
