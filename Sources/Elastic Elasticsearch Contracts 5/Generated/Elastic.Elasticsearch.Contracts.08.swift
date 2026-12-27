public import Elastic_Elasticsearch_Types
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

extension ElasticElasticsearchContracts5.Ml.TrainedModels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(
                modelId: String,
                _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Request.GetModelIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Reply.GetModelId
            func get(
                _ query: ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Reply.GetQuery
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.GetModelId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/trained_models"
        \.modelId
        "_stats"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Request.GetModelIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/trained_models/_stats"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetModelIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var from: Int64?
        public var size: Int64?

        public init(allowNoMatch: Bool? = nil, from: Int64? = nil, size: Int64? = nil) {
            self.allowNoMatch = allowNoMatch
            self.from = from
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var from: Int64?
        public var size: Int64?

        public init(allowNoMatch: Bool? = nil, from: Int64? = nil, size: Int64? = nil) {
            self.allowNoMatch = allowNoMatch
            self.from = from
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetModelId: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var trainedModelStats: [Elastic.Elasticsearch.MlTrainedModelStats]

        public init(count: Int64, trainedModelStats: [Elastic.Elasticsearch.MlTrainedModelStats]) {
            self.count = count
            self.trainedModelStats = trainedModelStats
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var trainedModelStats: [Elastic.Elasticsearch.MlTrainedModelStats]

        public init(count: Int64, trainedModelStats: [Elastic.Elasticsearch.MlTrainedModelStats]) {
            self.count = count
            self.trainedModelStats = trainedModelStats
        }
    }
}
