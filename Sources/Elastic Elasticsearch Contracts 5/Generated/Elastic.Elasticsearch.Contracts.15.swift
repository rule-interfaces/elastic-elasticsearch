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

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelSnapshots: ModelSnapshots.Interface, Sendable {
        public protocol Interface {
            var upgrade: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade { get }
            func get(
                jobId: String,
                snapshotId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.GetJobIdSnapshotIdQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.GetJobIdSnapshotId
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply.GetJobIdSnapshotId
            func update(
                jobId: String,
                snapshotId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.UpdateJobIdSnapshotIdQuery2,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.UpdateJobIdSnapshotIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply.UpdateJobIdSnapshotIdQuery
            func delete(jobId: String, snapshotId: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.GetJobIdQuery2,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.GetJobIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply.GetJobIdQuery
            func create(
                jobId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.CreateQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.Create
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply.Create
            func revert(
                jobId: String,
                snapshotId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.RevertQuery,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.Revert
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply.Revert
            func update(
                jobId: String,
                snapshotId: String,
                _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.UpdateJobIdSnapshotIdRequest
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply.UpdateJobIdSnapshotIdRequest
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.GetJobIdSnapshotId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/anomaly_detectors"
        \.jobId
        "model_snapshots"
        \.snapshotId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.GetJobIdSnapshotIdQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.GetJobIdSnapshotId.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.UpdateJobIdSnapshotIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "model_snapshots"
        \.snapshotId
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.UpdateJobIdSnapshotIdQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.UpdateJobIdSnapshotIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_ml/anomaly_detectors"
        \.jobId
        "model_snapshots"
        \.snapshotId
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.GetJobIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/anomaly_detectors"
        \.jobId
        "model_snapshots"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.GetJobIdQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.GetJobIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "model_snapshots"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.CreateQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.Create.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Revert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "model_snapshots"
        \.snapshotId
        "_revert"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.RevertQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.Revert.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.UpdateJobIdSnapshotIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "model_snapshots"
        \.snapshotId
        "_update"
        HTTP.Body.json(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.UpdateJobIdSnapshotIdRequest.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetJobIdSnapshotIdQuery: Hashable, Sendable, Form.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var from: Int64?
        public var size: Int64?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(desc: Bool? = nil, end: Elastic.Elasticsearch.DateTimeForm? = nil, from: Int64? = nil, size: Int64? = nil, sort: String? = nil, start: Elastic.Elasticsearch.DateTimeForm? = nil) {
            self.desc = desc
            self.end = end
            self.from = from
            self.size = size
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobIdSnapshotId: Hashable, Sendable, JSON.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTime?
        public var page: Elastic.Elasticsearch.MlPage?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTime?

        public init(desc: Bool? = nil, end: Elastic.Elasticsearch.DateTime? = nil, page: Elastic.Elasticsearch.MlPage? = nil, sort: String? = nil, start: Elastic.Elasticsearch.DateTime? = nil) {
            self.desc = desc
            self.end = end
            self.page = page
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateJobIdSnapshotIdQuery2: Hashable, Sendable, Form.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var from: Int64?
        public var size: Int64?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(desc: Bool? = nil, end: Elastic.Elasticsearch.DateTimeForm? = nil, from: Int64? = nil, size: Int64? = nil, sort: String? = nil, start: Elastic.Elasticsearch.DateTimeForm? = nil) {
            self.desc = desc
            self.end = end
            self.from = from
            self.size = size
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateJobIdSnapshotIdQuery: Hashable, Sendable, JSON.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTime?
        public var page: Elastic.Elasticsearch.MlPage?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTime?

        public init(desc: Bool? = nil, end: Elastic.Elasticsearch.DateTime? = nil, page: Elastic.Elasticsearch.MlPage? = nil, sort: String? = nil, start: Elastic.Elasticsearch.DateTime? = nil) {
            self.desc = desc
            self.end = end
            self.page = page
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetJobIdQuery2: Hashable, Sendable, Form.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var from: Int64?
        public var size: Int64?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(desc: Bool? = nil, end: Elastic.Elasticsearch.DateTimeForm? = nil, from: Int64? = nil, size: Int64? = nil, sort: String? = nil, start: Elastic.Elasticsearch.DateTimeForm? = nil) {
            self.desc = desc
            self.end = end
            self.from = from
            self.size = size
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobIdQuery: Hashable, Sendable, JSON.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTime?
        public var page: Elastic.Elasticsearch.MlPage?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTime?

        public init(desc: Bool? = nil, end: Elastic.Elasticsearch.DateTime? = nil, page: Elastic.Elasticsearch.MlPage? = nil, sort: String? = nil, start: Elastic.Elasticsearch.DateTime? = nil) {
            self.desc = desc
            self.end = end
            self.page = page
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTimeForm?
        public var from: Int64?
        public var size: Int64?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTimeForm?

        public init(desc: Bool? = nil, end: Elastic.Elasticsearch.DateTimeForm? = nil, from: Int64? = nil, size: Int64? = nil, sort: String? = nil, start: Elastic.Elasticsearch.DateTimeForm? = nil) {
            self.desc = desc
            self.end = end
            self.from = from
            self.size = size
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var desc: Bool?
        public var end: Elastic.Elasticsearch.DateTime?
        public var page: Elastic.Elasticsearch.MlPage?
        public var sort: String?
        public var start: Elastic.Elasticsearch.DateTime?

        public init(desc: Bool? = nil, end: Elastic.Elasticsearch.DateTime? = nil, page: Elastic.Elasticsearch.MlPage? = nil, sort: String? = nil, start: Elastic.Elasticsearch.DateTime? = nil) {
            self.desc = desc
            self.end = end
            self.page = page
            self.sort = sort
            self.start = start
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RevertQuery: Hashable, Sendable, Form.Coded {
        public var deleteInterveningResults: Bool?

        public init(deleteInterveningResults: Bool? = nil) {
            self.deleteInterveningResults = deleteInterveningResults
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revert: Hashable, Sendable, JSON.Coded {
        public var deleteInterveningResults: Bool?

        public init(deleteInterveningResults: Bool? = nil) {
            self.deleteInterveningResults = deleteInterveningResults
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateJobIdSnapshotIdRequest: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var retain: Bool?

        public init(description: String? = nil, retain: Bool? = nil) {
            self.description = description
            self.retain = retain
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobIdSnapshotId: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var modelSnapshots: [Elastic.Elasticsearch.MlModelSnapshot]

        public init(count: Int64, modelSnapshots: [Elastic.Elasticsearch.MlModelSnapshot]) {
            self.count = count
            self.modelSnapshots = modelSnapshots
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateJobIdSnapshotIdQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var modelSnapshots: [Elastic.Elasticsearch.MlModelSnapshot]

        public init(count: Int64, modelSnapshots: [Elastic.Elasticsearch.MlModelSnapshot]) {
            self.count = count
            self.modelSnapshots = modelSnapshots
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetJobIdQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var modelSnapshots: [Elastic.Elasticsearch.MlModelSnapshot]

        public init(count: Int64, modelSnapshots: [Elastic.Elasticsearch.MlModelSnapshot]) {
            self.count = count
            self.modelSnapshots = modelSnapshots
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var modelSnapshots: [Elastic.Elasticsearch.MlModelSnapshot]

        public init(count: Int64, modelSnapshots: [Elastic.Elasticsearch.MlModelSnapshot]) {
            self.count = count
            self.modelSnapshots = modelSnapshots
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revert: Hashable, Sendable, JSON.Coded {
        public var model: Elastic.Elasticsearch.MlModelSnapshot

        public init(model: Elastic.Elasticsearch.MlModelSnapshot) {
            self.model = model
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateJobIdSnapshotIdRequest: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var model: Elastic.Elasticsearch.MlModelSnapshot

        public init(acknowledged: Bool, model: Elastic.Elasticsearch.MlModelSnapshot) {
            self.acknowledged = acknowledged
            self.model = model
        }
    }
}
