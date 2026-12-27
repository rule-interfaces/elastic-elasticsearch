public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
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

extension ElasticElasticsearchContracts2.Enrich {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ElasticElasticsearchContracts2.Enrich.Stats.Request.GetQuery) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Enrich.Stats.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts2.Enrich.Stats: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Enrich.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_enrich/_stats"
        HTTP.Query.form(ElasticElasticsearchContracts2.Enrich.Stats.Request.GetQuery.self)
    }
}

extension ElasticElasticsearchContracts2.Enrich.Stats {
    public enum Request {}
}

extension ElasticElasticsearchContracts2.Enrich.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var masterTimeout: String?

        public init(masterTimeout: String? = nil) {
            self.masterTimeout = masterTimeout
        }
    }
}

extension ElasticElasticsearchContracts2.Enrich.Stats {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Enrich.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var coordinatorStats: [Elastic.Elasticsearch.EnrichStatsCoordinatorStats]
        public var executingPolicies: [Elastic.Elasticsearch.EnrichStatsExecutingPolicy]
        public var cacheStats: [Elastic.Elasticsearch.EnrichStatsCacheStats]?

        public init(
            coordinatorStats: [Elastic.Elasticsearch.EnrichStatsCoordinatorStats],
            executingPolicies: [Elastic.Elasticsearch.EnrichStatsExecutingPolicy],
            cacheStats: [Elastic.Elasticsearch.EnrichStatsCacheStats]? = nil
        ) {
            self.coordinatorStats = coordinatorStats
            self.executingPolicies = executingPolicies
            self.cacheStats = cacheStats
        }
    }
}
