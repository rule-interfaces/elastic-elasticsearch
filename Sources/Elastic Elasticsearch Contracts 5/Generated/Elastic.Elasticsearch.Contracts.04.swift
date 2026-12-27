public import Elastic_Elasticsearch_Types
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
    public struct Stop: Stop.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                modelId: String,
                _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/trained_models"
        \.modelId
        "deployment/_stop"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var force: Bool?

        public init(allowNoMatch: Bool? = nil, force: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
            self.force = force
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var allowNoMatch: Bool?
        public var force: Bool?

        public init(id: String? = nil, allowNoMatch: Bool? = nil, force: Bool? = nil) {
            self.id = id
            self.allowNoMatch = allowNoMatch
            self.force = force
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var stopped: Bool

        public init(stopped: Bool) {
            self.stopped = stopped
        }
    }
}
