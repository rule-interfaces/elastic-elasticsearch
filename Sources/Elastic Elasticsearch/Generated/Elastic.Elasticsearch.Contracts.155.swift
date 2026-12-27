public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.TextStructure {
    public struct FindFieldStructure: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.TextStructure {
    public var findFieldStructure: Elastic.Elasticsearch.Path.TextStructure.FindFieldStructure { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.TextStructure.FindFieldStructure {
    public func get(
        field: String,
        index: String,
        columnNames: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery.ColumnNames? = nil,
        delimiter: String? = nil,
        documentsToSample: Int64? = nil,
        ecsCompatibility: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery.EcsCompatibility? = nil,
        explain: Bool? = nil,
        format: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery.Format? = nil,
        grokPattern: String? = nil,
        quote: String? = nil,
        shouldTrimFields: Bool? = nil,
        shouldParseRecursively: Bool? = nil,
        timeout: String? = nil,
        timestampField: String? = nil,
        timestampFormat: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Reply.Get {
        try await self.contract.textStructure.findFieldStructure.get(
            ElasticElasticsearchContracts8.TextStructure.FindFieldStructure.Request.GetQuery(
                field: field,
                index: index,
                columnNames: columnNames,
                delimiter: delimiter,
                documentsToSample: documentsToSample,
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
            )
        )
    }
}
