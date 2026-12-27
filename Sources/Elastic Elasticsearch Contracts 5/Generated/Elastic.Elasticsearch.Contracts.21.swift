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

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            func get(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request.GetQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Reply.Get
            func create(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/anomaly_detectors"
        \.jobId
        "results/records"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request.Get.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "results/records"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var excludeInterim: Bool?
        public var from: Int64?
        public var recordScore: Double?
        public var size: Int64?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTimeForm? = nil,
            excludeInterim: Bool? = nil,
            from: Int64? = nil,
            recordScore: Double? = nil,
            size: Int64? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTimeForm? = nil
        ) {
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.from = from
            self.recordScore = recordScore
            self.size = size
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTime?
        public var excludeInterim: Bool?
        public var page: Elastic.Elasticsearch.MlPage?
        public var recordScore: Double?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTime?

        public init(
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTime? = nil,
            excludeInterim: Bool? = nil,
            page: Elastic.Elasticsearch.MlPage? = nil,
            recordScore: Double? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.page = page
            self.recordScore = recordScore
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var excludeInterim: Bool?
        public var from: Int64?
        public var recordScore: Double?
        public var size: Int64?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTimeForm? = nil,
            excludeInterim: Bool? = nil,
            from: Int64? = nil,
            recordScore: Double? = nil,
            size: Int64? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTimeForm? = nil
        ) {
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.from = from
            self.recordScore = recordScore
            self.size = size
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTime?
        public var excludeInterim: Bool?
        public var page: Elastic.Elasticsearch.MlPage?
        public var recordScore: Double?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTime?

        public init(
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTime? = nil,
            excludeInterim: Bool? = nil,
            page: Elastic.Elasticsearch.MlPage? = nil,
            recordScore: Double? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.page = page
            self.recordScore = recordScore
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var records: [Elastic.Elasticsearch.MlAnomaly]

        public init(count: Int64, records: [Elastic.Elasticsearch.MlAnomaly]) {
            self.count = count
            self.records = records
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var records: [Elastic.Elasticsearch.MlAnomaly]

        public init(count: Int64, records: [Elastic.Elasticsearch.MlAnomaly]) {
            self.count = count
            self.records = records
        }
    }
}
