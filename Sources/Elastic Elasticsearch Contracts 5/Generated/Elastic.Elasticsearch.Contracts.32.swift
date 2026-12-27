public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts5.Ml.DataFrame {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluate: Evaluate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/data_frame/_evaluate"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var evaluation: Elastic.Elasticsearch.MlDataframeEvaluationContainer
        public var index: String
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(evaluation: Elastic.Elasticsearch.MlDataframeEvaluationContainer, index: String, query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.evaluation = evaluation
            self.index = index
            self.query = query
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.DataFrame.Evaluate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var classification: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeClassificationSummary?
        public var outlierDetection: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeOutlierDetectionSummary?
        public var regression: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeRegressionSummary?

        public init(
            classification: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeClassificationSummary? = nil,
            outlierDetection: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeOutlierDetectionSummary? = nil,
            regression: Elastic.Elasticsearch.MlEvaluateDataFrameDataframeRegressionSummary? = nil
        ) {
            self.classification = classification
            self.outlierDetection = outlierDetection
            self.regression = regression
        }
    }
}
