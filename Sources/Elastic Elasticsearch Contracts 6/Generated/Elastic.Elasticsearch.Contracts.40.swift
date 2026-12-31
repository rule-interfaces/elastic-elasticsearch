public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6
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

extension ElasticElasticsearchContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SearchShards: SearchShards.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ElasticElasticsearchContracts6.SearchShards.RequestValues.GetQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchShards.Reply.GetQuery
            func callAsFunction(
                _ query: ElasticElasticsearchContracts6.SearchShards.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchShards.Reply.CallAsFunctionQuery
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts6.SearchShards.RequestValues.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchShards.Reply.GetIndex
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts6.SearchShards.RequestValues.CallAsFunctionIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.SearchShards.Reply.CallAsFunctionIndex
        }
    }
}

extension ElasticElasticsearchContracts6.SearchShards: HTTP.Interface {}

extension ElasticElasticsearchContracts6.SearchShards.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_search_shards"
        HTTP.Query.form(ElasticElasticsearchContracts6.SearchShards.RequestValues.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts6.SearchShards.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_search_shards"
        HTTP.Query.form(ElasticElasticsearchContracts6.SearchShards.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts6.SearchShards.GetIndex: HTTP.Operation {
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
        "_search_shards"
        HTTP.Query.form(ElasticElasticsearchContracts6.SearchShards.RequestValues.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts6.SearchShards.Index: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_component_template/{}", "_dangling/{}", "_index_template/{}", "_inference/{}", "_scripts/{}", "_snapshot/{}", "_template/{}")
        \.index
        "_search_shards"
        HTTP.Query.form(ElasticElasticsearchContracts6.SearchShards.RequestValues.CallAsFunctionIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts6.SearchShards {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts6.SearchShards.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var local: Bool?
        public var masterTimeout: String?
        public var preference: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            preference: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.local = local
            self.masterTimeout = masterTimeout
            self.preference = preference
            self.routing = routing
        }
    }
}

extension ElasticElasticsearchContracts6.SearchShards.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var local: Bool?
        public var masterTimeout: String?
        public var preference: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            preference: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.local = local
            self.masterTimeout = masterTimeout
            self.preference = preference
            self.routing = routing
        }
    }
}

extension ElasticElasticsearchContracts6.SearchShards.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var local: Bool?
        public var masterTimeout: String?
        public var preference: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            preference: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.local = local
            self.masterTimeout = masterTimeout
            self.preference = preference
            self.routing = routing
        }
    }
}

extension ElasticElasticsearchContracts6.SearchShards.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionIndexQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var ignoreUnavailable: Bool?
        public var local: Bool?
        public var masterTimeout: String?
        public var preference: String?
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            ignoreUnavailable: Bool? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            preference: String? = nil,
            routing: Elastic.Elasticsearch.TypesRoutingForm? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.ignoreUnavailable = ignoreUnavailable
            self.local = local
            self.masterTimeout = masterTimeout
            self.preference = preference
            self.routing = routing
        }
    }
}

extension ElasticElasticsearchContracts6.SearchShards {
    public enum Reply {}
}

extension ElasticElasticsearchContracts6.SearchShards.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var nodes: [String: Elastic.Elasticsearch.SearchShardsSearchShardsNodeAttributes]
        public var shards: [[Elastic.Elasticsearch.NodeShard]]
        public var indices: [String: Elastic.Elasticsearch.SearchShardsShardStoreIndex]

        public init(
            nodes: [String: Elastic.Elasticsearch.SearchShardsSearchShardsNodeAttributes],
            shards: [[Elastic.Elasticsearch.NodeShard]],
            indices: [String: Elastic.Elasticsearch.SearchShardsShardStoreIndex]
        ) {
            self.nodes = nodes
            self.shards = shards
            self.indices = indices
        }
    }
}

extension ElasticElasticsearchContracts6.SearchShards.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionQuery: Hashable, Sendable, JSON.Coded {
        public var nodes: [String: Elastic.Elasticsearch.SearchShardsSearchShardsNodeAttributes]
        public var shards: [[Elastic.Elasticsearch.NodeShard]]
        public var indices: [String: Elastic.Elasticsearch.SearchShardsShardStoreIndex]

        public init(
            nodes: [String: Elastic.Elasticsearch.SearchShardsSearchShardsNodeAttributes],
            shards: [[Elastic.Elasticsearch.NodeShard]],
            indices: [String: Elastic.Elasticsearch.SearchShardsShardStoreIndex]
        ) {
            self.nodes = nodes
            self.shards = shards
            self.indices = indices
        }
    }
}

extension ElasticElasticsearchContracts6.SearchShards.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var nodes: [String: Elastic.Elasticsearch.SearchShardsSearchShardsNodeAttributes]
        public var shards: [[Elastic.Elasticsearch.NodeShard]]
        public var indices: [String: Elastic.Elasticsearch.SearchShardsShardStoreIndex]

        public init(
            nodes: [String: Elastic.Elasticsearch.SearchShardsSearchShardsNodeAttributes],
            shards: [[Elastic.Elasticsearch.NodeShard]],
            indices: [String: Elastic.Elasticsearch.SearchShardsShardStoreIndex]
        ) {
            self.nodes = nodes
            self.shards = shards
            self.indices = indices
        }
    }
}

extension ElasticElasticsearchContracts6.SearchShards.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunctionIndex: Hashable, Sendable, JSON.Coded {
        public var nodes: [String: Elastic.Elasticsearch.SearchShardsSearchShardsNodeAttributes]
        public var shards: [[Elastic.Elasticsearch.NodeShard]]
        public var indices: [String: Elastic.Elasticsearch.SearchShardsShardStoreIndex]

        public init(
            nodes: [String: Elastic.Elasticsearch.SearchShardsSearchShardsNodeAttributes],
            shards: [[Elastic.Elasticsearch.NodeShard]],
            indices: [String: Elastic.Elasticsearch.SearchShardsShardStoreIndex]
        ) {
            self.nodes = nodes
            self.shards = shards
            self.indices = indices
        }
    }
}
