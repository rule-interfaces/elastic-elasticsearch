public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Features: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var features: Elastic.Elasticsearch.Path.Features { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Features {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Features.Reply.Get {
        try await self.contract.features.get(ElasticElasticsearchContracts2.Features.Request.GetQuery(masterTimeout: masterTimeout))
    }
}
