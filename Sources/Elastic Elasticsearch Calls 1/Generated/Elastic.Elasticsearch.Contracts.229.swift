public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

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
        docs: [Elastic.Elasticsearch.IngestDocument],
        pipeline: String? = nil,
        mergeType: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetQuery2.MergeType? = nil,
        componentTemplateSubstitutions: [String: Elastic.Elasticsearch.ClusterComponentTemplateNode]? = nil,
        indexTemplateSubstitutions: [String: Elastic.Elasticsearch.IndicesIndexTemplate]? = nil,
        mappingAddition: Elastic.Elasticsearch.MappingTypeMapping? = nil,
        pipelineSubstitutions: [String: Elastic.Elasticsearch.IngestPipeline]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Simulate.Reply.GetQuery {
        try await self.contract.ingest.simulate.get(
            ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetQuery2(pipeline: pipeline, mergeType: mergeType),
            ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetQuery(
                docs: docs,
                componentTemplateSubstitutions: componentTemplateSubstitutions,
                indexTemplateSubstitutions: indexTemplateSubstitutions,
                mappingAddition: mappingAddition,
                pipelineSubstitutions: pipelineSubstitutions
            )
        )
    }

    public func callAsFunction(
        docs: [Elastic.Elasticsearch.IngestDocument],
        pipeline: String? = nil,
        mergeType: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionQuery2.MergeType? = nil,
        componentTemplateSubstitutions: [String: Elastic.Elasticsearch.ClusterComponentTemplateNode]? = nil,
        indexTemplateSubstitutions: [String: Elastic.Elasticsearch.IndicesIndexTemplate]? = nil,
        mappingAddition: Elastic.Elasticsearch.MappingTypeMapping? = nil,
        pipelineSubstitutions: [String: Elastic.Elasticsearch.IngestPipeline]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Simulate.Reply.CallAsFunctionQuery {
        try await self.contract.ingest.simulate(
            ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionQuery2(pipeline: pipeline, mergeType: mergeType),
            ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionQuery(
                docs: docs,
                componentTemplateSubstitutions: componentTemplateSubstitutions,
                indexTemplateSubstitutions: indexTemplateSubstitutions,
                mappingAddition: mappingAddition,
                pipelineSubstitutions: pipelineSubstitutions
            )
        )
    }
}
