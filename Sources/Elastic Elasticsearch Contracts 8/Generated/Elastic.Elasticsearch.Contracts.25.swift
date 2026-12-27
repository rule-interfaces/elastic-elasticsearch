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

extension ElasticElasticsearchContracts8.Watcher {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts8.Watcher.Stats.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Stats.Reply.GetQuery
            func get(
                metric: String,
                _ query: ElasticElasticsearchContracts8.Watcher.Stats.Request.GetMetricQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Watcher.Stats.Reply.GetMetric
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts8.Watcher.Stats.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_watcher/stats"
        HTTP.Query.form(ElasticElasticsearchContracts8.Watcher.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Stats.GetMetric: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_watcher/stats"
        \.metric
        HTTP.Query.form(ElasticElasticsearchContracts8.Watcher.Stats.Request.GetMetricQuery.self)
    }
}

extension ElasticElasticsearchContracts8.Watcher.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts8.Watcher.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var emitStacktraces: Bool?
        public var metric: ElasticElasticsearchContracts8.Watcher.Stats.Request.GetQuery.Metric?

        public init(emitStacktraces: Bool? = nil, metric: ElasticElasticsearchContracts8.Watcher.Stats.Request.GetQuery.Metric? = nil) {
            self.emitStacktraces = emitStacktraces
            self.metric = metric
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetMetricQuery: Hashable, Sendable, Form.Coded {
        public var emitStacktraces: Bool?
        public var metric: ElasticElasticsearchContracts8.Watcher.Stats.Request.GetMetricQuery.Metric?

        public init(emitStacktraces: Bool? = nil, metric: ElasticElasticsearchContracts8.Watcher.Stats.Request.GetMetricQuery.Metric? = nil) {
            self.emitStacktraces = emitStacktraces
            self.metric = metric
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts8.Watcher.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        @Named("_nodes")
        public var nodes: Elastic.Elasticsearch.NodeStatistics
        public var clusterName: String
        public var manuallyStopped: Bool
        public var stats: [Elastic.Elasticsearch.WatcherStatsWatcherNodeStats]

        public init(nodes: Elastic.Elasticsearch.NodeStatistics, clusterName: String, manuallyStopped: Bool, stats: [Elastic.Elasticsearch.WatcherStatsWatcherNodeStats]) {
            self.nodes = nodes
            self.clusterName = clusterName
            self.manuallyStopped = manuallyStopped
            self.stats = stats
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMetric: Hashable, Sendable, JSON.Coded {
        @Named("_nodes")
        public var nodes: Elastic.Elasticsearch.NodeStatistics
        public var clusterName: String
        public var manuallyStopped: Bool
        public var stats: [Elastic.Elasticsearch.WatcherStatsWatcherNodeStats]

        public init(nodes: Elastic.Elasticsearch.NodeStatistics, clusterName: String, manuallyStopped: Bool, stats: [Elastic.Elasticsearch.WatcherStatsWatcherNodeStats]) {
            self.nodes = nodes
            self.clusterName = clusterName
            self.manuallyStopped = manuallyStopped
            self.stats = stats
        }
    }
}

extension ElasticElasticsearchContracts8.Watcher.Stats.Request.GetQuery.Metric {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .choice(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try String.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts8.Watcher.Stats.Request.GetQuery {
    public indirect enum Metric: Hashable, Sendable, Form.Coded {
        case choice(String)
        case list([String])
    }
}

extension ElasticElasticsearchContracts8.Watcher.Stats.Request.GetMetricQuery.Metric {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(String.fields, node) { return .choice(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(String.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try String.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts8.Watcher.Stats.Request.GetMetricQuery {
    public indirect enum Metric: Hashable, Sendable, Form.Coded {
        case choice(String)
        case list([String])
    }
}
