public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Migration.Index {
    public struct Status: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Migration.Index {
    public var status: Elastic.Elasticsearch.Path.Migration.Index.Status { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Migration.Index.Status {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Migration.Reindex.Status.Reply.Get {
        try await self.contract.migration.reindex.status.get(index: self.index)
    }
}
