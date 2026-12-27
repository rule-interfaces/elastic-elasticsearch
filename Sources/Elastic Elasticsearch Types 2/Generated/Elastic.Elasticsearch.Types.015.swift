import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatMlTrainedModelsTrainedModelsRecord: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var createdBy: String?
        public var heapSize: Elastic.Elasticsearch.ByteSize?
        public var operations: String?
        public var license: String?
        public var createTime: Elastic.Elasticsearch.DateTime?
        public var version: String?
        public var description: String?
        @Named("ingest.pipelines")
        public var ingestPipelines: String?
        @Named("ingest.count")
        public var ingestCount: String?
        @Named("ingest.time")
        public var ingestTime: String?
        @Named("ingest.current")
        public var ingestCurrent: String?
        @Named("ingest.failed")
        public var ingestFailed: String?
        @Named("data_frame.id")
        public var dataFrameId: String?
        @Named("data_frame.create_time")
        public var dataFrameCreateTime: String?
        @Named("data_frame.source_index")
        public var dataFrameSourceIndex: String?
        @Named("data_frame.analysis")
        public var dataFrameAnalysis: String?
        public var type: String?

        public init(
            id: String? = nil,
            createdBy: String? = nil,
            heapSize: Elastic.Elasticsearch.ByteSize? = nil,
            operations: String? = nil,
            license: String? = nil,
            createTime: Elastic.Elasticsearch.DateTime? = nil,
            version: String? = nil,
            description: String? = nil,
            ingestPipelines: String? = nil,
            ingestCount: String? = nil,
            ingestTime: String? = nil,
            ingestCurrent: String? = nil,
            ingestFailed: String? = nil,
            dataFrameId: String? = nil,
            dataFrameCreateTime: String? = nil,
            dataFrameSourceIndex: String? = nil,
            dataFrameAnalysis: String? = nil,
            type: String? = nil
        ) {
            self.id = id
            self.createdBy = createdBy
            self.heapSize = heapSize
            self.operations = operations
            self.license = license
            self.createTime = createTime
            self.version = version
            self.description = description
            self.ingestPipelines = ingestPipelines
            self.ingestCount = ingestCount
            self.ingestTime = ingestTime
            self.ingestCurrent = ingestCurrent
            self.ingestFailed = ingestFailed
            self.dataFrameId = dataFrameId
            self.dataFrameCreateTime = dataFrameCreateTime
            self.dataFrameSourceIndex = dataFrameSourceIndex
            self.dataFrameAnalysis = dataFrameAnalysis
            self.type = type
        }
    }
}
