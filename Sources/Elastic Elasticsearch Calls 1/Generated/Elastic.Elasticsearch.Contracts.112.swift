public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Query {
    public struct DataSource: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Query {
    public var dataSource: Elastic.Elasticsearch.Path.Query.DataSource { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Query.DataSource {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.DataSource.Reply.GetQuery {
        try await self.contract.query.dataSource.get(ElasticElasticsearchContracts2.Query.DataSource.Request.GetQuery(masterTimeout: masterTimeout))
    }
}
