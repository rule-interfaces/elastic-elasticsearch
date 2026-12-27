import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ml {
    public struct SetUpgradeMode: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public var setUpgradeMode: Elastic.Elasticsearch.Path.Ml.SetUpgradeMode { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.SetUpgradeMode {
    public func callAsFunction(enabled: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.setUpgradeMode(ElasticElasticsearchContracts5.Ml.SetUpgradeMode.RequestValues.CallAsFunctionQuery(enabled: enabled, timeout: timeout))
    }
}
