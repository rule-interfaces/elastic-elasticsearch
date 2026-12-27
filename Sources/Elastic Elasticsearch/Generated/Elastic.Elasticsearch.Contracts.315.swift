public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item {
    public struct KnnEval: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var knnEval: Elastic.Elasticsearch.Path.Item.KnnEval { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.KnnEval {
    public func get(
        _ query: ElasticElasticsearchContracts4.KnnEval.RequestValues.GetQuery,
        _ request: ElasticElasticsearchContracts4.KnnEval.RequestValues.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.KnnEval.Reply.Get {
        try await self.contract.knnEval.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts4.KnnEval.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts4.KnnEval.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.KnnEval.Reply.CallAsFunction {
        try await self.contract.knnEval(index: self.index, query, request)
    }
}
