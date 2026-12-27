public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.License {
    public struct StartBasic: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.License {
    public var startBasic: Elastic.Elasticsearch.Path.License.StartBasic { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.License.StartBasic {
    public func callAsFunction(
        acknowledge: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.StartBasic.Reply.CallAsFunction {
        try await self.contract.license.startBasic(
            ElasticElasticsearchContracts4.License.StartBasic.RequestValues.CallAsFunctionQuery(acknowledge: acknowledge, masterTimeout: masterTimeout, timeout: timeout)
        )
    }
}
