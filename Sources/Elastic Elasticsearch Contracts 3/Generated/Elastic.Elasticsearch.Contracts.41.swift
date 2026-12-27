public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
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

extension ElasticElasticsearchContracts3.Resolve {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Index: Index.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Resolve.Index.Reply.Get
            func update(
                name: String,
                _ query: ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery,
                _ request: JSON
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Resolve.Index.Reply.Update
        }
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Resolve.Index.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_resolve/index"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_resolve/index"
        \.name
        HTTP.Query.form(ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var allowNoIndices: Bool?
        public var mode: ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode?

        public init(
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            allowNoIndices: Bool? = nil,
            mode: ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode? = nil
        ) {
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.allowNoIndices = allowNoIndices
            self.mode = mode
        }
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var allowNoIndices: Bool?
        public var mode: ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.Mode?

        public init(
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            allowNoIndices: Bool? = nil,
            mode: ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.Mode? = nil
        ) {
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.allowNoIndices = allowNoIndices
            self.mode = mode
        }
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.Resolve.Index.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var indices: [Elastic.Elasticsearch.IndicesResolveIndexResolveIndexItem]
        public var aliases: [Elastic.Elasticsearch.IndicesResolveIndexResolveIndexAliasItem]
        public var dataStreams: [Elastic.Elasticsearch.IndicesResolveIndexResolveIndexDataStreamsItem]
        public var skippedClusters: [String]?

        public init(
            indices: [Elastic.Elasticsearch.IndicesResolveIndexResolveIndexItem],
            aliases: [Elastic.Elasticsearch.IndicesResolveIndexResolveIndexAliasItem],
            dataStreams: [Elastic.Elasticsearch.IndicesResolveIndexResolveIndexDataStreamsItem],
            skippedClusters: [String]? = nil
        ) {
            self.indices = indices
            self.aliases = aliases
            self.dataStreams = dataStreams
            self.skippedClusters = skippedClusters
        }
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var indices: [Elastic.Elasticsearch.IndicesResolveIndexResolveIndexItem]
        public var aliases: [Elastic.Elasticsearch.IndicesResolveIndexResolveIndexAliasItem]
        public var dataStreams: [Elastic.Elasticsearch.IndicesResolveIndexResolveIndexDataStreamsItem]
        public var skippedClusters: [String]?

        public init(
            indices: [Elastic.Elasticsearch.IndicesResolveIndexResolveIndexItem],
            aliases: [Elastic.Elasticsearch.IndicesResolveIndexResolveIndexAliasItem],
            dataStreams: [Elastic.Elasticsearch.IndicesResolveIndexResolveIndexDataStreamsItem],
            skippedClusters: [String]? = nil
        ) {
            self.indices = indices
            self.aliases = aliases
            self.dataStreams = dataStreams
            self.skippedClusters = skippedClusters
        }
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode.Choice {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode.List {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode.Choice.fields, node) { return .choice(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
        case timeSeries = "time_series"
        case logsdb
        case lookup
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
        case timeSeries = "time_series"
        case logsdb
        case lookup
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery {
    public indirect enum Mode: Hashable, Sendable, Form.Coded {
        case choice(ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode.Choice)
        case list([ElasticElasticsearchContracts3.Resolve.Index.Request.GetQuery.Mode.List])
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.Mode.Choice {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.Mode.List {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.Mode {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.Mode.Choice.fields, node) { return .choice(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.Mode.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.Mode.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.Mode.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.Mode {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
        case timeSeries = "time_series"
        case logsdb
        case lookup
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.Mode {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
        case timeSeries = "time_series"
        case logsdb
        case lookup
    }
}

extension ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery {
    public indirect enum Mode: Hashable, Sendable, Form.Coded {
        case choice(ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.Mode.Choice)
        case list([ElasticElasticsearchContracts3.Resolve.Index.Request.UpdateQuery.Mode.List])
    }
}
