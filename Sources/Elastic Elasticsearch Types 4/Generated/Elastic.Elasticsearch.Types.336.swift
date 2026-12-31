public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch {
    public enum SnapshotSourceOnlyRepositorySettings: Hashable, Sendable, JSON.Coded {
        indirect case snapshotSourceOnlyRepositorySettingsForSharedFileSystem(Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForSharedFileSystem)
        indirect case snapshotSourceOnlyRepositorySettingsForReadOnlyUrl(Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForReadOnlyUrl)
        indirect case snapshotSourceOnlyRepositorySettingsForAzure(Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForAzure)
        indirect case snapshotSourceOnlyRepositorySettingsForGcs(Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForGcs)
        indirect case snapshotSourceOnlyRepositorySettingsForS3(Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForS3)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettings {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["delegate_type"] == .string("fs") {
                    return .snapshotSourceOnlyRepositorySettingsForSharedFileSystem(try Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForSharedFileSystem.coder.parse(json: json))
                }
                if json.isObject && json["delegate_type"] == .string("url") {
                    return .snapshotSourceOnlyRepositorySettingsForReadOnlyUrl(try Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForReadOnlyUrl.coder.parse(json: json))
                }
                if json.isObject && json["delegate_type"] == .string("gcs") {
                    return .snapshotSourceOnlyRepositorySettingsForGcs(try Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForGcs.coder.parse(json: json))
                }
                if json.isObject && json["delegate_type"] == .string("s3") {
                    return .snapshotSourceOnlyRepositorySettingsForS3(try Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForS3.coder.parse(json: json))
                }
                if json.isObject && json["delegate_type"] == .string("azure") {
                    return .snapshotSourceOnlyRepositorySettingsForAzure(try Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForAzure.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .snapshotSourceOnlyRepositorySettingsForSharedFileSystem(let value): try Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForSharedFileSystem.coder.json(value)
                case .snapshotSourceOnlyRepositorySettingsForReadOnlyUrl(let value): try Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForReadOnlyUrl.coder.json(value)
                case .snapshotSourceOnlyRepositorySettingsForAzure(let value): try Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForAzure.coder.json(value)
                case .snapshotSourceOnlyRepositorySettingsForGcs(let value): try Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForGcs.coder.json(value)
                case .snapshotSourceOnlyRepositorySettingsForS3(let value): try Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForS3.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
