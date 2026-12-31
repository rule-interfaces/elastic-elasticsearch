public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8

extension Elastic.Elasticsearch.Path.TextStructure {
    public struct FindMessageStructure: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.TextStructure {
    public var findMessageStructure: Elastic.Elasticsearch.Path.TextStructure.FindMessageStructure { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.TextStructure.FindMessageStructure {
    public func get(
        messages: [String],
        columnNames: ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.GetQuery.ColumnNames? = nil,
        delimiter: String? = nil,
        ecsCompatibility: ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.GetQuery.EcsCompatibility? = nil,
        explain: Bool? = nil,
        format: ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.GetQuery.Format? = nil,
        grokPattern: String? = nil,
        quote: String? = nil,
        shouldTrimFields: Bool? = nil,
        shouldParseRecursively: Bool? = nil,
        timeout: String? = nil,
        timestampField: String? = nil,
        timestampFormat: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.Reply.Get {
        try await self.contract.textStructure.findMessageStructure.get(
            ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.GetQuery(
                columnNames: columnNames,
                delimiter: delimiter,
                ecsCompatibility: ecsCompatibility,
                explain: explain,
                format: format,
                grokPattern: grokPattern,
                quote: quote,
                shouldTrimFields: shouldTrimFields,
                shouldParseRecursively: shouldParseRecursively,
                timeout: timeout,
                timestampField: timestampField,
                timestampFormat: timestampFormat
            ),
            ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.Get(messages: messages)
        )
    }

    public func callAsFunction(
        messages: [String],
        columnNames: ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.CallAsFunctionQuery.ColumnNames? = nil,
        delimiter: String? = nil,
        ecsCompatibility: ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.CallAsFunctionQuery.EcsCompatibility? = nil,
        explain: Bool? = nil,
        format: ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.CallAsFunctionQuery.Format? = nil,
        grokPattern: String? = nil,
        quote: String? = nil,
        shouldTrimFields: Bool? = nil,
        shouldParseRecursively: Bool? = nil,
        timeout: String? = nil,
        timestampField: String? = nil,
        timestampFormat: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.Reply.CallAsFunction {
        try await self.contract.textStructure.findMessageStructure(
            ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.CallAsFunctionQuery(
                columnNames: columnNames,
                delimiter: delimiter,
                ecsCompatibility: ecsCompatibility,
                explain: explain,
                format: format,
                grokPattern: grokPattern,
                quote: quote,
                shouldTrimFields: shouldTrimFields,
                shouldParseRecursively: shouldParseRecursively,
                timeout: timeout,
                timestampField: timestampField,
                timestampFormat: timestampFormat
            ),
            ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.CallAsFunction(messages: messages)
        )
    }
}
