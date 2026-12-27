public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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
    public struct Start: Start.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                modelId: String,
                _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/trained_models"
        \.modelId
        "deployment/_start"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var cacheSize: Elastic.Elasticsearch.ByteSizeForm?
        public var deploymentId: String?
        public var numberOfAllocations: Int64?
        public var priority: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery.Priority?
        public var queueCapacity: Int64?
        public var threadsPerAllocation: Int64?
        public var timeout: String?
        public var waitFor: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery.WaitFor?

        public init(
            cacheSize: Elastic.Elasticsearch.ByteSizeForm? = nil,
            deploymentId: String? = nil,
            numberOfAllocations: Int64? = nil,
            priority: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery.Priority? = nil,
            queueCapacity: Int64? = nil,
            threadsPerAllocation: Int64? = nil,
            timeout: String? = nil,
            waitFor: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery.WaitFor? = nil
        ) {
            self.cacheSize = cacheSize
            self.deploymentId = deploymentId
            self.numberOfAllocations = numberOfAllocations
            self.priority = priority
            self.queueCapacity = queueCapacity
            self.threadsPerAllocation = threadsPerAllocation
            self.timeout = timeout
            self.waitFor = waitFor
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var adaptiveAllocations: Elastic.Elasticsearch.MlAdaptiveAllocationsSettings?

        public init(adaptiveAllocations: Elastic.Elasticsearch.MlAdaptiveAllocationsSettings? = nil) {
            self.adaptiveAllocations = adaptiveAllocations
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var assignment: Elastic.Elasticsearch.MlTrainedModelAssignment

        public init(assignment: Elastic.Elasticsearch.MlTrainedModelAssignment) {
            self.assignment = assignment
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery.Priority {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery.WaitFor {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery {
    public enum Priority: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case low
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start.RequestValues.CallAsFunctionQuery {
    public enum WaitFor: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case started
        case starting
        case fullyAllocated = "fully_allocated"
    }
}
