public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.License {
    public struct StartTrial: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.License {
    public var startTrial: Elastic.Elasticsearch.Path.License.StartTrial { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.License.StartTrial {
    public func callAsFunction(
        acknowledge: Bool? = nil,
        type: String? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.StartTrial.Reply.CallAsFunction {
        try await self.contract.license.startTrial(
            ElasticElasticsearchContracts4.License.StartTrial.RequestValues.CallAsFunctionQuery(acknowledge: acknowledge, type: type, masterTimeout: masterTimeout)
        )
    }
}
