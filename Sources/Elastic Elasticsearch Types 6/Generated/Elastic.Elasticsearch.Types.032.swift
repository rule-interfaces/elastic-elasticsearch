public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlTrainedModelConfig: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var tags: [String]
        public var input: Elastic.Elasticsearch.MlTrainedModelConfigInput
        public var modelType: Elastic.Elasticsearch.MlTrainedModelConfig.ModelType?
        public var version: String?
        public var compressedDefinition: String?
        public var createdBy: String?
        public var createTime: Elastic.Elasticsearch.DateTime?
        public var defaultFieldMap: [String: String]?
        public var description: String?
        public var estimatedHeapMemoryUsageBytes: Int64?
        public var estimatedOperations: Int64?
        public var fullyDefined: Bool?
        public var inferenceConfig: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.MlInferenceConfigCreateContainer>?
        public var licenseLevel: String?
        public var metadata: Elastic.Elasticsearch.MlTrainedModelConfigMetadata?
        public var modelSizeBytes: Elastic.Elasticsearch.ByteSize?
        public var modelPackage: Elastic.Elasticsearch.MlModelPackageConfig?
        public var location: Elastic.Elasticsearch.MlTrainedModelLocation?
        public var platformArchitecture: String?
        public var prefixStrings: Elastic.Elasticsearch.MlTrainedModelPrefixStrings?

        public init(
            modelId: String,
            tags: [String],
            input: Elastic.Elasticsearch.MlTrainedModelConfigInput,
            modelType: Elastic.Elasticsearch.MlTrainedModelConfig.ModelType? = nil,
            version: String? = nil,
            compressedDefinition: String? = nil,
            createdBy: String? = nil,
            createTime: Elastic.Elasticsearch.DateTime? = nil,
            defaultFieldMap: [String: String]? = nil,
            description: String? = nil,
            estimatedHeapMemoryUsageBytes: Int64? = nil,
            estimatedOperations: Int64? = nil,
            fullyDefined: Bool? = nil,
            inferenceConfig: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.MlInferenceConfigCreateContainer>? = nil,
            licenseLevel: String? = nil,
            metadata: Elastic.Elasticsearch.MlTrainedModelConfigMetadata? = nil,
            modelSizeBytes: Elastic.Elasticsearch.ByteSize? = nil,
            modelPackage: Elastic.Elasticsearch.MlModelPackageConfig? = nil,
            location: Elastic.Elasticsearch.MlTrainedModelLocation? = nil,
            platformArchitecture: String? = nil,
            prefixStrings: Elastic.Elasticsearch.MlTrainedModelPrefixStrings? = nil
        ) {
            self.modelId = modelId
            self.tags = tags
            self.input = input
            self.modelType = modelType
            self.version = version
            self.compressedDefinition = compressedDefinition
            self.createdBy = createdBy
            self.createTime = createTime
            self.defaultFieldMap = defaultFieldMap
            self.description = description
            self.estimatedHeapMemoryUsageBytes = estimatedHeapMemoryUsageBytes
            self.estimatedOperations = estimatedOperations
            self.fullyDefined = fullyDefined
            self.inferenceConfig = inferenceConfig
            self.licenseLevel = licenseLevel
            self.metadata = metadata
            self.modelSizeBytes = modelSizeBytes
            self.modelPackage = modelPackage
            self.location = location
            self.platformArchitecture = platformArchitecture
            self.prefixStrings = prefixStrings
        }
    }
}

extension Elastic.Elasticsearch.MlTrainedModelConfig.ModelType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tree_ensemble": .treeEnsemble
            case "lang_ident": .langIdent
            case "pytorch": .pytorch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .treeEnsemble: "tree_ensemble"
        case .langIdent: "lang_ident"
        case .pytorch: "pytorch"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlTrainedModelConfig {
    public enum ModelType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case treeEnsemble
        case langIdent
        case pytorch
        case other(String)
    }
}
