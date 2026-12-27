public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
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
    public struct OverallBuckets: OverallBuckets.Interface, Sendable {
        public protocol Interface {
            func get(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request.GetQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Reply.Get
            func create(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/anomaly_detectors"
        \.jobId
        "results/overall_buckets"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request.Get.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "results/overall_buckets"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var bucketSpan: String?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var excludeInterim: Bool?
        public var overallScore: Double?
        public var start: Elastic.Elasticsearch.DateTimeForm?
        public var topN: Int64?

        public init(
            allowNoMatch: Bool? = nil,
            bucketSpan: String? = nil,
            end: Elastic.Elasticsearch.DateTimeForm? = nil,
            excludeInterim: Bool? = nil,
            overallScore: Double? = nil,
            start: Elastic.Elasticsearch.DateTimeForm? = nil,
            topN: Int64? = nil
        ) {
            self.allowNoMatch = allowNoMatch
            self.bucketSpan = bucketSpan
            self.end = end
            self.excludeInterim = excludeInterim
            self.overallScore = overallScore
            self.start = start
            self.topN = topN
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var allowNoMatch: Bool?
        public var bucketSpan: Elastic.Elasticsearch.Duration?
        public var end: Elastic.Elasticsearch.DateTime?
        public var excludeInterim: Bool?
        public var overallScore: Double?
        public var start: Elastic.Elasticsearch.DateTime?
        public var topN: Int64?

        public init(
            allowNoMatch: Bool? = nil,
            bucketSpan: Elastic.Elasticsearch.Duration? = nil,
            end: Elastic.Elasticsearch.DateTime? = nil,
            excludeInterim: Bool? = nil,
            overallScore: Double? = nil,
            start: Elastic.Elasticsearch.DateTime? = nil,
            topN: Int64? = nil
        ) {
            self.allowNoMatch = allowNoMatch
            self.bucketSpan = bucketSpan
            self.end = end
            self.excludeInterim = excludeInterim
            self.overallScore = overallScore
            self.start = start
            self.topN = topN
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var allowNoMatch: Bool?
        public var bucketSpan: String?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var excludeInterim: Bool?
        public var overallScore: Double?
        public var start: Elastic.Elasticsearch.DateTimeForm?
        public var topN: Int64?

        public init(
            allowNoMatch: Bool? = nil,
            bucketSpan: String? = nil,
            end: Elastic.Elasticsearch.DateTimeForm? = nil,
            excludeInterim: Bool? = nil,
            overallScore: Double? = nil,
            start: Elastic.Elasticsearch.DateTimeForm? = nil,
            topN: Int64? = nil
        ) {
            self.allowNoMatch = allowNoMatch
            self.bucketSpan = bucketSpan
            self.end = end
            self.excludeInterim = excludeInterim
            self.overallScore = overallScore
            self.start = start
            self.topN = topN
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var allowNoMatch: Bool?
        public var bucketSpan: Elastic.Elasticsearch.Duration?
        public var end: Elastic.Elasticsearch.DateTime?
        public var excludeInterim: Bool?
        public var overallScore: Double?
        public var start: Elastic.Elasticsearch.DateTime?
        public var topN: Int64?

        public init(
            allowNoMatch: Bool? = nil,
            bucketSpan: Elastic.Elasticsearch.Duration? = nil,
            end: Elastic.Elasticsearch.DateTime? = nil,
            excludeInterim: Bool? = nil,
            overallScore: Double? = nil,
            start: Elastic.Elasticsearch.DateTime? = nil,
            topN: Int64? = nil
        ) {
            self.allowNoMatch = allowNoMatch
            self.bucketSpan = bucketSpan
            self.end = end
            self.excludeInterim = excludeInterim
            self.overallScore = overallScore
            self.start = start
            self.topN = topN
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var overallBuckets: [Elastic.Elasticsearch.MlOverallBucket]

        public init(count: Int64, overallBuckets: [Elastic.Elasticsearch.MlOverallBucket]) {
            self.count = count
            self.overallBuckets = overallBuckets
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var overallBuckets: [Elastic.Elasticsearch.MlOverallBucket]

        public init(count: Int64, overallBuckets: [Elastic.Elasticsearch.MlOverallBucket]) {
            self.count = count
            self.overallBuckets = overallBuckets
        }
    }
}
