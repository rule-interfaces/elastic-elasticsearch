public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EstimateModelMemory: EstimateModelMemory.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors/_estimate_model_memory"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var analysisConfig: Elastic.Elasticsearch.MlAnalysisConfig?
        public var maxBucketCardinality: [String: Int64]?
        public var overallCardinality: [String: Int64]?

        public init(analysisConfig: Elastic.Elasticsearch.MlAnalysisConfig? = nil, maxBucketCardinality: [String: Int64]? = nil, overallCardinality: [String: Int64]? = nil) {
            self.analysisConfig = analysisConfig
            self.maxBucketCardinality = maxBucketCardinality
            self.overallCardinality = overallCardinality
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.EstimateModelMemory.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var modelMemoryEstimate: String

        public init(modelMemoryEstimate: String) {
            self.modelMemoryEstimate = modelMemoryEstimate
        }
    }
}
