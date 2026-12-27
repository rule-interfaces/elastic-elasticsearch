public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            func create(
                modelId: String,
                _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/trained_models"
        \.modelId
        "deployment/_update"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var numberOfAllocations: Int64?

        public init(numberOfAllocations: Int64? = nil) {
            self.numberOfAllocations = numberOfAllocations
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var numberOfAllocations: Int64?
        public var adaptiveAllocations: Elastic.Elasticsearch.MlAdaptiveAllocationsSettings?

        public init(numberOfAllocations: Int64? = nil, adaptiveAllocations: Elastic.Elasticsearch.MlAdaptiveAllocationsSettings? = nil) {
            self.numberOfAllocations = numberOfAllocations
            self.adaptiveAllocations = adaptiveAllocations
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var assignment: Elastic.Elasticsearch.MlTrainedModelAssignment

        public init(assignment: Elastic.Elasticsearch.MlTrainedModelAssignment) {
            self.assignment = assignment
        }
    }
}
