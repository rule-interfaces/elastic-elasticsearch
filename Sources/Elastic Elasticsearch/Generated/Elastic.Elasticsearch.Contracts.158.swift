public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.TextStructure {
    public struct TestGrokPattern: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.TextStructure {
    public var testGrokPattern: Elastic.Elasticsearch.Path.TextStructure.TestGrokPattern { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.TextStructure.TestGrokPattern {
    public func get(
        _ query: ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.GetQuery,
        _ request: ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Reply.Get {
        try await self.contract.textStructure.testGrokPattern.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Reply.CallAsFunction {
        try await self.contract.textStructure.testGrokPattern(query, request)
    }
}
