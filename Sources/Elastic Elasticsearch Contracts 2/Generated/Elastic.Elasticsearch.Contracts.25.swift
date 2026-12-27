import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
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

extension ElasticElasticsearchContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2,
                _ request: ElasticElasticsearchContracts2.Count.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Count.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Count.Reply.CallAsFunctionQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery,
                _ request: ElasticElasticsearchContracts2.Count.RequestValues.GetIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Count.Reply.GetIndex
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery,
                _ request: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Count.Reply.CallAsFunctionIndex
        }
    }
}

extension ElasticElasticsearchContracts2.Count: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Count.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_count"
        HTTP.Query.form(ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Count.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Count.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_count"
        HTTP.Query.form(ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Count.GetIndex: HTTP.Operation {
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
        "_count"
        HTTP.Query.form(ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Count.RequestValues.GetIndex.self)
    }
}

extension ElasticElasticsearchContracts2.Count.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_count"
        HTTP.Query.form(ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndex.self)
    }
}

extension ElasticElasticsearchContracts2.Count {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Count.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var defaultOperator: ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2.DefaultOperator?
        public var df: String?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var lenient: Bool?
        public var minScore: Double?
        public var preference: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var stats: ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2.Stats?
        public var terminateAfter: Int64?
        public var q: String?

        public init(
            allowNoIndices: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2.DefaultOperator? = nil,
            df: String? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            lenient: Bool? = nil,
            minScore: Double? = nil,
            preference: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            stats: ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2.Stats? = nil,
            terminateAfter: Int64? = nil,
            q: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.defaultOperator = defaultOperator
            self.df = df
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.lenient = lenient
            self.minScore = minScore
            self.preference = preference
            self.routing = routing
            self.stats = stats
            self.terminateAfter = terminateAfter
            self.q = q
        }
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.query = query
        }
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var defaultOperator: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2.DefaultOperator?
        public var df: String?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var lenient: Bool?
        public var minScore: Double?
        public var preference: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var stats: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2.Stats?
        public var terminateAfter: Int64?
        public var q: String?

        public init(
            allowNoIndices: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2.DefaultOperator? = nil,
            df: String? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            lenient: Bool? = nil,
            minScore: Double? = nil,
            preference: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            stats: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2.Stats? = nil,
            terminateAfter: Int64? = nil,
            q: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.defaultOperator = defaultOperator
            self.df = df
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.lenient = lenient
            self.minScore = minScore
            self.preference = preference
            self.routing = routing
            self.stats = stats
            self.terminateAfter = terminateAfter
            self.q = q
        }
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.query = query
        }
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var defaultOperator: ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery.DefaultOperator?
        public var df: String?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var lenient: Bool?
        public var minScore: Double?
        public var preference: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var stats: ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery.Stats?
        public var terminateAfter: Int64?
        public var q: String?

        public init(
            allowNoIndices: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery.DefaultOperator? = nil,
            df: String? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            lenient: Bool? = nil,
            minScore: Double? = nil,
            preference: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            stats: ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery.Stats? = nil,
            terminateAfter: Int64? = nil,
            q: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.defaultOperator = defaultOperator
            self.df = df
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.lenient = lenient
            self.minScore = minScore
            self.preference = preference
            self.routing = routing
            self.stats = stats
            self.terminateAfter = terminateAfter
            self.q = q
        }
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.query = query
        }
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var defaultOperator: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery.DefaultOperator?
        public var df: String?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreThrottled: Bool?
        public var ignoreUnavailable: Bool?
        public var lenient: Bool?
        public var minScore: Double?
        public var preference: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var stats: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery.Stats?
        public var terminateAfter: Int64?
        public var q: String?

        public init(
            allowNoIndices: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery.DefaultOperator? = nil,
            df: String? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreThrottled: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            lenient: Bool? = nil,
            minScore: Double? = nil,
            preference: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
            stats: ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery.Stats? = nil,
            terminateAfter: Int64? = nil,
            q: String? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.defaultOperator = defaultOperator
            self.df = df
            self.expandWildcards = expandWildcards
            self.ignoreThrottled = ignoreThrottled
            self.ignoreUnavailable = ignoreUnavailable
            self.lenient = lenient
            self.minScore = minScore
            self.preference = preference
            self.routing = routing
            self.stats = stats
            self.terminateAfter = terminateAfter
            self.q = q
        }
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.query = query
        }
    }
}

extension ElasticElasticsearchContracts2.Count {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Count.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics

        public init(count: Int64, shards: Elastic.Elasticsearch.ShardStatistics) {
            self.count = count
            self.shards = shards
        }
    }
}

extension ElasticElasticsearchContracts2.Count.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics

        public init(count: Int64, shards: Elastic.Elasticsearch.ShardStatistics) {
            self.count = count
            self.shards = shards
        }
    }
}

extension ElasticElasticsearchContracts2.Count.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics

        public init(count: Int64, shards: Elastic.Elasticsearch.ShardStatistics) {
            self.count = count
            self.shards = shards
        }
    }
}

extension ElasticElasticsearchContracts2.Count.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics

        public init(count: Int64, shards: Elastic.Elasticsearch.ShardStatistics) {
            self.count = count
            self.shards = shards
        }
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2.Stats {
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

extension ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2 {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues.GetQuery2 {
    public indirect enum Stats: Hashable, Sendable, Form.Coded {
        case list([String])
        case text(String)
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2.Stats {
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

extension ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2 {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionQuery2 {
    public indirect enum Stats: Hashable, Sendable, Form.Coded {
        case list([String])
        case text(String)
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery.Stats {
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

extension ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues.GetIndexQuery {
    public indirect enum Stats: Hashable, Sendable, Form.Coded {
        case list([String])
        case text(String)
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery.Stats {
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

extension ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts2.Count.RequestValues.CallAsFunctionIndexQuery {
    public indirect enum Stats: Hashable, Sendable, Form.Coded {
        case list([String])
        case text(String)
    }
}
