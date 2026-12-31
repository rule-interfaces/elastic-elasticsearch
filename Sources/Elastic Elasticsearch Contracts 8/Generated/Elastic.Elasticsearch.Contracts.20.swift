import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts8.Watcher {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var ack: ElasticElasticsearchContracts8.Watcher.Watch.Ack { get }
            var activate: ElasticElasticsearchContracts8.Watcher.Watch.Activate { get }
            var deactivate: ElasticElasticsearchContracts8.Watcher.Watch.Deactivate { get }
            var execute: ElasticElasticsearchContracts8.Watcher.Watch.Execute { get }
            func get(id: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Reply.Get
            func post(
                id: String,
                _ query: ElasticElasticsearchContracts8.Watcher.Watch.Request.PostQuery,
                _ request: ElasticElasticsearchContracts8.Watcher.Watch.Request.Post
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Reply.Post
            func replace(
                id: String,
                _ query: ElasticElasticsearchContracts8.Watcher.Watch.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts8.Watcher.Watch.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Reply.Replace
            func delete(id: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Watch.Reply.Delete
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Watcher.Watch.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_watcher/watch"
        \.id
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_watcher/watch/_execute")
        "_watcher/watch"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts8.Watcher.Watch.Request.PostQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Watcher.Watch.Request.Post.self)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("_watcher/watch/_execute")
        "_watcher/watch"
        \.id
        HTTP.Query.form(ElasticElasticsearchContracts8.Watcher.Watch.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Watcher.Watch.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_watcher/watch"
        \.id
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch {
    public enum Request {}
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostQuery: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var ifPrimaryTerm: Int64?
        public var ifSeqNo: Int64?
        public var version: Int64?

        public init(active: Bool? = nil, ifPrimaryTerm: Int64? = nil, ifSeqNo: Int64? = nil, version: Int64? = nil) {
            self.active = active
            self.ifPrimaryTerm = ifPrimaryTerm
            self.ifSeqNo = ifSeqNo
            self.version = version
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var actions: [String: Elastic.Elasticsearch.WatcherAction]?
        public var condition: Elastic.Elasticsearch.WatcherConditionContainer?
        public var input: Elastic.Elasticsearch.WatcherInputContainer?
        public var metadata: [String: JSON]?
        public var throttlePeriod: Elastic.Elasticsearch.Duration?
        public var throttlePeriodInMillis: Int64?
        public var transform: Elastic.Elasticsearch.TransformContainer?
        public var trigger: Elastic.Elasticsearch.WatcherTriggerContainer?

        @inline(never)
        public init(
            actions: [String: Elastic.Elasticsearch.WatcherAction]? = nil,
            condition: Elastic.Elasticsearch.WatcherConditionContainer? = nil,
            input: Elastic.Elasticsearch.WatcherInputContainer? = nil,
            metadata: [String: JSON]? = nil,
            throttlePeriod: Elastic.Elasticsearch.Duration? = nil,
            throttlePeriodInMillis: Int64? = nil,
            transform: Elastic.Elasticsearch.TransformContainer? = nil,
            trigger: Elastic.Elasticsearch.WatcherTriggerContainer? = nil
        ) {
            self.actions = actions
            self.condition = condition
            self.input = input
            self.metadata = metadata
            self.throttlePeriod = throttlePeriod
            self.throttlePeriodInMillis = throttlePeriodInMillis
            self.transform = transform
            self.trigger = trigger
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var active: Bool?
        public var ifPrimaryTerm: Int64?
        public var ifSeqNo: Int64?
        public var version: Int64?

        public init(active: Bool? = nil, ifPrimaryTerm: Int64? = nil, ifSeqNo: Int64? = nil, version: Int64? = nil) {
            self.active = active
            self.ifPrimaryTerm = ifPrimaryTerm
            self.ifSeqNo = ifSeqNo
            self.version = version
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var actions: [String: Elastic.Elasticsearch.WatcherAction]?
        public var condition: Elastic.Elasticsearch.WatcherConditionContainer?
        public var input: Elastic.Elasticsearch.WatcherInputContainer?
        public var metadata: [String: JSON]?
        public var throttlePeriod: Elastic.Elasticsearch.Duration?
        public var throttlePeriodInMillis: Int64?
        public var transform: Elastic.Elasticsearch.TransformContainer?
        public var trigger: Elastic.Elasticsearch.WatcherTriggerContainer?

        @inline(never)
        public init(
            actions: [String: Elastic.Elasticsearch.WatcherAction]? = nil,
            condition: Elastic.Elasticsearch.WatcherConditionContainer? = nil,
            input: Elastic.Elasticsearch.WatcherInputContainer? = nil,
            metadata: [String: JSON]? = nil,
            throttlePeriod: Elastic.Elasticsearch.Duration? = nil,
            throttlePeriodInMillis: Int64? = nil,
            transform: Elastic.Elasticsearch.TransformContainer? = nil,
            trigger: Elastic.Elasticsearch.WatcherTriggerContainer? = nil
        ) {
            self.actions = actions
            self.condition = condition
            self.input = input
            self.metadata = metadata
            self.throttlePeriod = throttlePeriod
            self.throttlePeriodInMillis = throttlePeriodInMillis
            self.transform = transform
            self.trigger = trigger
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var found: Bool
        @Named("_id")
        public var id: String
        public var status: Elastic.Elasticsearch.WatcherWatchStatus?
        public var watch: Elastic.Elasticsearch.WatcherWatch?
        @Named("_primary_term")
        public var primaryTerm: Int64?
        @Named("_seq_no")
        public var seqNo: Int64?
        @Named("_version")
        public var version: Int64?

        @inline(never)
        public init(
            found: Bool,
            id: String,
            status: Elastic.Elasticsearch.WatcherWatchStatus? = nil,
            watch: Elastic.Elasticsearch.WatcherWatch? = nil,
            primaryTerm: Int64? = nil,
            seqNo: Int64? = nil,
            version: Int64? = nil
        ) {
            self.found = found
            self.id = id
            self.status = status
            self.watch = watch
            self.primaryTerm = primaryTerm
            self.seqNo = seqNo
            self.version = version
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Post: Hashable, Sendable, JSON.Coded {
        public var created: Bool
        @Named("_id")
        public var id: String
        @Named("_primary_term")
        public var primaryTerm: Int64
        @Named("_seq_no")
        public var seqNo: Int64
        @Named("_version")
        public var version: Int64

        public init(created: Bool, id: String, primaryTerm: Int64, seqNo: Int64, version: Int64) {
            self.created = created
            self.id = id
            self.primaryTerm = primaryTerm
            self.seqNo = seqNo
            self.version = version
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var created: Bool
        @Named("_id")
        public var id: String
        @Named("_primary_term")
        public var primaryTerm: Int64
        @Named("_seq_no")
        public var seqNo: Int64
        @Named("_version")
        public var version: Int64

        public init(created: Bool, id: String, primaryTerm: Int64, seqNo: Int64, version: Int64) {
            self.created = created
            self.id = id
            self.primaryTerm = primaryTerm
            self.seqNo = seqNo
            self.version = version
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Watch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var found: Bool
        @Named("_id")
        public var id: String
        @Named("_version")
        public var version: Int64

        public init(found: Bool, id: String, version: Int64) {
            self.found = found
            self.id = id
            self.version = version
        }
    }
}
