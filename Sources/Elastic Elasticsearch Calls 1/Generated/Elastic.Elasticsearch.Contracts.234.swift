public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.License {
    public struct TrialStatus: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.License {
    public var trialStatus: Elastic.Elasticsearch.Path.License.TrialStatus { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.License.TrialStatus {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.TrialStatus.Reply.Get { try await self.contract.license.trialStatus.get() }
}
