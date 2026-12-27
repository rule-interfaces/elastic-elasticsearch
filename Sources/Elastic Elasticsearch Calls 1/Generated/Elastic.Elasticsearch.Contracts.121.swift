public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Features {
    public struct Reset: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Features {
    public var reset: Elastic.Elasticsearch.Path.Features.Reset { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Features.Reset {
    public func callAsFunction(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Features.Reset.Reply.CallAsFunction {
        try await self.contract.features.reset(ElasticElasticsearchContracts2.Features.Reset.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout))
    }
}
