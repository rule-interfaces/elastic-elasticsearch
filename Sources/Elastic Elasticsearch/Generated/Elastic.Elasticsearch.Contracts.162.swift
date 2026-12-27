public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Transform {
    public struct SetUpgradeMode: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Transform {
    public var setUpgradeMode: Elastic.Elasticsearch.Path.Transform.SetUpgradeMode { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Transform.SetUpgradeMode {
    public func callAsFunction(enabled: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.transform.setUpgradeMode(ElasticElasticsearchContracts8.Transform.SetUpgradeMode.RequestValues.CallAsFunctionQuery(enabled: enabled, timeout: timeout))
    }
}
