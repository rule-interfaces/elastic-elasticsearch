public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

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
        docs: [Elastic.Elasticsearch.IngestDocument],
        verbose: Bool? = nil,
        pipeline: Elastic.Elasticsearch.IngestPipeline? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply.GetQuery {
        try await self.contract.ingest.pipeline.simulate.get(
            ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetQuery2(verbose: verbose),
            ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.GetQuery(docs: docs, pipeline: pipeline)
        )
    }

    public func callAsFunction(
        docs: [Elastic.Elasticsearch.IngestDocument],
        verbose: Bool? = nil,
        pipeline: Elastic.Elasticsearch.IngestPipeline? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.Reply.CallAsFunctionQuery {
        try await self.contract.ingest.pipeline.simulate(
            ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionQuery2(verbose: verbose),
            ElasticElasticsearchContracts4.Ingest.Pipeline.Simulate.RequestValues.CallAsFunctionQuery(docs: docs, pipeline: pipeline)
        )
    }
}
