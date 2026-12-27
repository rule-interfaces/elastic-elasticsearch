public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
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

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShardStores: ShardStores.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts3.ShardStores.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.ShardStores.Reply.GetQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.ShardStores.Reply.GetIndex
        }
    }
}

extension ElasticElasticsearchContracts3.ShardStores: HTTP.Interface {}

extension ElasticElasticsearchContracts3.ShardStores.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_shard_stores"
        HTTP.Query.form(ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.ShardStores.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "_alias/{}",
            "_async_search/{}",
            "_component_template/{}",
            "_connector/{}",
            "_data_stream/{}",
            "_health_report/{}",
            "_index_template/{}",
            "_inference/{}",
            "_info/{}",
            "_nodes/{}",
            "_query_rules/{}",
            "_reindex/{}",
            "_scripts/{}",
            "_settings/{}",
            "_snapshot/{}",
            "_stats/{}",
            "_synonyms/{}",
            "_tasks/{}",
            "_template/{}",
            "_transform/{}"
        )
        \.index
        "_shard_stores"
        HTTP.Query.form(ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts3.ShardStores {
    public enum Request {}
}

extension ElasticElasticsearchContracts3.ShardStores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var status: ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            status: ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.status = status
        }
    }
}

extension ElasticElasticsearchContracts3.ShardStores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var status: ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            status: ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.status = status
        }
    }
}

extension ElasticElasticsearchContracts3.ShardStores {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.ShardStores.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var indices: [String: Elastic.Elasticsearch.IndicesShardStoresIndicesShardStores]

        public init(indices: [String: Elastic.Elasticsearch.IndicesShardStoresIndicesShardStores]) {
            self.indices = indices
        }
    }
}

extension ElasticElasticsearchContracts3.ShardStores.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var indices: [String: Elastic.Elasticsearch.IndicesShardStoresIndicesShardStores]

        public init(indices: [String: Elastic.Elasticsearch.IndicesShardStoresIndicesShardStores]) {
            self.indices = indices
        }
    }
}

extension ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status.Choice {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status.List {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status.Choice.fields, node) { return .choice(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case green
        case yellow
        case red
        case all
    }
}

extension ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case green
        case yellow
        case red
        case all
    }
}

extension ElasticElasticsearchContracts3.ShardStores.Request.GetQuery {
    public indirect enum Status: Hashable, Sendable, Form.Coded {
        case choice(ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status.Choice)
        case list([ElasticElasticsearchContracts3.ShardStores.Request.GetQuery.Status.List])
    }
}

extension ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status.Choice {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status.List {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status {
    public static var fields: Elastic.Elasticsearch.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Elastic.Elasticsearch.read(ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status.Choice.fields, node) { return .choice(value) }
                if let value = Elastic.Elasticsearch.read(Form.Repeated(ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status.List.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status.Choice.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status.List.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case green
        case yellow
        case red
        case all
    }
}

extension ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status {
    public enum List: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case green
        case yellow
        case red
        case all
    }
}

extension ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery {
    public indirect enum Status: Hashable, Sendable, Form.Coded {
        case choice(ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status.Choice)
        case list([ElasticElasticsearchContracts3.ShardStores.Request.GetIndexQuery.Status.List])
    }
}
