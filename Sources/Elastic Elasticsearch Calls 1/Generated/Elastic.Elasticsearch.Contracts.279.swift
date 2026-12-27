public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml {
    public struct Filters: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public var filters: Elastic.Elasticsearch.Path.Ml.Filters { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.Filters {
    public func get(from: Int64? = nil, size: Int64? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Filters.Reply.GetQuery {
        try await self.contract.ml.filters.get(ElasticElasticsearchContracts5.Ml.Filters.Request.GetQuery(from: from, size: size))
    }
}
