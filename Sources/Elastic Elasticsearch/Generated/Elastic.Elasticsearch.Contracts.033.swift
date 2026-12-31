public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.Application {
    public struct Analytics: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Application {
    public var analytics: Elastic.Elasticsearch.Path.Application.Analytics { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Application.Analytics {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SearchApplicationAnalyticsCollection] { try await self.contract.application.analytics.get() }
}
