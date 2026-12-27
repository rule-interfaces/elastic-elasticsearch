public import Elastic_Elasticsearch_Types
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
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            func get(
                jobId: String,
                categoryId: Int64,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdCategoryIdQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdCategoryId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply.GetJobIdCategoryId
            func update(
                jobId: String,
                categoryId: Int64,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.UpdateQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.Update
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply.Update
            func get(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdQuery2,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply.GetJobIdQuery
            func create(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply.Create
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.GetJobIdCategoryId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/anomaly_detectors"
        \.jobId
        "results/categories"
        \.categoryId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdCategoryIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdCategoryId.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "results/categories"
        \.categoryId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.UpdateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.Update.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.GetJobIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/anomaly_detectors"
        \.jobId
        "results/categories"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.GetJobIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "results/categories"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetJobIdCategoryIdQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var partitionFieldValue: String?
        public var size: Int64?

        public init(from: Int64? = nil, partitionFieldValue: String? = nil, size: Int64? = nil) {
            self.from = from
            self.partitionFieldValue = partitionFieldValue
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobIdCategoryId: Hashable, Sendable, JSON.Coded {
        public var page: Elastic.Elasticsearch.MlPage?

        public init(page: Elastic.Elasticsearch.MlPage? = nil) {
            self.page = page
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var partitionFieldValue: String?
        public var size: Int64?

        public init(from: Int64? = nil, partitionFieldValue: String? = nil, size: Int64? = nil) {
            self.from = from
            self.partitionFieldValue = partitionFieldValue
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var page: Elastic.Elasticsearch.MlPage?

        public init(page: Elastic.Elasticsearch.MlPage? = nil) {
            self.page = page
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetJobIdQuery2: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var partitionFieldValue: String?
        public var size: Int64?

        public init(from: Int64? = nil, partitionFieldValue: String? = nil, size: Int64? = nil) {
            self.from = from
            self.partitionFieldValue = partitionFieldValue
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobIdQuery: Hashable, Sendable, JSON.Coded {
        public var page: Elastic.Elasticsearch.MlPage?

        public init(page: Elastic.Elasticsearch.MlPage? = nil) {
            self.page = page
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var from: Int64?
        public var partitionFieldValue: String?
        public var size: Int64?

        public init(from: Int64? = nil, partitionFieldValue: String? = nil, size: Int64? = nil) {
            self.from = from
            self.partitionFieldValue = partitionFieldValue
            self.size = size
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var page: Elastic.Elasticsearch.MlPage?

        public init(page: Elastic.Elasticsearch.MlPage? = nil) {
            self.page = page
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobIdCategoryId: Hashable, Sendable, JSON.Coded {
        public var categories: [Elastic.Elasticsearch.MlCategory]
        public var count: Int64

        public init(categories: [Elastic.Elasticsearch.MlCategory], count: Int64) {
            self.categories = categories
            self.count = count
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var categories: [Elastic.Elasticsearch.MlCategory]
        public var count: Int64

        public init(categories: [Elastic.Elasticsearch.MlCategory], count: Int64) {
            self.categories = categories
            self.count = count
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobIdQuery: Hashable, Sendable, JSON.Coded {
        public var categories: [Elastic.Elasticsearch.MlCategory]
        public var count: Int64

        public init(categories: [Elastic.Elasticsearch.MlCategory], count: Int64) {
            self.categories = categories
            self.count = count
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var categories: [Elastic.Elasticsearch.MlCategory]
        public var count: Int64

        public init(categories: [Elastic.Elasticsearch.MlCategory], count: Int64) {
            self.categories = categories
            self.count = count
        }
    }
}
