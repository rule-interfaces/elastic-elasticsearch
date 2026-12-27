public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Application {
    public struct SearchApplication: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Application {
    public var searchApplication: Elastic.Elasticsearch.Path.Application.SearchApplication { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Application.SearchApplication {
    public func get(
        q: String? = nil,
        from: Int64? = nil,
        size: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.Application.SearchApplication.Reply.GetQuery {
        try await self.contract.application.searchApplication.get(ElasticElasticsearchContracts6.Application.SearchApplication.Request.GetQuery(q: q, from: from, size: size))
    }
}
