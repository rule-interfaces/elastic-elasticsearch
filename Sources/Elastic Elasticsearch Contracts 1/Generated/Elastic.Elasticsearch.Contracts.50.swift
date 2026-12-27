public import Elastic_Elasticsearch_Types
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

extension ElasticElasticsearchContracts1.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts1.Cluster.Settings.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Cluster.Settings.Reply.Get
            func replace(
                _ query: ElasticElasticsearchContracts1.Cluster.Settings.Request.ReplaceQuery,
                _ request: ElasticElasticsearchContracts1.Cluster.Settings.Request.Replace
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Cluster.Settings.Reply.Replace
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Settings: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cluster.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cluster/settings"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.Settings.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_cluster/settings"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.Settings.Request.ReplaceQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Cluster.Settings.Request.Replace.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.Settings {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cluster.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var flatSettings: Bool?
        public var includeDefaults: Bool?
        public var masterTimeout: String?
        public var timeout: String?

        public init(flatSettings: Bool? = nil, includeDefaults: Bool? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.flatSettings = flatSettings
            self.includeDefaults = includeDefaults
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var flatSettings: Bool?
        public var masterTimeout: String?
        public var timeout: String?

        public init(flatSettings: Bool? = nil, masterTimeout: String? = nil, timeout: String? = nil) {
            self.flatSettings = flatSettings
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var persistent: [String: JSON]?
        public var transient: [String: JSON]?

        public init(persistent: [String: JSON]? = nil, transient: [String: JSON]? = nil) {
            self.persistent = persistent
            self.transient = transient
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Settings {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Cluster.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var persistent: [String: JSON]
        public var transient: [String: JSON]
        public var defaults: [String: JSON]?

        public init(persistent: [String: JSON], transient: [String: JSON], defaults: [String: JSON]? = nil) {
            self.persistent = persistent
            self.transient = transient
            self.defaults = defaults
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var persistent: [String: JSON]
        public var transient: [String: JSON]

        public init(acknowledged: Bool, persistent: [String: JSON], transient: [String: JSON]) {
            self.acknowledged = acknowledged
            self.persistent = persistent
            self.transient = transient
        }
    }
}
