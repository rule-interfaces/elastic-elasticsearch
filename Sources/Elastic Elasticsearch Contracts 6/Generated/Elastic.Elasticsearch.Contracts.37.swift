public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElasticElasticsearchContracts6.Application {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var event: ElasticElasticsearchContracts6.Application.Analytics.Event { get }
            func get(name: String) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SearchApplicationAnalyticsCollection]
            func replace(name: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchApplicationPutBehavioralAnalyticsAnalyticsAcknowledgeResponseBase
            func delete(name: String) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase
            func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SearchApplicationAnalyticsCollection]
        }
    }
}

extension ElasticElasticsearchContracts6.Application.Analytics: HTTP.Interface {}

extension ElasticElasticsearchContracts6.Application.Analytics.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_application/analytics"
        \.name
    }
}

extension ElasticElasticsearchContracts6.Application.Analytics.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "_application/analytics"
        \.name
    }
}

extension ElasticElasticsearchContracts6.Application.Analytics.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "_application/analytics"
        \.name
    }
}

extension ElasticElasticsearchContracts6.Application.Analytics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_application/analytics"
    }
}
