import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ilm {
    public struct Start: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ilm {
    public var start: Elastic.Elasticsearch.Path.Ilm.Start { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ilm.Start {
    public func callAsFunction(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ilm.start(ElasticElasticsearchContracts2.Ilm.Start.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
