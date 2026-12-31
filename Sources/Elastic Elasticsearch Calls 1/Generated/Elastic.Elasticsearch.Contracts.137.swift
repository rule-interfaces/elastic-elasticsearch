public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path {
    public struct Analyze: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var analyze: Elastic.Elasticsearch.Path.Analyze { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Analyze {
    public func get(
        index: String? = nil,
        analyzer: String? = nil,
        attributes: [String]? = nil,
        charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]? = nil,
        explain: Bool? = nil,
        field: String? = nil,
        filter: [Elastic.Elasticsearch.AnalysisTokenFilter]? = nil,
        normalizer: String? = nil,
        text: Elastic.Elasticsearch.IndicesAnalyzeTextToAnalyze? = nil,
        tokenizer: Elastic.Elasticsearch.AnalysisTokenizer? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Analyze.Reply.GetQuery {
        try await self.contract.analyze.get(
            ElasticElasticsearchContracts3.Analyze.RequestValues.GetQuery2(index: index),
            ElasticElasticsearchContracts3.Analyze.RequestValues.GetQuery(
                analyzer: analyzer,
                attributes: attributes,
                charFilter: charFilter,
                explain: explain,
                field: field,
                filter: filter,
                normalizer: normalizer,
                text: text,
                tokenizer: tokenizer
            )
        )
    }

    public func callAsFunction(
        index: String? = nil,
        analyzer: String? = nil,
        attributes: [String]? = nil,
        charFilter: [Elastic.Elasticsearch.AnalysisCharFilter]? = nil,
        explain: Bool? = nil,
        field: String? = nil,
        filter: [Elastic.Elasticsearch.AnalysisTokenFilter]? = nil,
        normalizer: String? = nil,
        text: Elastic.Elasticsearch.IndicesAnalyzeTextToAnalyze? = nil,
        tokenizer: Elastic.Elasticsearch.AnalysisTokenizer? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Analyze.Reply.CallAsFunctionQuery {
        try await self.contract.analyze(
            ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionQuery2(index: index),
            ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionQuery(
                analyzer: analyzer,
                attributes: attributes,
                charFilter: charFilter,
                explain: explain,
                field: field,
                filter: filter,
                normalizer: normalizer,
                text: text,
                tokenizer: tokenizer
            )
        )
    }
}
