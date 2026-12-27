public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ingest {
    public struct Simulate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ingest {
    public var simulate: Elastic.Elasticsearch.Path.Ingest.Simulate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ingest.Simulate {
    public func get(
        _ query: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetQuery2,
        _ request: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Simulate.Reply.GetQuery {
        try await self.contract.ingest.simulate.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Simulate.Reply.CallAsFunctionQuery {
        try await self.contract.ingest.simulate(query, request)
    }
}
