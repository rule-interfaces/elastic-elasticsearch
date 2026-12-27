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

extension ElasticElasticsearchContracts1.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reroute: Reroute.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Cluster.Reroute.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Reroute: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cluster.Reroute.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_cluster/reroute"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts1.Cluster.Reroute {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?
        public var explain: Bool?
        public var metric: ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues.CallAsFunctionQuery.Metric?
        public var retryFailed: Bool?
        public var masterTimeout: String?
        public var timeout: String?

        public init(
            dryRun: Bool? = nil,
            explain: Bool? = nil,
            metric: ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues.CallAsFunctionQuery.Metric? = nil,
            retryFailed: Bool? = nil,
            masterTimeout: String? = nil,
            timeout: String? = nil
        ) {
            self.dryRun = dryRun
            self.explain = explain
            self.metric = metric
            self.retryFailed = retryFailed
            self.masterTimeout = masterTimeout
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var commands: [Elastic.Elasticsearch.ClusterRerouteCommand]?

        public init(commands: [Elastic.Elasticsearch.ClusterRerouteCommand]? = nil) {
            self.commands = commands
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Reroute {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Cluster.Reroute.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var acknowledged: Bool
        public var explanations: [Elastic.Elasticsearch.ClusterRerouteRerouteExplanation]?
        public var state: JSON?

        public init(acknowledged: Bool, explanations: [Elastic.Elasticsearch.ClusterRerouteRerouteExplanation]? = nil, state: JSON? = nil) {
            self.acknowledged = acknowledged
            self.explanations = explanations
            self.state = state
        }
    }
}

extension ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues.CallAsFunctionQuery.Metric {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts1.Cluster.Reroute.RequestValues.CallAsFunctionQuery {
    public indirect enum Metric: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}
