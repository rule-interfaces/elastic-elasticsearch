import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ilm {
    public struct Stop: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ilm {
    public var stop: Elastic.Elasticsearch.Path.Ilm.Stop { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ilm.Stop {
    public func callAsFunction(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ilm.stop(ElasticElasticsearchContracts2.Ilm.Stop.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
