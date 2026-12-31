public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8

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
        grokPattern: String,
        text: [String],
        ecsCompatibility: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Reply.Get {
        try await self.contract.textStructure.testGrokPattern.get(
            ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.GetQuery(ecsCompatibility: ecsCompatibility),
            ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.Get(grokPattern: grokPattern, text: text)
        )
    }

    public func callAsFunction(
        grokPattern: String,
        text: [String],
        ecsCompatibility: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.Reply.CallAsFunction {
        try await self.contract.textStructure.testGrokPattern(
            ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.CallAsFunctionQuery(ecsCompatibility: ecsCompatibility),
            ElasticElasticsearchContracts8.TextStructure.TestGrokPattern.RequestValues.CallAsFunction(grokPattern: grokPattern, text: text)
        )
    }
}
