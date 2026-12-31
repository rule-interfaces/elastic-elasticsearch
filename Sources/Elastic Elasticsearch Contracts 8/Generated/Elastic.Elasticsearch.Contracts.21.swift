import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts8.Watcher {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts8.Watcher.Settings.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Settings.Reply.Get
            func replace(
                _ query: ElasticElasticsearchContracts8.Watcher.Settings.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts8.Watcher.Settings.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Settings.Reply.Replace
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Settings: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Watcher.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_watcher/settings"
        HTTP.Query.form(ElasticElasticsearchContracts8.Watcher.Settings.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_watcher/settings"
        HTTP.Query.form(ElasticElasticsearchContracts8.Watcher.Settings.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts8.Watcher.Settings.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Settings {
    public enum Request {}
}

extension ElasticElasticsearchContracts8.Watcher.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("index.auto_expand_replicas")
        public var indexAutoExpandReplicas: String?
        @Named("index.number_of_replicas")
        public var indexNumberOfReplicas: Int64?

        public init(indexAutoExpandReplicas: String? = nil, indexNumberOfReplicas: Int64? = nil) {
            self.indexAutoExpandReplicas = indexAutoExpandReplicas
            self.indexNumberOfReplicas = indexNumberOfReplicas
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Settings {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Watcher.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var index: Elastic.Elasticsearch.IndicesIndexSettings

        @inline(never)
        public init(index: Elastic.Elasticsearch.IndicesIndexSettings) {
            self.index = index
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool

        public init(acknowledged: Bool) {
            self.acknowledged = acknowledged
        }
    }
}
