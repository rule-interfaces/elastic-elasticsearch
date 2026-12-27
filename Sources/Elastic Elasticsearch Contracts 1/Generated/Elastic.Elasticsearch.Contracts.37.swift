public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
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

extension ElasticElasticsearchContracts1.Ccr {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts1.Ccr.Stats.Request.GetIndexQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.Stats.Reply.GetIndex
            func get(_ query: ElasticElasticsearchContracts1.Ccr.Stats.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.Stats.Reply.GetQuery
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Ccr.Stats.GetIndex: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/stats", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_ccr/stats"
        HTTP.Query.form(ElasticElasticsearchContracts1.Ccr.Stats.Request.GetIndexQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Ccr.Stats.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_ccr/stats"
        HTTP.Query.form(ElasticElasticsearchContracts1.Ccr.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Ccr.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Ccr.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIndexQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.Stats.Request {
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

extension ElasticElasticsearchContracts1.Ccr.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Ccr.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIndex: Hashable, Sendable, JSON.Coded {
        public var indices: [Elastic.Elasticsearch.CcrFollowIndexStats]

        public init(indices: [Elastic.Elasticsearch.CcrFollowIndexStats]) {
            self.indices = indices
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var autoFollowStats: Elastic.Elasticsearch.CcrStatsAutoFollowStats
        public var followStats: Elastic.Elasticsearch.CcrStatsFollowStats

        public init(autoFollowStats: Elastic.Elasticsearch.CcrStatsAutoFollowStats, followStats: Elastic.Elasticsearch.CcrStatsFollowStats) {
            self.autoFollowStats = autoFollowStats
            self.followStats = followStats
        }
    }
}
