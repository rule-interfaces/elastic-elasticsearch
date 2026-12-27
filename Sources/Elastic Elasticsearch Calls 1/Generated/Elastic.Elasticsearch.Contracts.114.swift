public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Query {
    public struct Dataset: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Query {
    public var dataset: Elastic.Elasticsearch.Path.Query.Dataset { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Query.Dataset {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.Dataset.Reply.GetQuery {
        try await self.contract.query.dataset.get(ElasticElasticsearchContracts2.Query.Dataset.Request.GetQuery(masterTimeout: masterTimeout))
    }
}
