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
import JSON

extension ElasticElasticsearchContracts1.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ClusterHealthHealthResponseBody
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.ClusterHealthHealthResponseBody
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Health: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cluster.Health.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cluster/health"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.Health.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cluster/health"
        \.index
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.Health {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var level: ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery.Level?
        public var local: Bool?
        public var masterTimeout: String?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var waitForEvents: ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery.WaitForEvents?
        public var waitForNodes: Elastic.Elasticsearch.ClusterHealthWaitForNodesForm?
        public var waitForNoInitializingShards: Bool?
        public var waitForNoRelocatingShards: Bool?
        public var waitForStatus: ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery.WaitForStatus?

        public init(
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            level: ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery.Level? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            timeout: String? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
            waitForEvents: ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery.WaitForEvents? = nil,
            waitForNodes: Elastic.Elasticsearch.ClusterHealthWaitForNodesForm? = nil,
            waitForNoInitializingShards: Bool? = nil,
            waitForNoRelocatingShards: Bool? = nil,
            waitForStatus: ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery.WaitForStatus? = nil
        ) {
            self.expandWildcards = expandWildcards
            self.level = level
            self.local = local
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
            self.waitForEvents = waitForEvents
            self.waitForNodes = waitForNodes
            self.waitForNoInitializingShards = waitForNoInitializingShards
            self.waitForNoRelocatingShards = waitForNoRelocatingShards
            self.waitForStatus = waitForStatus
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var level: ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery.Level?
        public var local: Bool?
        public var masterTimeout: String?
        public var timeout: String?
        public var waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm?
        public var waitForEvents: ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery.WaitForEvents?
        public var waitForNodes: Elastic.Elasticsearch.ClusterHealthWaitForNodesForm?
        public var waitForNoInitializingShards: Bool?
        public var waitForNoRelocatingShards: Bool?
        public var waitForStatus: ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery.WaitForStatus?

        public init(
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            level: ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery.Level? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            timeout: String? = nil,
            waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
            waitForEvents: ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery.WaitForEvents? = nil,
            waitForNodes: Elastic.Elasticsearch.ClusterHealthWaitForNodesForm? = nil,
            waitForNoInitializingShards: Bool? = nil,
            waitForNoRelocatingShards: Bool? = nil,
            waitForStatus: ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery.WaitForStatus? = nil
        ) {
            self.expandWildcards = expandWildcards
            self.level = level
            self.local = local
            self.masterTimeout = masterTimeout
            self.timeout = timeout
            self.waitForActiveShards = waitForActiveShards
            self.waitForEvents = waitForEvents
            self.waitForNodes = waitForNodes
            self.waitForNoInitializingShards = waitForNoInitializingShards
            self.waitForNoRelocatingShards = waitForNoRelocatingShards
            self.waitForStatus = waitForStatus
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery.WaitForEvents {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery.WaitForStatus {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cluster
        case indices
        case shards
    }
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery {
    public enum WaitForEvents: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case urgent
        case high
        case normal
        case low
        case languid
    }
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request.GetQuery {
    public enum WaitForStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case green
        case green2 = "GREEN"
        case yellow
        case yellow2 = "YELLOW"
        case red
        case red2 = "RED"
        case unknown
        case unavailable
    }
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery.Level {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery.WaitForEvents {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery.WaitForStatus {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery {
    public enum Level: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cluster
        case indices
        case shards
    }
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery {
    public enum WaitForEvents: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case urgent
        case high
        case normal
        case low
        case languid
    }
}

extension ElasticElasticsearchContracts1.Cluster.Health.Request.GetIndexQuery {
    public enum WaitForStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case green
        case green2 = "GREEN"
        case yellow
        case yellow2 = "YELLOW"
        case red
        case red2 = "RED"
        case unknown
        case unavailable
    }
}
