public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Transform {
    public struct Preview: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Transform {
    public var preview: Elastic.Elasticsearch.Path.Transform.Preview { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Transform.Preview {
    public func get(
        _ query: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetQuery2,
        _ request: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Preview.Reply.GetQuery {
        try await self.contract.transform.preview.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts8.Transform.Preview.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Preview.Reply.CallAsFunctionQuery {
        try await self.contract.transform.preview(query, request)
    }
}
