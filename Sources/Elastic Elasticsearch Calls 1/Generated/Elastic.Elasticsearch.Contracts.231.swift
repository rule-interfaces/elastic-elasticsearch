public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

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
        docs: [Elastic.Elasticsearch.IngestDocument],
        pipeline: String? = nil,
        mergeType: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetIndexQuery.MergeType? = nil,
        componentTemplateSubstitutions: [String: Elastic.Elasticsearch.ClusterComponentTemplateNode]? = nil,
        indexTemplateSubstitutions: [String: Elastic.Elasticsearch.IndicesIndexTemplate]? = nil,
        mappingAddition: Elastic.Elasticsearch.MappingTypeMapping? = nil,
        pipelineSubstitutions: [String: Elastic.Elasticsearch.IngestPipeline]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Simulate.Reply.GetIndex {
        try await self.contract.ingest.simulate.get(
            index: self.index,
            ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetIndexQuery(pipeline: pipeline, mergeType: mergeType),
            ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.GetIndex(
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
        mergeType: ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionIndexQuery.MergeType? = nil,
        componentTemplateSubstitutions: [String: Elastic.Elasticsearch.ClusterComponentTemplateNode]? = nil,
        indexTemplateSubstitutions: [String: Elastic.Elasticsearch.IndicesIndexTemplate]? = nil,
        mappingAddition: Elastic.Elasticsearch.MappingTypeMapping? = nil,
        pipelineSubstitutions: [String: Elastic.Elasticsearch.IngestPipeline]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.Ingest.Simulate.Reply.CallAsFunctionIndex {
        try await self.contract.ingest.simulate(
            index: self.index,
            ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionIndexQuery(pipeline: pipeline, mergeType: mergeType),
            ElasticElasticsearchContracts4.Ingest.Simulate.RequestValues.CallAsFunctionIndex(
                docs: docs,
                componentTemplateSubstitutions: componentTemplateSubstitutions,
                indexTemplateSubstitutions: indexTemplateSubstitutions,
                mappingAddition: mappingAddition,
                pipelineSubstitutions: pipelineSubstitutions
            )
        )
    }
}
