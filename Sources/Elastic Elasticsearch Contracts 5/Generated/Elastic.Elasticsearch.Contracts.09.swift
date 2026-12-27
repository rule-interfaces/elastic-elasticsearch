public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts5.Ml.TrainedModels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Definition: Definition.Interface, Sendable {
        public protocol Interface {
            func replace(
                modelId: String,
                part: Int64,
                _ request: ElasticElasticsearchContracts5.Ml.TrainedModels.Definition.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Definition: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Definition.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ml/trained_models"
        \.modelId
        "definition"
        \.part
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.TrainedModels.Definition.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Definition {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Definition.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var definition: String
        public var totalDefinitionLength: Int64
        public var totalParts: Int64

        public init(definition: String, totalDefinitionLength: Int64, totalParts: Int64) {
            self.definition = definition
            self.totalDefinitionLength = totalDefinitionLength
            self.totalParts = totalParts
        }
    }
}
