public import Elastic_Elasticsearch_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension ElasticElasticsearchContracts6.Nodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HotThreads: HotThreads.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> String
            func get(nodeId: String, _ query: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetNodeIdQuery) async throws(Elastic.Elasticsearch.Failure) -> String
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.HotThreads: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Nodes.HotThreads.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_nodes/hot_threads"
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Elastic.Elasticsearch.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Elastic.Elasticsearch.Failure.refusal)
    }
}

extension ElasticElasticsearchContracts6.Nodes.HotThreads.GetNodeId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_nodes/stats/{}", "_nodes/usage/{}")
        "_nodes"
        \.nodeId
        "hot_threads"
        HTTP.Query.form(ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetNodeIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Elastic.Elasticsearch.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Elastic.Elasticsearch.Failure.refusal)
    }
}

extension ElasticElasticsearchContracts6.Nodes.HotThreads {
    public enum Request {}
}

extension ElasticElasticsearchContracts6.Nodes.HotThreads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ignoreIdleThreads: Bool?
        public var interval: String?
        public var snapshots: Int64?
        public var threads: Int64?
        public var timeout: String?
        public var type: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetQuery.TypeValue?
        public var sort: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetQuery.Sort?

        public init(
            ignoreIdleThreads: Bool? = nil,
            interval: String? = nil,
            snapshots: Int64? = nil,
            threads: Int64? = nil,
            timeout: String? = nil,
            type: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetQuery.TypeValue? = nil,
            sort: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetQuery.Sort? = nil
        ) {
            self.ignoreIdleThreads = ignoreIdleThreads
            self.interval = interval
            self.snapshots = snapshots
            self.threads = threads
            self.timeout = timeout
            self.type = type
            self.sort = sort
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.HotThreads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNodeIdQuery: Hashable, Sendable, Form.Coded {
        public var ignoreIdleThreads: Bool?
        public var interval: String?
        public var snapshots: Int64?
        public var threads: Int64?
        public var timeout: String?
        public var type: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetNodeIdQuery.TypeValue?
        public var sort: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetNodeIdQuery.Sort?

        public init(
            ignoreIdleThreads: Bool? = nil,
            interval: String? = nil,
            snapshots: Int64? = nil,
            threads: Int64? = nil,
            timeout: String? = nil,
            type: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetNodeIdQuery.TypeValue? = nil,
            sort: ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetNodeIdQuery.Sort? = nil
        ) {
            self.ignoreIdleThreads = ignoreIdleThreads
            self.interval = interval
            self.snapshots = snapshots
            self.threads = threads
            self.timeout = timeout
            self.type = type
            self.sort = sort
        }
    }
}

extension ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetQuery.TypeValue {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetQuery.Sort {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cpu
        case wait
        case block
        case gpu
        case mem
    }
}

extension ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case total
        case cpu
    }
}

extension ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetNodeIdQuery.TypeValue {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetNodeIdQuery.Sort {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetNodeIdQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cpu
        case wait
        case block
        case gpu
        case mem
    }
}

extension ElasticElasticsearchContracts6.Nodes.HotThreads.Request.GetNodeIdQuery {
    public enum Sort: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case total
        case cpu
    }
}
