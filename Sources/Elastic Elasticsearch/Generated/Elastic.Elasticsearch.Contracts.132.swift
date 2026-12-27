public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Slm {
    public struct Start: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Slm {
    public var start: Elastic.Elasticsearch.Path.Slm.Start { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Slm.Start {
    public func callAsFunction(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.slm.start(ElasticElasticsearchContracts7.Slm.Start.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
