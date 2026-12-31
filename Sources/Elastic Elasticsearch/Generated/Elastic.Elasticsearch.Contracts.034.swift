public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.Application.Analytics {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Application.Analytics {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Application.Analytics.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Application.Analytics.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SearchApplicationAnalyticsCollection] {
        try await self.contract.application.analytics.get(name: self.name)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SearchApplicationPutBehavioralAnalyticsAnalyticsAcknowledgeResponseBase {
        try await self.contract.application.analytics.replace(name: self.name)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase { try await self.contract.application.analytics.delete(name: self.name) }
}
