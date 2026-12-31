public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4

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
        field: String,
        k: Int64,
        querySource: Elastic.Elasticsearch.KnnEvalKnnEvalQuerySource,
        knnSettings: [Elastic.Elasticsearch.KnnEvalKnnEvalSettings],
        ignoreUnavailable: Bool? = nil,
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        waitForCompletion: Bool? = nil,
        baseline: Elastic.Elasticsearch.KnnEvalKnnEvalSettings? = nil,
        allowExactBaseline: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.KnnEval.Reply.Get {
        try await self.contract.knnEval.get(
            index: self.index,
            ElasticElasticsearchContracts4.KnnEval.RequestValues.GetQuery(
                ignoreUnavailable: ignoreUnavailable,
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                waitForCompletion: waitForCompletion
            ),
            ElasticElasticsearchContracts4.KnnEval.RequestValues.Get(field: field, k: k, querySource: querySource, knnSettings: knnSettings, baseline: baseline, allowExactBaseline: allowExactBaseline)
        )
    }

    public func callAsFunction(
        field: String,
        k: Int64,
        querySource: Elastic.Elasticsearch.KnnEvalKnnEvalQuerySource,
        knnSettings: [Elastic.Elasticsearch.KnnEvalKnnEvalSettings],
        ignoreUnavailable: Bool? = nil,
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        waitForCompletion: Bool? = nil,
        baseline: Elastic.Elasticsearch.KnnEvalKnnEvalSettings? = nil,
        allowExactBaseline: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.KnnEval.Reply.CallAsFunction {
        try await self.contract.knnEval(
            index: self.index,
            ElasticElasticsearchContracts4.KnnEval.RequestValues.CallAsFunctionQuery(
                ignoreUnavailable: ignoreUnavailable,
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                waitForCompletion: waitForCompletion
            ),
            ElasticElasticsearchContracts4.KnnEval.RequestValues.CallAsFunction(
                field: field,
                k: k,
                querySource: querySource,
                knnSettings: knnSettings,
                baseline: baseline,
                allowExactBaseline: allowExactBaseline
            )
        )
    }
}
