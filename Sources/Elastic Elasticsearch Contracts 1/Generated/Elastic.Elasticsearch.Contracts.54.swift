public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElasticElasticsearchContracts1.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct State: State.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts1.Cluster.State.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func get(metric: String, _ query: ElasticElasticsearchContracts1.Cluster.State.Request.GetMetricQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
            func get(metric: String, index: String, _ query: ElasticElasticsearchContracts1.Cluster.State.Request.GetMetricIndexQuery) async throws(Elastic.Elasticsearch.Failure) -> JSON
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.State: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cluster.State.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cluster/state"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.State.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.State.GetMetricQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cluster/state"
        \.metric
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.State.Request.GetMetricQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.State.GetMetricIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cluster/state"
        \.metric
        \.index
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.State.Request.GetMetricIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.State {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cluster.State.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flatSettings: Bool?
        public var ignoreUnavailable: Bool?
        public var local: Bool?
        public var masterTimeout: String?
        public var waitForMetadataVersion: Int64?
        public var waitForTimeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flatSettings: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            waitForMetadataVersion: Int64? = nil,
            waitForTimeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flatSettings = flatSettings
            self.ignoreUnavailable = ignoreUnavailable
            self.local = local
            self.masterTimeout = masterTimeout
            self.waitForMetadataVersion = waitForMetadataVersion
            self.waitForTimeout = waitForTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.State.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMetricQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flatSettings: Bool?
        public var ignoreUnavailable: Bool?
        public var local: Bool?
        public var masterTimeout: String?
        public var waitForMetadataVersion: Int64?
        public var waitForTimeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flatSettings: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            waitForMetadataVersion: Int64? = nil,
            waitForTimeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flatSettings = flatSettings
            self.ignoreUnavailable = ignoreUnavailable
            self.local = local
            self.masterTimeout = masterTimeout
            self.waitForMetadataVersion = waitForMetadataVersion
            self.waitForTimeout = waitForTimeout
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.State.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMetricIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flatSettings: Bool?
        public var ignoreUnavailable: Bool?
        public var local: Bool?
        public var masterTimeout: String?
        public var waitForMetadataVersion: Int64?
        public var waitForTimeout: String?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flatSettings: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            waitForMetadataVersion: Int64? = nil,
            waitForTimeout: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flatSettings = flatSettings
            self.ignoreUnavailable = ignoreUnavailable
            self.local = local
            self.masterTimeout = masterTimeout
            self.waitForMetadataVersion = waitForMetadataVersion
            self.waitForTimeout = waitForTimeout
        }
    }
}
