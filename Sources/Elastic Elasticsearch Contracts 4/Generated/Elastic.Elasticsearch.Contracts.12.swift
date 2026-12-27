public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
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

extension ElasticElasticsearchContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inference: Inference.Interface, Sendable {
        public protocol Interface {
            var chatCompletion: ElasticElasticsearchContracts4.Inference.ChatCompletion { get }
            var completion: ElasticElasticsearchContracts4.Inference.Completion { get }
            var decision: ElasticElasticsearchContracts4.Inference.Decision { get }
            var regionPolicy: ElasticElasticsearchContracts4.Inference.RegionPolicy { get }
            var documentExtraction: ElasticElasticsearchContracts4.Inference.DocumentExtraction { get }
            var embeddingValue: ElasticElasticsearchContracts4.Inference.EmbeddingValue { get }
            var all: ElasticElasticsearchContracts4.Inference.All { get }
            var rerank: ElasticElasticsearchContracts4.Inference.Rerank { get }
            var sparseEmbedding: ElasticElasticsearchContracts4.Inference.SparseEmbedding { get }
            var textEmbedding: ElasticElasticsearchContracts4.Inference.TextEmbedding { get }
            var update: ElasticElasticsearchContracts4.Inference.Update { get }
            func get(inferenceId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Inference.Reply.GetInferenceId
            func callAsFunction(
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceResult
            func replace(
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfo
            func delete(
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.DeleteInferenceIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceDeleteInferenceEndpointResult
            func get(taskType: String, inferenceId: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Inference.Reply.GetTaskType
            func callAsFunction(
                taskType: String,
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionTaskTypeQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionTaskType
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceResult
            func replace(
                taskType: String,
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfo
            func delete(
                taskType: String,
                inferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.DeleteTaskTypeQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceDeleteInferenceEndpointResult
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Inference.Reply.Get
            func replace(
                taskType: String,
                ai21InferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAi21InferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAi21InferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAi21
            func replace(
                taskType: String,
                alibabacloudInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAlibabacloudInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAlibabacloudInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAlibabaCloudAI
            func replace(
                taskType: String,
                amazonbedrockInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonbedrockInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonbedrockInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAmazonBedrock
            func replace(
                taskType: String,
                amazonsagemakerInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonsagemakerInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonsagemakerInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAmazonSageMaker
            func replace(
                taskType: String,
                anthropicInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAnthropicInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAnthropicInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAnthropic
            func replace(
                taskType: String,
                azureaistudioInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureaistudioInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureaistudioInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAzureAIStudio
            func replace(
                taskType: String,
                azureopenaiInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureopenaiInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureopenaiInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoAzureOpenAI
            func replace(
                taskType: String,
                cohereInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCohereInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCohereInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoCohere
            func replace(
                taskType: String,
                contextualaiInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeContextualaiInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeContextualaiInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoContextualAi
            func replace(
                taskType: String,
                customInferenceId: String,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCustomInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoCustom
            func replace(
                taskType: String,
                deepseekInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeDeepseekInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeDeepseekInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoDeepSeek
            func replace(
                taskType: String,
                elasticsearchInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElasticsearchInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElasticsearchInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoElasticsearch
            func replace(
                taskType: String,
                elserInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElserInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElserInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoELSER
            func replace(
                taskType: String,
                fireworksaiInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeFireworksaiInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeFireworksaiInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoFireworksAI
            func replace(
                taskType: String,
                googleaistudioInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGoogleaistudioInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGoogleaistudioInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoGoogleAIStudio
            func replace(
                taskType: String,
                googlevertexaiInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGooglevertexaiInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGooglevertexaiInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoGoogleVertexAI
            func replace(
                taskType: String,
                groqInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGroqInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGroqInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoGroq
            func replace(
                taskType: String,
                huggingfaceInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeHuggingfaceInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeHuggingfaceInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoHuggingFace
            func replace(
                taskType: String,
                jinaaiInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeJinaaiInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeJinaaiInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoJinaAi
            func replace(
                taskType: String,
                llamaInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeLlamaInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeLlamaInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoLlama
            func replace(
                taskType: String,
                mistralInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeMistralInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeMistralInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoMistral
            func replace(
                taskType: String,
                nvidiaInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeNvidiaInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeNvidiaInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoNvidia
            func replace(
                taskType: String,
                openaiInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenaiInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenaiInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoOpenAI
            func replace(
                taskType: String,
                openshiftaiInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenshiftaiInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenshiftaiInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoOpenShiftAi
            func replace(
                taskType: String,
                voyageaiInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeVoyageaiInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeVoyageaiInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoVoyageAI
            func replace(
                taskType: String,
                watsonxInferenceId: String,
                _ query: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeWatsonxInferenceIdQuery,
                _ request: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeWatsonxInferenceId
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceInferenceEndpointInfoWatsonx
        }
    }
}

extension ElasticElasticsearchContracts4.Inference: HTTP.Interface {}

extension ElasticElasticsearchContracts4.Inference.GetInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/_region_policy")
        "_inference"
        \.inferenceId
    }
}

extension ElasticElasticsearchContracts4.Inference.InferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_inference"
        \.inferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/_region_policy")
        "_inference"
        \.inferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.DeleteInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("_inference/_region_policy")
        "_inference"
        \.inferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.DeleteInferenceIdQuery.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.GetTaskType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/_all")
        "_inference"
        \.taskType
        \.inferenceId
    }
}

extension ElasticElasticsearchContracts4.Inference.TaskType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "_inference/chat_completion/{}",
            "_inference/completion/{}",
            "_inference/decision/{}",
            "_inference/document_extraction/{}",
            "_inference/embedding/{}",
            "_inference/rerank/{}",
            "_inference/sparse_embedding/{}",
            "_inference/text_embedding/{}"
        )
        "_inference"
        \.taskType
        \.inferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionTaskTypeQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionTaskType.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.inferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.DeleteTaskType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_inference"
        \.taskType
        \.inferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.DeleteTaskTypeQuery.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_inference"
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAi21InferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.ai21InferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAi21InferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAi21InferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAlibabacloudInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.alibabacloudInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAlibabacloudInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAlibabacloudInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAmazonbedrockInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.amazonbedrockInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonbedrockInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonbedrockInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAmazonsagemakerInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.amazonsagemakerInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonsagemakerInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonsagemakerInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAnthropicInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.anthropicInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAnthropicInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAnthropicInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAzureaistudioInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.azureaistudioInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureaistudioInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureaistudioInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeAzureopenaiInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.azureopenaiInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureopenaiInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureopenaiInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeCohereInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.cohereInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCohereInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCohereInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeContextualaiInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.contextualaiInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeContextualaiInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeContextualaiInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeCustomInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.customInferenceId
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCustomInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeDeepseekInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.deepseekInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeDeepseekInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeDeepseekInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeElasticsearchInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.elasticsearchInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElasticsearchInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElasticsearchInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeElserInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.elserInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElserInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElserInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeFireworksaiInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.fireworksaiInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeFireworksaiInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeFireworksaiInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeGoogleaistudioInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.googleaistudioInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGoogleaistudioInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGoogleaistudioInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeGooglevertexaiInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.googlevertexaiInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGooglevertexaiInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGooglevertexaiInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeGroqInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.groqInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGroqInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGroqInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeHuggingfaceInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.huggingfaceInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeHuggingfaceInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeHuggingfaceInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeJinaaiInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.jinaaiInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeJinaaiInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeJinaaiInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeLlamaInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.llamaInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeLlamaInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeLlamaInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeMistralInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.mistralInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeMistralInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeMistralInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeNvidiaInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.nvidiaInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeNvidiaInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeNvidiaInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeOpenaiInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.openaiInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenaiInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenaiInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeOpenshiftaiInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.openshiftaiInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenshiftaiInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenshiftaiInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeVoyageaiInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.voyageaiInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeVoyageaiInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeVoyageaiInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference.ReplaceTaskTypeWatsonxInferenceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_inference/{}/_update")
        "_inference"
        \.taskType
        \.watsonxInferenceId
        HTTP.Query.form(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeWatsonxInferenceIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeWatsonxInferenceId.self)
    }
}

extension ElasticElasticsearchContracts4.Inference {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionInferenceId: Hashable, Sendable, JSON.Coded {
        public var input: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionInferenceId.Input
        public var query: String?
        public var inputType: String?
        public var taskSettings: JSON?

        public init(input: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionInferenceId.Input, query: String? = nil, inputType: String? = nil, taskSettings: JSON? = nil) {
            self.input = input
            self.query = query
            self.inputType = inputType
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceInferenceId: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var serviceSettings: JSON
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: JSON?

        public init(service: String, serviceSettings: JSON, chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil, taskSettings: JSON? = nil) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?
        public var force: Bool?

        public init(dryRun: Bool? = nil, force: Bool? = nil) {
            self.dryRun = dryRun
            self.force = force
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionTaskTypeQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionTaskType: Hashable, Sendable, JSON.Coded {
        public var input: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionTaskType.Input
        public var query: String?
        public var inputType: String?
        public var taskSettings: JSON?

        public init(input: ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionTaskType.Input, query: String? = nil, inputType: String? = nil, taskSettings: JSON? = nil) {
            self.input = input
            self.query = query
            self.inputType = inputType
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeInferenceId: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var serviceSettings: JSON
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: JSON?

        public init(service: String, serviceSettings: JSON, chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil, taskSettings: JSON? = nil) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteTaskTypeQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?
        public var force: Bool?

        public init(dryRun: Bool? = nil, force: Bool? = nil) {
            self.dryRun = dryRun
            self.force = force
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeAi21InferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeAi21InferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAi21InferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceAi21ServiceSettings

        public init(serviceSettings: Elastic.Elasticsearch.InferenceAi21ServiceSettings) {
            self.serviceSettings = serviceSettings
            self.service = .ai21
        }

        private init(service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAi21InferenceId.Service, serviceSettings: Elastic.Elasticsearch.InferenceAi21ServiceSettings) {
            self.service = service
            self.serviceSettings = serviceSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeAlibabacloudInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeAlibabacloudInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAlibabacloudInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceAlibabaCloudServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceAlibabaCloudTaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceAlibabaCloudServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceAlibabaCloudTaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .alibabacloudAiSearch
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAlibabacloudInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceAlibabaCloudServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceAlibabaCloudTaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeAmazonbedrockInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeAmazonbedrockInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonbedrockInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceAmazonBedrockServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceAmazonBedrockTaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceAmazonBedrockServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceAmazonBedrockTaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .amazonbedrock
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonbedrockInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceAmazonBedrockServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceAmazonBedrockTaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeAmazonsagemakerInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeAmazonsagemakerInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonsagemakerInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceAmazonSageMakerTaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceAmazonSageMakerTaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .amazonSagemaker
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonsagemakerInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceAmazonSageMakerServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceAmazonSageMakerTaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeAnthropicInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeAnthropicInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAnthropicInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceAnthropicServiceSettings
        public var taskSettings: Elastic.Elasticsearch.InferenceAnthropicTaskSettings?

        public init(serviceSettings: Elastic.Elasticsearch.InferenceAnthropicServiceSettings, taskSettings: Elastic.Elasticsearch.InferenceAnthropicTaskSettings? = nil) {
            self.serviceSettings = serviceSettings
            self.taskSettings = taskSettings
            self.service = .anthropic
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAnthropicInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceAnthropicServiceSettings,
            taskSettings: Elastic.Elasticsearch.InferenceAnthropicTaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeAzureaistudioInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeAzureaistudioInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureaistudioInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceAzureAiStudioServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceAzureAiStudioTaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceAzureAiStudioServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceAzureAiStudioTaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .azureaistudio
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureaistudioInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceAzureAiStudioServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceAzureAiStudioTaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeAzureopenaiInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeAzureopenaiInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureopenaiInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceAzureOpenAIServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceAzureOpenAITaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceAzureOpenAIServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceAzureOpenAITaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .azureopenai
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureopenaiInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceAzureOpenAIServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceAzureOpenAITaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeCohereInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeCohereInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCohereInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceCohereServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceCohereTaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceCohereServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceCohereTaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .cohere
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCohereInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceCohereServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceCohereTaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeContextualaiInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeContextualaiInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeContextualaiInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceContextualAIServiceSettings
        public var taskSettings: Elastic.Elasticsearch.InferenceContextualAITaskSettings?

        public init(serviceSettings: Elastic.Elasticsearch.InferenceContextualAIServiceSettings, taskSettings: Elastic.Elasticsearch.InferenceContextualAITaskSettings? = nil) {
            self.serviceSettings = serviceSettings
            self.taskSettings = taskSettings
            self.service = .contextualai
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeContextualaiInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceContextualAIServiceSettings,
            taskSettings: Elastic.Elasticsearch.InferenceContextualAITaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeCustomInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCustomInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceCustomServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceCustomTaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceCustomServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceCustomTaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .custom
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCustomInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceCustomServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceCustomTaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeDeepseekInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeDeepseekInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeDeepseekInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceDeepSeekServiceSettings

        public init(serviceSettings: Elastic.Elasticsearch.InferenceDeepSeekServiceSettings) {
            self.serviceSettings = serviceSettings
            self.service = .deepseek
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeDeepseekInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceDeepSeekServiceSettings
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeElasticsearchInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeElasticsearchInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElasticsearchInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceElasticsearchServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceElasticsearchTaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceElasticsearchServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceElasticsearchTaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .elasticsearch
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElasticsearchInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceElasticsearchServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceElasticsearchTaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeElserInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeElserInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElserInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceElserServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?

        public init(serviceSettings: Elastic.Elasticsearch.InferenceElserServiceSettings, chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.service = .elser
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElserInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceElserServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeFireworksaiInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeFireworksaiInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeFireworksaiInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceFireworksAIServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceFireworksAITaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceFireworksAIServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceFireworksAITaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .fireworksai
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeFireworksaiInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceFireworksAIServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceFireworksAITaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeGoogleaistudioInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeGoogleaistudioInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGoogleaistudioInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceGoogleAiStudioServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?

        public init(serviceSettings: Elastic.Elasticsearch.InferenceGoogleAiStudioServiceSettings, chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.service = .googleaistudio
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGoogleaistudioInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceGoogleAiStudioServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeGooglevertexaiInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeGooglevertexaiInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGooglevertexaiInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceGoogleVertexAIServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceGoogleVertexAITaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceGoogleVertexAIServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceGoogleVertexAITaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .googlevertexai
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGooglevertexaiInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceGoogleVertexAIServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceGoogleVertexAITaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeGroqInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeGroqInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGroqInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceGroqServiceSettings

        public init(serviceSettings: Elastic.Elasticsearch.InferenceGroqServiceSettings) {
            self.serviceSettings = serviceSettings
            self.service = .groq
        }

        private init(service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGroqInferenceId.Service, serviceSettings: Elastic.Elasticsearch.InferenceGroqServiceSettings) {
            self.service = service
            self.serviceSettings = serviceSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeHuggingfaceInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeHuggingfaceInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeHuggingfaceInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceHuggingFaceServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceHuggingFaceTaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceHuggingFaceServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceHuggingFaceTaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .huggingFace
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeHuggingfaceInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceHuggingFaceServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceHuggingFaceTaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeJinaaiInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeJinaaiInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeJinaaiInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceJinaAIServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceJinaAITaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceJinaAIServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceJinaAITaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .jinaai
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeJinaaiInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceJinaAIServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceJinaAITaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeLlamaInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeLlamaInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeLlamaInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceLlamaServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?

        public init(serviceSettings: Elastic.Elasticsearch.InferenceLlamaServiceSettings, chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.service = .llama
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeLlamaInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceLlamaServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeMistralInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeMistralInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeMistralInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceMistralServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?

        public init(serviceSettings: Elastic.Elasticsearch.InferenceMistralServiceSettings, chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.service = .mistral
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeMistralInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceMistralServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeNvidiaInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeNvidiaInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeNvidiaInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceNvidiaServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceNvidiaTaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceNvidiaServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceNvidiaTaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .nvidia
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeNvidiaInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceNvidiaServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceNvidiaTaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeOpenaiInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeOpenaiInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenaiInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceOpenAIServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceOpenAITaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceOpenAIServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceOpenAITaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .openai
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenaiInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceOpenAIServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceOpenAITaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeOpenshiftaiInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeOpenshiftaiInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenshiftaiInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceOpenShiftAiServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceOpenShiftAiTaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceOpenShiftAiServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceOpenShiftAiTaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .openshiftAi
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenshiftaiInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceOpenShiftAiServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceOpenShiftAiTaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeVoyageaiInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeVoyageaiInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeVoyageaiInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceVoyageAIServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        public var taskSettings: Elastic.Elasticsearch.InferenceVoyageAITaskSettings?

        public init(
            serviceSettings: Elastic.Elasticsearch.InferenceVoyageAIServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil,
            taskSettings: Elastic.Elasticsearch.InferenceVoyageAITaskSettings? = nil
        ) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
            self.service = .voyageai
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeVoyageaiInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceVoyageAIServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?,
            taskSettings: Elastic.Elasticsearch.InferenceVoyageAITaskSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.taskSettings = taskSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceTaskTypeWatsonxInferenceIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceTaskTypeWatsonxInferenceId: Hashable, Sendable, JSON.Coded {
        public let service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeWatsonxInferenceId.Service
        public var serviceSettings: Elastic.Elasticsearch.InferenceWatsonxServiceSettings
        public var chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?

        public init(serviceSettings: Elastic.Elasticsearch.InferenceWatsonxServiceSettings, chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings? = nil) {
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
            self.service = .watsonxai
        }

        private init(
            service: ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeWatsonxInferenceId.Service,
            serviceSettings: Elastic.Elasticsearch.InferenceWatsonxServiceSettings,
            chunkingSettings: Elastic.Elasticsearch.InferenceInferenceChunkingSettings?
        ) {
            self.service = service
            self.serviceSettings = serviceSettings
            self.chunkingSettings = chunkingSettings
        }
    }
}

extension ElasticElasticsearchContracts4.Inference {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.Inference.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInferenceId: Hashable, Sendable, JSON.Coded {
        public var endpoints: [Elastic.Elasticsearch.InferenceInferenceEndpointInfo]

        public init(endpoints: [Elastic.Elasticsearch.InferenceInferenceEndpointInfo]) {
            self.endpoints = endpoints
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTaskType: Hashable, Sendable, JSON.Coded {
        public var endpoints: [Elastic.Elasticsearch.InferenceInferenceEndpointInfo]

        public init(endpoints: [Elastic.Elasticsearch.InferenceInferenceEndpointInfo]) {
            self.endpoints = endpoints
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var endpoints: [Elastic.Elasticsearch.InferenceInferenceEndpointInfo]

        public init(endpoints: [Elastic.Elasticsearch.InferenceInferenceEndpointInfo]) {
            self.endpoints = endpoints
        }
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionInferenceId.Input {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionInferenceId {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionTaskType.Input {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.CallAsFunctionTaskType {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAi21InferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAi21InferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ai21
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAlibabacloudInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAlibabacloudInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alibabacloudAiSearch = "alibabacloud-ai-search"
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonbedrockInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonbedrockInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonbedrock
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonsagemakerInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAmazonsagemakerInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonSagemaker = "amazon_sagemaker"
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAnthropicInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAnthropicInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anthropic
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureaistudioInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureaistudioInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureaistudio
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureopenaiInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeAzureopenaiInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureopenai
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCohereInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCohereInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cohere
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeContextualaiInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeContextualaiInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contextualai
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCustomInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeCustomInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeDeepseekInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeDeepseekInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deepseek
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElasticsearchInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElasticsearchInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case elasticsearch
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElserInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeElserInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case elser
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeFireworksaiInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeFireworksaiInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fireworksai
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGoogleaistudioInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGoogleaistudioInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleaistudio
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGooglevertexaiInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGooglevertexaiInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googlevertexai
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGroqInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeGroqInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groq
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeHuggingfaceInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeHuggingfaceInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case huggingFace = "hugging_face"
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeJinaaiInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeJinaaiInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jinaai
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeLlamaInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeLlamaInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llama
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeMistralInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeMistralInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mistral
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeNvidiaInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeNvidiaInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nvidia
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenaiInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenaiInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openai
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenshiftaiInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeOpenshiftaiInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openshiftAi = "openshift_ai"
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeVoyageaiInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeVoyageaiInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case voyageai
    }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeWatsonxInferenceId.Service {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts4.Inference.RequestValues.ReplaceTaskTypeWatsonxInferenceId {
    public enum Service: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case watsonxai
    }
}
