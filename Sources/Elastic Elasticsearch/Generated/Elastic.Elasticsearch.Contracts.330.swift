public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Item {
    public struct TermsEnum: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var termsEnum: Elastic.Elasticsearch.Path.Item.TermsEnum { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.TermsEnum {
    public func get(
        field: String,
        size: Int64? = nil,
        timeout: Elastic.Elasticsearch.Duration? = nil,
        caseInsensitive: Bool? = nil,
        indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        string: String? = nil,
        searchAfter: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TermsEnum.Reply.Get {
        try await self.contract.termsEnum.get(
            index: self.index,
            ElasticElasticsearchContracts8.TermsEnum.RequestValues.Get(
                field: field,
                size: size,
                timeout: timeout,
                caseInsensitive: caseInsensitive,
                indexFilter: indexFilter,
                string: string,
                searchAfter: searchAfter
            )
        )
    }

    public func callAsFunction(
        field: String,
        size: Int64? = nil,
        timeout: Elastic.Elasticsearch.Duration? = nil,
        caseInsensitive: Bool? = nil,
        indexFilter: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
        string: String? = nil,
        searchAfter: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TermsEnum.Reply.CallAsFunction {
        try await self.contract.termsEnum(
            index: self.index,
            ElasticElasticsearchContracts8.TermsEnum.RequestValues.CallAsFunction(
                field: field,
                size: size,
                timeout: timeout,
                caseInsensitive: caseInsensitive,
                indexFilter: indexFilter,
                string: string,
                searchAfter: searchAfter
            )
        )
    }
}
