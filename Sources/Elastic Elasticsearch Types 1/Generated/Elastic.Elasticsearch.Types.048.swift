public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatTransformsTransformsRecord: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var state: String?
        public var checkpoint: String?
        public var documentsProcessed: String?
        public var checkpointProgress: Elastic.Elasticsearch.CatTransformsTransformsRecord.CheckpointProgress?
        public var lastSearchTime: Elastic.Elasticsearch.CatTransformsTransformsRecord.LastSearchTime?
        public var changesLastDetectionTime: Elastic.Elasticsearch.CatTransformsTransformsRecord.ChangesLastDetectionTime?
        public var createTime: String?
        public var version: String?
        public var sourceIndex: String?
        public var destIndex: String?
        public var pipeline: String?
        public var description: String?
        public var transformType: String?
        public var frequency: String?
        public var maxPageSearchSize: String?
        public var docsPerSecond: String?
        public var reason: String?
        public var searchTotal: String?
        public var searchFailure: String?
        public var searchTime: String?
        public var indexTotal: String?
        public var indexFailure: String?
        public var indexTime: String?
        public var documentsIndexed: String?
        public var deleteTime: String?
        public var documentsDeleted: String?
        public var triggerCount: String?
        public var pagesProcessed: String?
        public var processingTime: String?
        public var checkpointDurationTimeExpAvg: String?
        public var indexedDocumentsExpAvg: String?
        public var processedDocumentsExpAvg: String?

        @inline(never)
        public init(
            id: String? = nil,
            state: String? = nil,
            checkpoint: String? = nil,
            documentsProcessed: String? = nil,
            checkpointProgress: Elastic.Elasticsearch.CatTransformsTransformsRecord.CheckpointProgress? = nil,
            lastSearchTime: Elastic.Elasticsearch.CatTransformsTransformsRecord.LastSearchTime? = nil,
            changesLastDetectionTime: Elastic.Elasticsearch.CatTransformsTransformsRecord.ChangesLastDetectionTime? = nil,
            createTime: String? = nil,
            version: String? = nil,
            sourceIndex: String? = nil,
            destIndex: String? = nil,
            pipeline: String? = nil,
            description: String? = nil,
            transformType: String? = nil,
            frequency: String? = nil,
            maxPageSearchSize: String? = nil,
            docsPerSecond: String? = nil,
            reason: String? = nil,
            searchTotal: String? = nil,
            searchFailure: String? = nil,
            searchTime: String? = nil,
            indexTotal: String? = nil,
            indexFailure: String? = nil,
            indexTime: String? = nil,
            documentsIndexed: String? = nil,
            deleteTime: String? = nil,
            documentsDeleted: String? = nil,
            triggerCount: String? = nil,
            pagesProcessed: String? = nil,
            processingTime: String? = nil,
            checkpointDurationTimeExpAvg: String? = nil,
            indexedDocumentsExpAvg: String? = nil,
            processedDocumentsExpAvg: String? = nil
        ) {
            self.id = id
            self.state = state
            self.checkpoint = checkpoint
            self.documentsProcessed = documentsProcessed
            self.checkpointProgress = checkpointProgress
            self.lastSearchTime = lastSearchTime
            self.changesLastDetectionTime = changesLastDetectionTime
            self.createTime = createTime
            self.version = version
            self.sourceIndex = sourceIndex
            self.destIndex = destIndex
            self.pipeline = pipeline
            self.description = description
            self.transformType = transformType
            self.frequency = frequency
            self.maxPageSearchSize = maxPageSearchSize
            self.docsPerSecond = docsPerSecond
            self.reason = reason
            self.searchTotal = searchTotal
            self.searchFailure = searchFailure
            self.searchTime = searchTime
            self.indexTotal = indexTotal
            self.indexFailure = indexFailure
            self.indexTime = indexTime
            self.documentsIndexed = documentsIndexed
            self.deleteTime = deleteTime
            self.documentsDeleted = documentsDeleted
            self.triggerCount = triggerCount
            self.pagesProcessed = pagesProcessed
            self.processingTime = processingTime
            self.checkpointDurationTimeExpAvg = checkpointDurationTimeExpAvg
            self.indexedDocumentsExpAvg = indexedDocumentsExpAvg
            self.processedDocumentsExpAvg = processedDocumentsExpAvg
        }
    }
}

extension Elastic.Elasticsearch.CatTransformsTransformsRecord.CheckpointProgress {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatTransformsTransformsRecord.LastSearchTime {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatTransformsTransformsRecord.ChangesLastDetectionTime {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.CatTransformsTransformsRecord {
    public enum CheckpointProgress: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatTransformsTransformsRecord {
    public enum LastSearchTime: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.CatTransformsTransformsRecord {
    public enum ChangesLastDetectionTime: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}
