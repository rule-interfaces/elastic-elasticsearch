import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts5.Ml.Memory {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts5.Ml.Memory.Stats.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Memory.Stats.Reply.GetQuery
            func get(
                nodeId: String,
                _ query: ElasticElasticsearchContracts5.Ml.Memory.Stats.Request.GetNodeIdQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Memory.Stats.Reply.GetNodeId
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Memory.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.Memory.Stats.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/memory/_stats"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Memory.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Memory.Stats.GetNodeId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ml/memory"
        \.nodeId
        "_stats"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.Memory.Stats.Request.GetNodeIdQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.Memory.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts5.Ml.Memory.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Memory.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNodeIdQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?
        public var timeout: String?

        public init(masterTimeout: String? = nil, timeout: String? = nil) {
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Memory.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.Memory.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        @Named("_nodes")
        public var nodes2: Elastic.Elasticsearch.NodeStatistics
        public var clusterName: String
        public var nodes: [String: Elastic.Elasticsearch.MlGetMemoryStatsMemory]

        public init(nodes2: Elastic.Elasticsearch.NodeStatistics, clusterName: String, nodes: [String: Elastic.Elasticsearch.MlGetMemoryStatsMemory]) {
            self.nodes2 = nodes2
            self.clusterName = clusterName
            self.nodes = nodes
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.Memory.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetNodeId: Hashable, Sendable, JSON.Coded {
        @Named("_nodes")
        public var nodes2: Elastic.Elasticsearch.NodeStatistics
        public var clusterName: String
        public var nodes: [String: Elastic.Elasticsearch.MlGetMemoryStatsMemory]

        public init(nodes2: Elastic.Elasticsearch.NodeStatistics, clusterName: String, nodes: [String: Elastic.Elasticsearch.MlGetMemoryStatsMemory]) {
            self.nodes2 = nodes2
            self.clusterName = clusterName
            self.nodes = nodes
        }
    }
}
