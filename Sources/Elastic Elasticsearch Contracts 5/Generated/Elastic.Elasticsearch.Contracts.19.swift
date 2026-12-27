public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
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

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Influencers: Influencers.Interface, Sendable {
        public protocol Interface {
            func get(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.GetQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Reply.Get
            func create(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/anomaly_detectors"
        \.jobId
        "results/influencers"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.Get.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "results/influencers"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var excludeInterim: Bool?
        public var influencerScore: Double?
        public var from: Int64?
        public var size: Int64?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTimeForm? = nil,
            excludeInterim: Bool? = nil,
            influencerScore: Double? = nil,
            from: Int64? = nil,
            size: Int64? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTimeForm? = nil
        ) {
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.influencerScore = influencerScore
            self.from = from
            self.size = size
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var page: Elastic.Elasticsearch.MlPage?

        public init(page: Elastic.Elasticsearch.MlPage? = nil) {
            self.page = page
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var excludeInterim: Bool?
        public var influencerScore: Double?
        public var from: Int64?
        public var size: Int64?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTimeForm? = nil,
            excludeInterim: Bool? = nil,
            influencerScore: Double? = nil,
            from: Int64? = nil,
            size: Int64? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTimeForm? = nil
        ) {
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.influencerScore = influencerScore
            self.from = from
            self.size = size
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var page: Elastic.Elasticsearch.MlPage?

        public init(page: Elastic.Elasticsearch.MlPage? = nil) {
            self.page = page
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var influencers: [Elastic.Elasticsearch.MlInfluencer]

        public init(count: Int64, influencers: [Elastic.Elasticsearch.MlInfluencer]) {
            self.count = count
            self.influencers = influencers
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var influencers: [Elastic.Elasticsearch.MlInfluencer]

        public init(count: Int64, influencers: [Elastic.Elasticsearch.MlInfluencer]) {
            self.count = count
            self.influencers = influencers
        }
    }
}
