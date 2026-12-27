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
    public struct Buckets: Buckets.Interface, Sendable {
        public protocol Interface {
            func get(
                jobId: String,
                timestamp: Elastic.Elasticsearch.DateTimeForm,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.GetJobIdTimestampQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.GetJobIdTimestamp
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Reply.GetJobIdTimestamp
            func update(
                jobId: String,
                timestamp: Elastic.Elasticsearch.DateTimeForm,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.UpdateQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.Update
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Reply.Update
            func get(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.GetJobIdQuery2,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.GetJobIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Reply.GetJobIdQuery
            func create(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.GetJobIdTimestamp: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/anomaly_detectors"
        \.jobId
        "results/buckets"
        HTTP.Segment.form(Elastic.Elasticsearch.DateTimeForm.self)
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.GetJobIdTimestampQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.GetJobIdTimestamp.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "results/buckets"
        HTTP.Segment.form(Elastic.Elasticsearch.DateTimeForm.self)
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.UpdateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.Update.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.GetJobIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/anomaly_detectors"
        \.jobId
        "results/buckets"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.GetJobIdQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.GetJobIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "results/buckets"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetJobIdTimestampQuery: Hashable, Sendable, Form.Coded {
        public var anomalyScore: Double?
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var excludeInterim: Bool?
        public var expand: Bool?
        public var from: Int64?
        public var size: Int64?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(
            anomalyScore: Double? = nil,
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTimeForm? = nil,
            excludeInterim: Bool? = nil,
            expand: Bool? = nil,
            from: Int64? = nil,
            size: Int64? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTimeForm? = nil
        ) {
            self.anomalyScore = anomalyScore
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.expand = expand
            self.from = from
            self.size = size
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobIdTimestamp: Hashable, Sendable, JSON.Coded {
        public var anomalyScore: Double?
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTime?
        public var excludeInterim: Bool?
        public var expand: Bool?
        public var page: Elastic.Elasticsearch.MlPage?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTime?

        public init(
            anomalyScore: Double? = nil,
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTime? = nil,
            excludeInterim: Bool? = nil,
            expand: Bool? = nil,
            page: Elastic.Elasticsearch.MlPage? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.anomalyScore = anomalyScore
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.expand = expand
            self.page = page
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var anomalyScore: Double?
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var excludeInterim: Bool?
        public var expand: Bool?
        public var from: Int64?
        public var size: Int64?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(
            anomalyScore: Double? = nil,
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTimeForm? = nil,
            excludeInterim: Bool? = nil,
            expand: Bool? = nil,
            from: Int64? = nil,
            size: Int64? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTimeForm? = nil
        ) {
            self.anomalyScore = anomalyScore
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.expand = expand
            self.from = from
            self.size = size
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var anomalyScore: Double?
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTime?
        public var excludeInterim: Bool?
        public var expand: Bool?
        public var page: Elastic.Elasticsearch.MlPage?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTime?

        public init(
            anomalyScore: Double? = nil,
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTime? = nil,
            excludeInterim: Bool? = nil,
            expand: Bool? = nil,
            page: Elastic.Elasticsearch.MlPage? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.anomalyScore = anomalyScore
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.expand = expand
            self.page = page
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetJobIdQuery2: Hashable, Sendable, Form.Coded {
        public var anomalyScore: Double?
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var excludeInterim: Bool?
        public var expand: Bool?
        public var from: Int64?
        public var size: Int64?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(
            anomalyScore: Double? = nil,
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTimeForm? = nil,
            excludeInterim: Bool? = nil,
            expand: Bool? = nil,
            from: Int64? = nil,
            size: Int64? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTimeForm? = nil
        ) {
            self.anomalyScore = anomalyScore
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.expand = expand
            self.from = from
            self.size = size
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobIdQuery: Hashable, Sendable, JSON.Coded {
        public var anomalyScore: Double?
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTime?
        public var excludeInterim: Bool?
        public var expand: Bool?
        public var page: Elastic.Elasticsearch.MlPage?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTime?

        public init(
            anomalyScore: Double? = nil,
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTime? = nil,
            excludeInterim: Bool? = nil,
            expand: Bool? = nil,
            page: Elastic.Elasticsearch.MlPage? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.anomalyScore = anomalyScore
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.expand = expand
            self.page = page
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var anomalyScore: Double?
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var excludeInterim: Bool?
        public var expand: Bool?
        public var from: Int64?
        public var size: Int64?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(
            anomalyScore: Double? = nil,
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTimeForm? = nil,
            excludeInterim: Bool? = nil,
            expand: Bool? = nil,
            from: Int64? = nil,
            size: Int64? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTimeForm? = nil
        ) {
            self.anomalyScore = anomalyScore
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.expand = expand
            self.from = from
            self.size = size
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var anomalyScore: Double?
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTime?
        public var excludeInterim: Bool?
        public var expand: Bool?
        public var page: Elastic.Elasticsearch.MlPage?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTime?

        public init(
            anomalyScore: Double? = nil,
            desc: Bool? = nil,
            end: Elastic.Elasticsearch.DateTime? = nil,
            excludeInterim: Bool? = nil,
            expand: Bool? = nil,
            page: Elastic.Elasticsearch.MlPage? = nil,
            sort: String? = nil,
            start: Elastic.Elasticsearch.DateTime? = nil
        ) {
            self.anomalyScore = anomalyScore
            self.desc = desc
            self.end = end
            self.excludeInterim = excludeInterim
            self.expand = expand
            self.page = page
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobIdTimestamp: Hashable, Sendable, JSON.Coded {
        public var buckets: [Elastic.Elasticsearch.MlBucketSummary]
        public var count: Int64

        public init(buckets: [Elastic.Elasticsearch.MlBucketSummary], count: Int64) {
            self.buckets = buckets
            self.count = count
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var buckets: [Elastic.Elasticsearch.MlBucketSummary]
        public var count: Int64

        public init(buckets: [Elastic.Elasticsearch.MlBucketSummary], count: Int64) {
            self.buckets = buckets
            self.count = count
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobIdQuery: Hashable, Sendable, JSON.Coded {
        public var buckets: [Elastic.Elasticsearch.MlBucketSummary]
        public var count: Int64

        public init(buckets: [Elastic.Elasticsearch.MlBucketSummary], count: Int64) {
            self.buckets = buckets
            self.count = count
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var buckets: [Elastic.Elasticsearch.MlBucketSummary]
        public var count: Int64

        public init(buckets: [Elastic.Elasticsearch.MlBucketSummary], count: Int64) {
            self.buckets = buckets
            self.count = count
        }
    }
}
