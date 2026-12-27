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

extension ElasticElasticsearchContracts6.Snapshot {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts6.Snapshot.Status.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Status.Reply.GetQuery
            func get(
                repository: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Status.Request.GetRepositoryQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Status.Reply.GetRepositoryQuery
            func get(
                repository: String,
                snapshot: String,
                _ query: ElasticElasticsearchContracts6.Snapshot.Status.Request.GetRepositorySnapshotQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Snapshot.Status.Reply.GetRepositorySnapshot
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Status: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Snapshot.Status.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_snapshot/_status"
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Status.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Status.GetRepositoryQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_snapshot"
        \.repository
        "_status"
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Status.Request.GetRepositoryQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Status.GetRepositorySnapshot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_snapshot"
        \.repository
        \.snapshot
        "_status"
        HTTP.Query.form(ElasticElasticsearchContracts6.Snapshot.Status.Request.GetRepositorySnapshotQuery.self)
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Status {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.Snapshot.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?

        public init(ignoreUnavailable: Bool? = nil, masterTimeout: String? = nil) {
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRepositoryQuery: Hashable, Sendable, Form.Coded {
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?

        public init(ignoreUnavailable: Bool? = nil, masterTimeout: String? = nil) {
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRepositorySnapshotQuery: Hashable, Sendable, Form.Coded {
        public var ignoreUnavailable: Bool?
        public var masterTimeout: String?

        public init(ignoreUnavailable: Bool? = nil, masterTimeout: String? = nil) {
            self.ignoreUnavailable = ignoreUnavailable
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Status {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.Snapshot.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var snapshots: [Elastic.Elasticsearch.SnapshotStatus]

        public init(snapshots: [Elastic.Elasticsearch.SnapshotStatus]) {
            self.snapshots = snapshots
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRepositoryQuery: Hashable, Sendable, JSON.Coded {
        public var snapshots: [Elastic.Elasticsearch.SnapshotStatus]

        public init(snapshots: [Elastic.Elasticsearch.SnapshotStatus]) {
            self.snapshots = snapshots
        }
    }
}

extension ElasticElasticsearchContracts6.Snapshot.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRepositorySnapshot: Hashable, Sendable, JSON.Coded {
        public var snapshots: [Elastic.Elasticsearch.SnapshotStatus]

        public init(snapshots: [Elastic.Elasticsearch.SnapshotStatus]) {
            self.snapshots = snapshots
        }
    }
}
