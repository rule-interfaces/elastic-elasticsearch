public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.TransformStep {
    public struct Preview: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let transformId: String
    }
}

extension Elastic.Elasticsearch.Path.TransformStep {
    public var preview: Elastic.Elasticsearch.Path.TransformStep.Preview { .init(contract: contract, transformId: transformId) }
}

extension Elastic.Elasticsearch.Path.TransformStep.Preview {
    public func get(
        _ query: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetTransformIdQuery,
        _ request: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetTransformId
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Preview.Reply.GetTransformId {
        try await self.contract.transform.preview.get(transformId: self.transformId, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionTransformIdQuery,
        _ request: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionTransformId
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Preview.Reply.CallAsFunctionTransformId {
        try await self.contract.transform.preview(transformId: self.transformId, query, request)
    }
}
