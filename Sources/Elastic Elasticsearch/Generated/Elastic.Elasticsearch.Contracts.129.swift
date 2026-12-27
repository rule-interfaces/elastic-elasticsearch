public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Slm {
    public struct ExecuteRetention: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Slm {
    public var executeRetention: Elastic.Elasticsearch.Path.Slm.ExecuteRetention { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Slm.ExecuteRetention {
    public func callAsFunction(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.slm.executeRetention(ElasticElasticsearchContracts7.Slm.ExecuteRetention.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
