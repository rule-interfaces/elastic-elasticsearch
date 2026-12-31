import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlDataframeAnalyticsSummary: Hashable, Sendable, JSON.Coded {
        public var analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer
        public var dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination
        public var id: String
        public var source: Elastic.Elasticsearch.MlDataframeAnalyticsSource
        public var allowLazyStart: Bool?
        public var analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields?
        public var authorization: Elastic.Elasticsearch.MlDataframeAnalyticsAuthorization?
        public var createTime: Int64?
        public var description: String?
        public var maxNumThreads: Int64?
        public var modelMemoryLimit: String?
        public var version: String?
        @Named("_meta")
        public var meta: [String: JSON]?

        @inline(never)
        public init(
            analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer,
            dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination,
            id: String,
            source: Elastic.Elasticsearch.MlDataframeAnalyticsSource,
            allowLazyStart: Bool? = nil,
            analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields? = nil,
            authorization: Elastic.Elasticsearch.MlDataframeAnalyticsAuthorization? = nil,
            createTime: Int64? = nil,
            description: String? = nil,
            maxNumThreads: Int64? = nil,
            modelMemoryLimit: String? = nil,
            version: String? = nil,
            meta: [String: JSON]? = nil
        ) {
            self.analysis = analysis
            self.dest = dest
            self.id = id
            self.source = source
            self.allowLazyStart = allowLazyStart
            self.analyzedFields = analyzedFields
            self.authorization = authorization
            self.createTime = createTime
            self.description = description
            self.maxNumThreads = maxNumThreads
            self.modelMemoryLimit = modelMemoryLimit
            self.version = version
            self.meta = meta
        }
    }
}
