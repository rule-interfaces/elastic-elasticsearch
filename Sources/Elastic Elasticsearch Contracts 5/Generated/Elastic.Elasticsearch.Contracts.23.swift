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

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Reply.GetQuery
            func get(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Request.GetJobIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Reply.GetJobId
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/anomaly_detectors/_stats"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.GetJobId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/anomaly_detectors"
        \.jobId
        "_stats"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Request.GetJobIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?

        public init(allowNoMatch: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetJobIdQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?

        public init(allowNoMatch: Bool? = nil) {
            self.allowNoMatch = allowNoMatch
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var jobs: [Elastic.Elasticsearch.MlJobStats]

        public init(count: Int64, jobs: [Elastic.Elasticsearch.MlJobStats]) {
            self.count = count
            self.jobs = jobs
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobId: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var jobs: [Elastic.Elasticsearch.MlJobStats]

        public init(count: Int64, jobs: [Elastic.Elasticsearch.MlJobStats]) {
            self.count = count
            self.jobs = jobs
        }
    }
}
