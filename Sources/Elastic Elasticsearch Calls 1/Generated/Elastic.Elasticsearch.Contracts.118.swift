public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Query {
    public struct Queries: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Query {
    public var queries: Elastic.Elasticsearch.Path.Query.Queries { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Query.Queries {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Query.Queries.Reply.Get { try await self.contract.query.queries.get() }
}
