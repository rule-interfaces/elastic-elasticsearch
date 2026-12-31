public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Item {
    public struct Analyze: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var analyze: Elastic.Elasticsearch.Path.Item.Analyze { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Analyze {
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
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Analyze.Reply.GetIndex {
        try await self.contract.analyze.get(
            index: self.index,
            ElasticElasticsearchContracts3.Analyze.RequestValues.GetIndexQuery(index: index),
            ElasticElasticsearchContracts3.Analyze.RequestValues.GetIndex(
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
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Analyze.Reply.CallAsFunctionIndex {
        try await self.contract.analyze(
            index: self.index,
            ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionIndexQuery(index: index),
            ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionIndex(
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
