public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ingest.Pipeline.Item {
    public struct Simulate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Ingest.Pipeline.Item {
    public var simulate: Elastic.Elasticsearch.Path.Ingest.Pipeline.Item.Simulate { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Ingest.Pipeline.Item.Simulate {
    public func get(
        _ query: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetIdQuery,
        _ request: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetId
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply.GetId {
        try await self.contract.ingest.pipeline.simulate.get(id: self.id, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionIdQuery,
        _ request: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionId
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply.CallAsFunctionId {
        try await self.contract.ingest.pipeline.simulate(id: self.id, query, request)
    }
}
