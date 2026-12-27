public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesNodeReloadResult: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var reloadException: Elastic.Elasticsearch.ErrorCause?
        public var secureSettingNames: [String]?
        public var keystorePath: String?
        public var keystoreDigest: String?
        public var keystoreLastModifiedTime: Elastic.Elasticsearch.DateTime?

        public init(
            name: String,
            reloadException: Elastic.Elasticsearch.ErrorCause? = nil,
            secureSettingNames: [String]? = nil,
            keystorePath: String? = nil,
            keystoreDigest: String? = nil,
            keystoreLastModifiedTime: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.name = name
            self.reloadException = reloadException
            self.secureSettingNames = secureSettingNames
            self.keystorePath = keystorePath
            self.keystoreDigest = keystoreDigest
            self.keystoreLastModifiedTime = keystoreLastModifiedTime
        }
    }
}
