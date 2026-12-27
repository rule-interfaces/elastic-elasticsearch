public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlModelPackageConfig: Hashable, Sendable, JSON.Coded {
        public var packagedModelId: String
        public var createTime: Int64?
        public var description: String?
        public var inferenceConfig: [String: JSON]?
        public var metadata: [String: JSON]?
        public var minimumVersion: String?
        public var modelRepository: String?
        public var modelType: String?
        public var platformArchitecture: String?
        public var prefixStrings: Elastic.Elasticsearch.MlTrainedModelPrefixStrings?
        public var size: Elastic.Elasticsearch.ByteSize?
        public var sha256: String?
        public var tags: [String]?
        public var vocabularyFile: String?

        public init(
            packagedModelId: String,
            createTime: Int64? = nil,
            description: String? = nil,
            inferenceConfig: [String: JSON]? = nil,
            metadata: [String: JSON]? = nil,
            minimumVersion: String? = nil,
            modelRepository: String? = nil,
            modelType: String? = nil,
            platformArchitecture: String? = nil,
            prefixStrings: Elastic.Elasticsearch.MlTrainedModelPrefixStrings? = nil,
            size: Elastic.Elasticsearch.ByteSize? = nil,
            sha256: String? = nil,
            tags: [String]? = nil,
            vocabularyFile: String? = nil
        ) {
            self.packagedModelId = packagedModelId
            self.createTime = createTime
            self.description = description
            self.inferenceConfig = inferenceConfig
            self.metadata = metadata
            self.minimumVersion = minimumVersion
            self.modelRepository = modelRepository
            self.modelType = modelType
            self.platformArchitecture = platformArchitecture
            self.prefixStrings = prefixStrings
            self.size = size
            self.sha256 = sha256
            self.tags = tags
            self.vocabularyFile = vocabularyFile
        }
    }
}
