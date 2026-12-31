public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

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
        docs: [Elastic.Elasticsearch.IngestDocument],
        verbose: Bool? = nil,
        pipeline: Elastic.Elasticsearch.IngestPipeline? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply.GetId {
        try await self.contract.ingest.pipeline.simulate.get(
            id: self.id,
            ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetIdQuery(verbose: verbose),
            ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetId(docs: docs, pipeline: pipeline)
        )
    }

    public func callAsFunction(
        docs: [Elastic.Elasticsearch.IngestDocument],
        verbose: Bool? = nil,
        pipeline: Elastic.Elasticsearch.IngestPipeline? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply.CallAsFunctionId {
        try await self.contract.ingest.pipeline.simulate(
            id: self.id,
            ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionIdQuery(verbose: verbose),
            ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionId(docs: docs, pipeline: pipeline)
        )
    }
}
