public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Item.Explain {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Explain {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Item.Explain.Item { .init(contract: contract, index: index, id: id) }
}

extension Elastic.Elasticsearch.Path.Item.Explain.Item {
    public func get(
        analyzer: String? = nil,
        analyzeWildcard: Bool? = nil,
        defaultOperator: ElasticElasticsearchContracts2.Explain.RequestValues.GetQuery.DefaultOperator? = nil,
        df: String? = nil,
        lenient: Bool? = nil,
        preference: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
        sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
        sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
        storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
        q: String? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Explain.Reply.Get {
        try await self.contract.explain.get(
            index: self.index,
            id: self.id,
            ElasticElasticsearchContracts2.Explain.RequestValues.GetQuery(
                analyzer: analyzer,
                analyzeWildcard: analyzeWildcard,
                defaultOperator: defaultOperator,
                df: df,
                lenient: lenient,
                preference: preference,
                routing: routing,
                source: source,
                sourceExcludes: sourceExcludes,
                sourceIncludes: sourceIncludes,
                storedFields: storedFields,
                q: q
            ),
            ElasticElasticsearchContracts2.Explain.RequestValues.Get(query: query)
        )
    }

    public func callAsFunction(
        analyzer: String? = nil,
        analyzeWildcard: Bool? = nil,
        defaultOperator: ElasticElasticsearchContracts2.Explain.RequestValues.CallAsFunctionQuery.DefaultOperator? = nil,
        df: String? = nil,
        lenient: Bool? = nil,
        preference: String? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
        sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
        sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
        storedFields: Elastic.Elasticsearch.FieldsForm? = nil,
        q: String? = nil,
        query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Explain.Reply.CallAsFunction {
        try await self.contract.explain(
            index: self.index,
            id: self.id,
            ElasticElasticsearchContracts2.Explain.RequestValues.CallAsFunctionQuery(
                analyzer: analyzer,
                analyzeWildcard: analyzeWildcard,
                defaultOperator: defaultOperator,
                df: df,
                lenient: lenient,
                preference: preference,
                routing: routing,
                source: source,
                sourceExcludes: sourceExcludes,
                sourceIncludes: sourceIncludes,
                storedFields: storedFields,
                q: q
            ),
            ElasticElasticsearchContracts2.Explain.RequestValues.CallAsFunction(query: query)
        )
    }
}
