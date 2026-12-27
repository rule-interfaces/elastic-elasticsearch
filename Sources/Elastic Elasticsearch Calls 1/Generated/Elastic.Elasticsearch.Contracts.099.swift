import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Encryption {
    public struct Reset: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Encryption {
    public var reset: Elastic.Elasticsearch.Path.Encryption.Reset { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Encryption.Reset {
    public func callAsFunction(
        acceptDataLoss: Bool,
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.encryption.reset(
            ElasticElasticsearchContracts2.Encryption.Reset.RequestValues.CallAsFunctionQuery(acceptDataLoss: acceptDataLoss, masterTimeout: masterTimeout, timeout: timeout)
        )
    }
}
