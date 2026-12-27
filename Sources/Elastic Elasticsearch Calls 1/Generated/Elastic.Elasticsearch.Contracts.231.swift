public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ingest.Item {
    public struct Simulate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Ingest.Item {
    public var simulate: Elastic.Elasticsearch.Path.Ingest.Item.Simulate { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Ingest.Item.Simulate {
    public func get(
        _ query: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetIndexQuery,
        _ request: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Simulate.Reply.GetIndex {
        try await self.contract.ingest.simulate.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionIndexQuery,
        _ request: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Simulate.Reply.CallAsFunctionIndex {
        try await self.contract.ingest.simulate(index: self.index, query, request)
    }
}
