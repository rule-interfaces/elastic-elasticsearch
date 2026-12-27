public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ingest.Pipeline {
    public struct Simulate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ingest.Pipeline {
    public var simulate: Elastic.Elasticsearch.Path.Ingest.Pipeline.Simulate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ingest.Pipeline.Simulate {
    public func get(
        _ query: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetQuery2,
        _ request: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply.GetQuery {
        try await self.contract.ingest.pipeline.simulate.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply.CallAsFunctionQuery {
        try await self.contract.ingest.pipeline.simulate(query, request)
    }
}
