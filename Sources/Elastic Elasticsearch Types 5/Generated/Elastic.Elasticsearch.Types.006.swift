public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslQueryContainer: Hashable, Sendable, JSON.Coded {
        public var bitmapTerms: Elastic.Elasticsearch.QueryDslBitmapTermsQuery?
        public var bool: Elastic.Elasticsearch.QueryDslBoolQuery?
        public var boosting: Elastic.Elasticsearch.QueryDslBoostingQuery?
        public var common: [String: Elastic.Elasticsearch.QueryDslCommonTermsQuery]?
        public var combinedFields: Elastic.Elasticsearch.QueryDslCombinedFieldsQuery?
        public var constantScore: Elastic.Elasticsearch.QueryDslConstantScoreQuery?
        public var denseVector: Elastic.Elasticsearch.QueryDslDenseVectorQuery?
        public var disMax: Elastic.Elasticsearch.QueryDslDisMaxQuery?
        public var distanceFeature: Elastic.Elasticsearch.QueryDslDistanceFeatureQuery?
        public var exists: Elastic.Elasticsearch.QueryDslExistsQuery?
        public var functionScore: Elastic.Elasticsearch.QueryDslFunctionScoreQuery?
        public var fuzzy: [String: Elastic.Elasticsearch.QueryDslFuzzyQuery]?
        public var geoBoundingBox: Elastic.Elasticsearch.QueryDslGeoBoundingBoxQuery?
        public var geoDistance: Elastic.Elasticsearch.QueryDslGeoDistanceQuery?
        public var geoGrid: [String: Elastic.Elasticsearch.QueryDslGeoGridQuery]?
        public var geoPolygon: Elastic.Elasticsearch.QueryDslGeoPolygonQuery?
        public var geoShape: Elastic.Elasticsearch.QueryDslGeoShapeQuery?
        public var hasChild: Elastic.Elasticsearch.QueryDslHasChildQuery?
        public var hasParent: Elastic.Elasticsearch.QueryDslHasParentQuery?
        public var ids: Elastic.Elasticsearch.QueryDslIdsQuery?
        public var intervals: [String: Elastic.Elasticsearch.QueryDslIntervalsQuery]?
        public var knn: Elastic.Elasticsearch.KnnQuery?
        public var kql: Elastic.Elasticsearch.QueryDslKqlQuery?
        public var match: [String: Elastic.Elasticsearch.QueryDslMatchQuery]?
        public var matchAll: Elastic.Elasticsearch.QueryDslMatchAllQuery?
        public var matchBoolPrefix: [String: Elastic.Elasticsearch.QueryDslMatchBoolPrefixQuery]?
        public var matchNone: Elastic.Elasticsearch.QueryDslMatchNoneQuery?
        public var matchPhrase: [String: Elastic.Elasticsearch.QueryDslMatchPhraseQuery]?
        public var matchPhrasePrefix: [String: Elastic.Elasticsearch.QueryDslMatchPhrasePrefixQuery]?
        public var moreLikeThis: Elastic.Elasticsearch.QueryDslMoreLikeThisQuery?
        public var multiMatch: Elastic.Elasticsearch.QueryDslMultiMatchQuery?
        public var nested: Elastic.Elasticsearch.QueryDslNestedQuery?
        public var parentId: Elastic.Elasticsearch.QueryDslParentIdQuery?
        public var percolate: Elastic.Elasticsearch.QueryDslPercolateQuery?
        public var pinned: Elastic.Elasticsearch.QueryDslPinnedQuery?
        public var prefix: [String: Elastic.Elasticsearch.QueryDslPrefixQuery]?
        public var queryString: Elastic.Elasticsearch.QueryDslQueryStringQuery?
        public var range: [String: Elastic.Elasticsearch.QueryDslRangeQuery]?
        public var rankFeature: Elastic.Elasticsearch.QueryDslRankFeatureQuery?
        public var regexp: [String: Elastic.Elasticsearch.QueryDslRegexpQuery]?
        public var rule: Elastic.Elasticsearch.QueryDslRuleQuery?
        public var script: Elastic.Elasticsearch.QueryDslScriptQuery?
        public var scriptScore: Elastic.Elasticsearch.QueryDslScriptScoreQuery?
        public var semantic: Elastic.Elasticsearch.QueryDslSemanticQuery?
        public var shape: Elastic.Elasticsearch.QueryDslShapeQuery?
        public var simpleQueryString: Elastic.Elasticsearch.QueryDslSimpleQueryStringQuery?
        public var spanContaining: Elastic.Elasticsearch.QueryDslSpanContainingQuery?
        public var spanFieldMasking: Elastic.Elasticsearch.QueryDslSpanFieldMaskingQuery?
        public var spanFirst: Elastic.Elasticsearch.QueryDslSpanFirstQuery?
        public var spanMulti: Elastic.Elasticsearch.QueryDslSpanMultiTermQuery?
        public var spanNear: Elastic.Elasticsearch.QueryDslSpanNearQuery?
        public var spanNot: Elastic.Elasticsearch.QueryDslSpanNotQuery?
        public var spanOr: Elastic.Elasticsearch.QueryDslSpanOrQuery?
        public var spanTerm: [String: Elastic.Elasticsearch.QueryDslSpanTermQuery]?
        public var spanWithin: Elastic.Elasticsearch.QueryDslSpanWithinQuery?
        public var sparseVector: Elastic.Elasticsearch.QueryDslSparseVectorQuery?
        public var term: [String: Elastic.Elasticsearch.QueryDslTermQuery]?
        public var terms: Elastic.Elasticsearch.QueryDslTermsQuery?
        public var termsSet: [String: Elastic.Elasticsearch.QueryDslTermsSetQuery]?
        public var textExpansion: [String: Elastic.Elasticsearch.QueryDslTextExpansionQuery]?
        public var weightedTokens: [String: Elastic.Elasticsearch.QueryDslWeightedTokensQuery]?
        public var wildcard: [String: Elastic.Elasticsearch.QueryDslWildcardQuery]?
        public var wrapper: Elastic.Elasticsearch.QueryDslWrapperQuery?
        public var type: Elastic.Elasticsearch.QueryDslTypeQuery?

        @inline(never)
        public init(
            bitmapTerms: Elastic.Elasticsearch.QueryDslBitmapTermsQuery? = nil,
            bool: Elastic.Elasticsearch.QueryDslBoolQuery? = nil,
            boosting: Elastic.Elasticsearch.QueryDslBoostingQuery? = nil,
            common: [String: Elastic.Elasticsearch.QueryDslCommonTermsQuery]? = nil,
            combinedFields: Elastic.Elasticsearch.QueryDslCombinedFieldsQuery? = nil,
            constantScore: Elastic.Elasticsearch.QueryDslConstantScoreQuery? = nil,
            denseVector: Elastic.Elasticsearch.QueryDslDenseVectorQuery? = nil,
            disMax: Elastic.Elasticsearch.QueryDslDisMaxQuery? = nil,
            distanceFeature: Elastic.Elasticsearch.QueryDslDistanceFeatureQuery? = nil,
            exists: Elastic.Elasticsearch.QueryDslExistsQuery? = nil,
            functionScore: Elastic.Elasticsearch.QueryDslFunctionScoreQuery? = nil,
            fuzzy: [String: Elastic.Elasticsearch.QueryDslFuzzyQuery]? = nil,
            geoBoundingBox: Elastic.Elasticsearch.QueryDslGeoBoundingBoxQuery? = nil,
            geoDistance: Elastic.Elasticsearch.QueryDslGeoDistanceQuery? = nil,
            geoGrid: [String: Elastic.Elasticsearch.QueryDslGeoGridQuery]? = nil,
            geoPolygon: Elastic.Elasticsearch.QueryDslGeoPolygonQuery? = nil,
            geoShape: Elastic.Elasticsearch.QueryDslGeoShapeQuery? = nil,
            hasChild: Elastic.Elasticsearch.QueryDslHasChildQuery? = nil,
            hasParent: Elastic.Elasticsearch.QueryDslHasParentQuery? = nil,
            ids: Elastic.Elasticsearch.QueryDslIdsQuery? = nil,
            intervals: [String: Elastic.Elasticsearch.QueryDslIntervalsQuery]? = nil,
            knn: Elastic.Elasticsearch.KnnQuery? = nil,
            kql: Elastic.Elasticsearch.QueryDslKqlQuery? = nil,
            match: [String: Elastic.Elasticsearch.QueryDslMatchQuery]? = nil,
            matchAll: Elastic.Elasticsearch.QueryDslMatchAllQuery? = nil,
            matchBoolPrefix: [String: Elastic.Elasticsearch.QueryDslMatchBoolPrefixQuery]? = nil,
            matchNone: Elastic.Elasticsearch.QueryDslMatchNoneQuery? = nil,
            matchPhrase: [String: Elastic.Elasticsearch.QueryDslMatchPhraseQuery]? = nil,
            matchPhrasePrefix: [String: Elastic.Elasticsearch.QueryDslMatchPhrasePrefixQuery]? = nil,
            moreLikeThis: Elastic.Elasticsearch.QueryDslMoreLikeThisQuery? = nil,
            multiMatch: Elastic.Elasticsearch.QueryDslMultiMatchQuery? = nil,
            nested: Elastic.Elasticsearch.QueryDslNestedQuery? = nil,
            parentId: Elastic.Elasticsearch.QueryDslParentIdQuery? = nil,
            percolate: Elastic.Elasticsearch.QueryDslPercolateQuery? = nil,
            pinned: Elastic.Elasticsearch.QueryDslPinnedQuery? = nil,
            prefix: [String: Elastic.Elasticsearch.QueryDslPrefixQuery]? = nil,
            queryString: Elastic.Elasticsearch.QueryDslQueryStringQuery? = nil,
            range: [String: Elastic.Elasticsearch.QueryDslRangeQuery]? = nil,
            rankFeature: Elastic.Elasticsearch.QueryDslRankFeatureQuery? = nil,
            regexp: [String: Elastic.Elasticsearch.QueryDslRegexpQuery]? = nil,
            rule: Elastic.Elasticsearch.QueryDslRuleQuery? = nil,
            script: Elastic.Elasticsearch.QueryDslScriptQuery? = nil,
            scriptScore: Elastic.Elasticsearch.QueryDslScriptScoreQuery? = nil,
            semantic: Elastic.Elasticsearch.QueryDslSemanticQuery? = nil,
            shape: Elastic.Elasticsearch.QueryDslShapeQuery? = nil,
            simpleQueryString: Elastic.Elasticsearch.QueryDslSimpleQueryStringQuery? = nil,
            spanContaining: Elastic.Elasticsearch.QueryDslSpanContainingQuery? = nil,
            spanFieldMasking: Elastic.Elasticsearch.QueryDslSpanFieldMaskingQuery? = nil,
            spanFirst: Elastic.Elasticsearch.QueryDslSpanFirstQuery? = nil,
            spanMulti: Elastic.Elasticsearch.QueryDslSpanMultiTermQuery? = nil,
            spanNear: Elastic.Elasticsearch.QueryDslSpanNearQuery? = nil,
            spanNot: Elastic.Elasticsearch.QueryDslSpanNotQuery? = nil,
            spanOr: Elastic.Elasticsearch.QueryDslSpanOrQuery? = nil,
            spanTerm: [String: Elastic.Elasticsearch.QueryDslSpanTermQuery]? = nil,
            spanWithin: Elastic.Elasticsearch.QueryDslSpanWithinQuery? = nil,
            sparseVector: Elastic.Elasticsearch.QueryDslSparseVectorQuery? = nil,
            term: [String: Elastic.Elasticsearch.QueryDslTermQuery]? = nil,
            terms: Elastic.Elasticsearch.QueryDslTermsQuery? = nil,
            termsSet: [String: Elastic.Elasticsearch.QueryDslTermsSetQuery]? = nil,
            textExpansion: [String: Elastic.Elasticsearch.QueryDslTextExpansionQuery]? = nil,
            weightedTokens: [String: Elastic.Elasticsearch.QueryDslWeightedTokensQuery]? = nil,
            wildcard: [String: Elastic.Elasticsearch.QueryDslWildcardQuery]? = nil,
            wrapper: Elastic.Elasticsearch.QueryDslWrapperQuery? = nil,
            type: Elastic.Elasticsearch.QueryDslTypeQuery? = nil
        ) {
            self.bitmapTerms = bitmapTerms
            self.bool = bool
            self.boosting = boosting
            self.common = common
            self.combinedFields = combinedFields
            self.constantScore = constantScore
            self.denseVector = denseVector
            self.disMax = disMax
            self.distanceFeature = distanceFeature
            self.exists = exists
            self.functionScore = functionScore
            self.fuzzy = fuzzy
            self.geoBoundingBox = geoBoundingBox
            self.geoDistance = geoDistance
            self.geoGrid = geoGrid
            self.geoPolygon = geoPolygon
            self.geoShape = geoShape
            self.hasChild = hasChild
            self.hasParent = hasParent
            self.ids = ids
            self.intervals = intervals
            self.knn = knn
            self.kql = kql
            self.match = match
            self.matchAll = matchAll
            self.matchBoolPrefix = matchBoolPrefix
            self.matchNone = matchNone
            self.matchPhrase = matchPhrase
            self.matchPhrasePrefix = matchPhrasePrefix
            self.moreLikeThis = moreLikeThis
            self.multiMatch = multiMatch
            self.nested = nested
            self.parentId = parentId
            self.percolate = percolate
            self.pinned = pinned
            self.prefix = prefix
            self.queryString = queryString
            self.range = range
            self.rankFeature = rankFeature
            self.regexp = regexp
            self.rule = rule
            self.script = script
            self.scriptScore = scriptScore
            self.semantic = semantic
            self.shape = shape
            self.simpleQueryString = simpleQueryString
            self.spanContaining = spanContaining
            self.spanFieldMasking = spanFieldMasking
            self.spanFirst = spanFirst
            self.spanMulti = spanMulti
            self.spanNear = spanNear
            self.spanNot = spanNot
            self.spanOr = spanOr
            self.spanTerm = spanTerm
            self.spanWithin = spanWithin
            self.sparseVector = sparseVector
            self.term = term
            self.terms = terms
            self.termsSet = termsSet
            self.textExpansion = textExpansion
            self.weightedTokens = weightedTokens
            self.wildcard = wildcard
            self.wrapper = wrapper
            self.type = type
        }
    }
}
