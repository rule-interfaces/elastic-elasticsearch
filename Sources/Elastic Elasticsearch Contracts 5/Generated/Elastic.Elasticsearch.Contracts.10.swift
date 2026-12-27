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
    public struct Vocabulary: Vocabulary.Interface, Sendable {
        public protocol Interface {
            func replace(
                modelId: String,
                _ request: ElasticElasticsearchContracts5.Ml.TrainedModels.Vocabulary.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Vocabulary: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Vocabulary.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_ml/trained_models"
        \.modelId
        "vocabulary"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.TrainedModels.Vocabulary.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Vocabulary {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Vocabulary.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var vocabulary: [String]
        public var merges: [String]?
        public var scores: [Double]?

        public init(vocabulary: [String], merges: [String]? = nil, scores: [Double]? = nil) {
            self.vocabulary = vocabulary
            self.merges = merges
            self.scores = scores
        }
    }
}
