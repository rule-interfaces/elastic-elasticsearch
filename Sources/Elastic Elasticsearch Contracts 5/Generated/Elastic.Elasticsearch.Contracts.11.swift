public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts5.Ml {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrainedModels: TrainedModels.Interface, Sendable {
        public protocol Interface {
            var deployment: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment { get }
            var modelAliases: ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases { get }
            var stats: ElasticElasticsearchContracts5.Ml.TrainedModels.Stats { get }
            var definition: ElasticElasticsearchContracts5.Ml.TrainedModels.Definition { get }
            var vocabulary: ElasticElasticsearchContracts5.Ml.TrainedModels.Vocabulary { get }
            func get(
                modelId: String,
                _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetModelIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Reply.GetModelId
            func replace(
                modelId: String,
                _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MlTrainedModelConfig
            func delete(
                modelId: String,
                _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.DeleteQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(
                _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Reply.GetQuery
            func infer(
                modelId: String,
                _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.InferQuery,
                _ request: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.Infer
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Reply.Infer
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.GetModelId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_ml/trained_models/_stats")
        "_ml/trained_models"
        \.modelId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetModelIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ml/trained_models"
        \.modelId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.TrainedModels.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.TrainedModels.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/trained_models"
        \.modelId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.TrainedModels.Request.DeleteQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/trained_models"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Infer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/trained_models"
        \.modelId
        "_infer"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.TrainedModels.Request.InferQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.TrainedModels.Request.Infer.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetModelIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var decompressDefinition: Bool?
        public var excludeGenerated: Bool?
        public var from: Int64?
        public var include: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetModelIdQuery.Include?
        public var size: Int64?
        public var tags: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetModelIdQuery.Tags?

        public init(
            allowNoMatch: Bool? = nil,
            decompressDefinition: Bool? = nil,
            excludeGenerated: Bool? = nil,
            from: Int64? = nil,
            include: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetModelIdQuery.Include? = nil,
            size: Int64? = nil,
            tags: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetModelIdQuery.Tags? = nil
        ) {
            self.allowNoMatch = allowNoMatch
            self.decompressDefinition = decompressDefinition
            self.excludeGenerated = excludeGenerated
            self.from = from
            self.include = include
            self.size = size
            self.tags = tags
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var deferDefinitionDecompression: Bool?
        public var waitForCompletion: Bool?

        public init(deferDefinitionDecompression: Bool? = nil, waitForCompletion: Bool? = nil) {
            self.deferDefinitionDecompression = deferDefinitionDecompression
            self.waitForCompletion = waitForCompletion
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var compressedDefinition: String?
        public var definition: Elastic.Elasticsearch.MlPutTrainedModelDefinition?
        public var description: String?
        public var inferenceConfig: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.MlInferenceConfigCreateContainer>?
        public var input: Elastic.Elasticsearch.MlPutTrainedModelInput?
        public var metadata: JSON?
        public var modelType: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.Replace.ModelType?
        public var modelSizeBytes: Int64?
        public var platformArchitecture: String?
        public var tags: [String]?
        public var prefixStrings: Elastic.Elasticsearch.MlTrainedModelPrefixStrings?

        public init(
            compressedDefinition: String? = nil,
            definition: Elastic.Elasticsearch.MlPutTrainedModelDefinition? = nil,
            description: String? = nil,
            inferenceConfig: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.MlInferenceConfigCreateContainer>? = nil,
            input: Elastic.Elasticsearch.MlPutTrainedModelInput? = nil,
            metadata: JSON? = nil,
            modelType: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.Replace.ModelType? = nil,
            modelSizeBytes: Int64? = nil,
            platformArchitecture: String? = nil,
            tags: [String]? = nil,
            prefixStrings: Elastic.Elasticsearch.MlTrainedModelPrefixStrings? = nil
        ) {
            self.compressedDefinition = compressedDefinition
            self.definition = definition
            self.description = description
            self.inferenceConfig = inferenceConfig
            self.input = input
            self.metadata = metadata
            self.modelType = modelType
            self.modelSizeBytes = modelSizeBytes
            self.platformArchitecture = platformArchitecture
            self.tags = tags
            self.prefixStrings = prefixStrings
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?
        public var timeout: String?

        public init(force: Bool? = nil, timeout: String? = nil) {
            self.force = force
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var decompressDefinition: Bool?
        public var excludeGenerated: Bool?
        public var from: Int64?
        public var include: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetQuery.Include?
        public var size: Int64?
        public var tags: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetQuery.Tags?

        public init(
            allowNoMatch: Bool? = nil,
            decompressDefinition: Bool? = nil,
            excludeGenerated: Bool? = nil,
            from: Int64? = nil,
            include: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetQuery.Include? = nil,
            size: Int64? = nil,
            tags: ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetQuery.Tags? = nil
        ) {
            self.allowNoMatch = allowNoMatch
            self.decompressDefinition = decompressDefinition
            self.excludeGenerated = excludeGenerated
            self.from = from
            self.include = include
            self.size = size
            self.tags = tags
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct InferQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Infer: Hashable, Sendable, JSON.Coded {
        public var docs: [[String: JSON]]
        public var inferenceConfig: Elastic.Elasticsearch.MlInferenceConfigUpdateContainer?

        public init(docs: [[String: JSON]], inferenceConfig: Elastic.Elasticsearch.MlInferenceConfigUpdateContainer? = nil) {
            self.docs = docs
            self.inferenceConfig = inferenceConfig
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetModelId: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var trainedModelConfigs: [Elastic.Elasticsearch.MlTrainedModelConfig]

        public init(count: Int64, trainedModelConfigs: [Elastic.Elasticsearch.MlTrainedModelConfig]) {
            self.count = count
            self.trainedModelConfigs = trainedModelConfigs
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var trainedModelConfigs: [Elastic.Elasticsearch.MlTrainedModelConfig]

        public init(count: Int64, trainedModelConfigs: [Elastic.Elasticsearch.MlTrainedModelConfig]) {
            self.count = count
            self.trainedModelConfigs = trainedModelConfigs
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Infer: Hashable, Sendable, JSON.Coded {
        public var inferenceResults: [Elastic.Elasticsearch.MlInferenceResponseResult]

        public init(inferenceResults: [Elastic.Elasticsearch.MlInferenceResponseResult]) {
            self.inferenceResults = inferenceResults
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetModelIdQuery.Include {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetModelIdQuery.Tags {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetModelIdQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case definition
        case featureImportanceBaseline = "feature_importance_baseline"
        case hyperparameters
        case totalFeatureImportance = "total_feature_importance"
        case definitionStatus = "definition_status"
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetModelIdQuery {
    public indirect enum Tags: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request.Replace.ModelType {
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

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request.Replace {
    public enum ModelType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case treeEnsemble
        case langIdent
        case pytorch
        case other(String)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetQuery.Include {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetQuery.Tags {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case definition
        case featureImportanceBaseline = "feature_importance_baseline"
        case hyperparameters
        case totalFeatureImportance = "total_feature_importance"
        case definitionStatus = "definition_status"
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Request.GetQuery {
    public indirect enum Tags: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
