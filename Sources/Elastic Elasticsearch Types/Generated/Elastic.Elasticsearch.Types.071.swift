import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformGetTransformTransformSummary: Hashable, Sendable, JSON.Coded {
        public var dest: Elastic.Elasticsearch.TransformDestination
        public var id: String
        public var source: Elastic.Elasticsearch.TransformSource
        public var authorization: Elastic.Elasticsearch.MlTransformAuthorization?
        public var createTime: Int64?
        public var createTimeString: Elastic.Elasticsearch.DateTime?
        public var description: String?
        public var frequency: Elastic.Elasticsearch.Duration?
        public var latest: Elastic.Elasticsearch.TransformLatest?
        public var pivot: Elastic.Elasticsearch.TransformPivot?
        public var retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer?
        public var settings: Elastic.Elasticsearch.TransformSettings?
        public var sync: Elastic.Elasticsearch.TransformSyncContainer?
        public var version: String?
        @Named("_meta")
        public var meta: [String: JSON]?

        public init(
            dest: Elastic.Elasticsearch.TransformDestination,
            id: String,
            source: Elastic.Elasticsearch.TransformSource,
            authorization: Elastic.Elasticsearch.MlTransformAuthorization? = nil,
            createTime: Int64? = nil,
            createTimeString: Elastic.Elasticsearch.DateTime? = nil,
            description: String? = nil,
            frequency: Elastic.Elasticsearch.Duration? = nil,
            latest: Elastic.Elasticsearch.TransformLatest? = nil,
            pivot: Elastic.Elasticsearch.TransformPivot? = nil,
            retentionPolicy: Elastic.Elasticsearch.TransformRetentionPolicyContainer? = nil,
            settings: Elastic.Elasticsearch.TransformSettings? = nil,
            sync: Elastic.Elasticsearch.TransformSyncContainer? = nil,
            version: String? = nil,
            meta: [String: JSON]? = nil
        ) {
            self.dest = dest
            self.id = id
            self.source = source
            self.authorization = authorization
            self.createTime = createTime
            self.createTimeString = createTimeString
            self.description = description
            self.frequency = frequency
            self.latest = latest
            self.pivot = pivot
            self.retentionPolicy = retentionPolicy
            self.settings = settings
            self.sync = sync
            self.version = version
            self.meta = meta
        }
    }
}
