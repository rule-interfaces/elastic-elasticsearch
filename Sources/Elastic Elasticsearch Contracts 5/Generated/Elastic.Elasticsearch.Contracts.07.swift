public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts5.Ml.TrainedModels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelAliases: ModelAliases.Interface, Sendable {
        public protocol Interface {
            func replace(
                modelId: String,
                modelAlias: String,
                _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases.Request.ReplaceQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func delete(modelId: String, modelAlias: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ml/trained_models"
        \.modelId
        "model_aliases"
        \.modelAlias
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases.Request.ReplaceQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/trained_models"
        \.modelId
        "model_aliases"
        \.modelAlias
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.ModelAliases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var reassign: Bool?

        public init(reassign: Bool? = nil) {
            self.reassign = reassign
        }
    }
}
