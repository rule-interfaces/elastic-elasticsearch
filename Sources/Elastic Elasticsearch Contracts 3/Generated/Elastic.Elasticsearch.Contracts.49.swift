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

extension ElasticElasticsearchContracts3.Validate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetQuery2,
                _ request: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Validate.Query.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionQuery2,
                _ request: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Validate.Query.Reply.CallAsFunctionQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetIndexQuery,
                _ request: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Validate.Query.Reply.GetIndex
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionIndexQuery,
                _ request: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionIndex
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Validate.Query.Reply.CallAsFunctionIndex
        }
    }
}

extension ElasticElasticsearchContracts3.Validate.Query: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Validate.Query.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_validate/query"
        HTTP.Query.form(ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_validate/query"
        HTTP.Query.form(ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionQuery2.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_validate/query"
        HTTP.Query.form(ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetIndex.self)
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}")
        \.index
        "_validate/query"
        HTTP.Query.form(ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionIndexQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionIndex.self)
    }
}

extension ElasticElasticsearchContracts3.Validate.Query {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery2: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var allShards: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var defaultOperator: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetQuery2.DefaultOperator?
        public var df: String?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreUnavailable: Bool?
        public var lenient: Bool?
        public var rewrite: Bool?
        public var q: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?

        public init(
            allowNoIndices: Bool? = nil,
            allShards: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetQuery2.DefaultOperator? = nil,
            df: String? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            lenient: Bool? = nil,
            rewrite: Bool? = nil,
            q: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.allShards = allShards
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.defaultOperator = defaultOperator
            self.df = df
            self.expandWildcards = expandWildcards
            self.explain = explain
            self.ignoreUnavailable = ignoreUnavailable
            self.lenient = lenient
            self.rewrite = rewrite
            self.q = q
            self.routing = routing
        }
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.query = query
        }
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery2: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var allShards: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var defaultOperator: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionQuery2.DefaultOperator?
        public var df: String?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreUnavailable: Bool?
        public var lenient: Bool?
        public var rewrite: Bool?
        public var q: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?

        public init(
            allowNoIndices: Bool? = nil,
            allShards: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionQuery2.DefaultOperator? = nil,
            df: String? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            lenient: Bool? = nil,
            rewrite: Bool? = nil,
            q: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.allShards = allShards
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.defaultOperator = defaultOperator
            self.df = df
            self.expandWildcards = expandWildcards
            self.explain = explain
            self.ignoreUnavailable = ignoreUnavailable
            self.lenient = lenient
            self.rewrite = rewrite
            self.q = q
            self.routing = routing
        }
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.query = query
        }
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var allShards: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var defaultOperator: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetIndexQuery.DefaultOperator?
        public var df: String?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreUnavailable: Bool?
        public var lenient: Bool?
        public var rewrite: Bool?
        public var q: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?

        public init(
            allowNoIndices: Bool? = nil,
            allShards: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetIndexQuery.DefaultOperator? = nil,
            df: String? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            lenient: Bool? = nil,
            rewrite: Bool? = nil,
            q: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.allShards = allShards
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.defaultOperator = defaultOperator
            self.df = df
            self.expandWildcards = expandWildcards
            self.explain = explain
            self.ignoreUnavailable = ignoreUnavailable
            self.lenient = lenient
            self.rewrite = rewrite
            self.q = q
            self.routing = routing
        }
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.query = query
        }
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var allShards: Bool?
        public var analyzer: String?
        public var analyzeWildcard: Bool?
        public var defaultOperator: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionIndexQuery.DefaultOperator?
        public var df: String?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var explain: Bool?
        public var ignoreUnavailable: Bool?
        public var lenient: Bool?
        public var rewrite: Bool?
        public var q: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?

        public init(
            allowNoIndices: Bool? = nil,
            allShards: Bool? = nil,
            analyzer: String? = nil,
            analyzeWildcard: Bool? = nil,
            defaultOperator: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionIndexQuery.DefaultOperator? = nil,
            df: String? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            explain: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            lenient: Bool? = nil,
            rewrite: Bool? = nil,
            q: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.allShards = allShards
            self.analyzer = analyzer
            self.analyzeWildcard = analyzeWildcard
            self.defaultOperator = defaultOperator
            self.df = df
            self.expandWildcards = expandWildcards
            self.explain = explain
            self.ignoreUnavailable = ignoreUnavailable
            self.lenient = lenient
            self.rewrite = rewrite
            self.q = q
            self.routing = routing
        }
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil) {
            self.query = query
        }
    }
}

extension ElasticElasticsearchContracts3.Validate.Query {
    public enum Reply {}
}

extension ElasticElasticsearchContracts3.Validate.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var explanations: [Elastic.Elasticsearch.IndicesValidateQueryIndicesValidationExplanation]?
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics?
        public var error: String?

        public init(
            valid: Bool,
            explanations: [Elastic.Elasticsearch.IndicesValidateQueryIndicesValidationExplanation]? = nil,
            shards: Elastic.Elasticsearch.ShardStatistics? = nil,
            error: String? = nil
        ) {
            self.valid = valid
            self.explanations = explanations
            self.shards = shards
            self.error = error
        }
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var explanations: [Elastic.Elasticsearch.IndicesValidateQueryIndicesValidationExplanation]?
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics?
        public var error: String?

        public init(
            valid: Bool,
            explanations: [Elastic.Elasticsearch.IndicesValidateQueryIndicesValidationExplanation]? = nil,
            shards: Elastic.Elasticsearch.ShardStatistics? = nil,
            error: String? = nil
        ) {
            self.valid = valid
            self.explanations = explanations
            self.shards = shards
            self.error = error
        }
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var explanations: [Elastic.Elasticsearch.IndicesValidateQueryIndicesValidationExplanation]?
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics?
        public var error: String?

        public init(
            valid: Bool,
            explanations: [Elastic.Elasticsearch.IndicesValidateQueryIndicesValidationExplanation]? = nil,
            shards: Elastic.Elasticsearch.ShardStatistics? = nil,
            error: String? = nil
        ) {
            self.valid = valid
            self.explanations = explanations
            self.shards = shards
            self.error = error
        }
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var explanations: [Elastic.Elasticsearch.IndicesValidateQueryIndicesValidationExplanation]?
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics?
        public var error: String?

        public init(
            valid: Bool,
            explanations: [Elastic.Elasticsearch.IndicesValidateQueryIndicesValidationExplanation]? = nil,
            shards: Elastic.Elasticsearch.ShardStatistics? = nil,
            error: String? = nil
        ) {
            self.valid = valid
            self.explanations = explanations
            self.shards = shards
            self.error = error
        }
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetQuery2.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetQuery2 {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionQuery2.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionQuery2 {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetIndexQuery.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetIndexQuery {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionIndexQuery.DefaultOperator {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionIndexQuery {
    public enum DefaultOperator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case and
        case and2 = "AND"
        case or
        case or2 = "OR"
    }
}
