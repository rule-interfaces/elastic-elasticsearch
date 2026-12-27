public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotSourceOnlyRepositorySettingsForReadOnlyUrl: Hashable, Sendable, JSON.Coded {
        public let delegateType: Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForReadOnlyUrl.DelegateType
        public var url: String
        public var httpMaxRetries: Int64?
        public var httpSocketTimeout: Elastic.Elasticsearch.Duration?
        public var maxNumberOfSnapshots: Int64?

        public init(url: String, httpMaxRetries: Int64? = nil, httpSocketTimeout: Elastic.Elasticsearch.Duration? = nil, maxNumberOfSnapshots: Int64? = nil) {
            self.url = url
            self.httpMaxRetries = httpMaxRetries
            self.httpSocketTimeout = httpSocketTimeout
            self.maxNumberOfSnapshots = maxNumberOfSnapshots
            self.delegateType = .url
        }

        private init(
            delegateType: Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForReadOnlyUrl.DelegateType,
            url: String,
            httpMaxRetries: Int64?,
            httpSocketTimeout: Elastic.Elasticsearch.Duration?,
            maxNumberOfSnapshots: Int64?
        ) {
            self.delegateType = delegateType
            self.url = url
            self.httpMaxRetries = httpMaxRetries
            self.httpSocketTimeout = httpSocketTimeout
            self.maxNumberOfSnapshots = maxNumberOfSnapshots
        }
    }
}

extension Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForReadOnlyUrl.DelegateType {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.SnapshotSourceOnlyRepositorySettingsForReadOnlyUrl {
    public enum DelegateType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}
