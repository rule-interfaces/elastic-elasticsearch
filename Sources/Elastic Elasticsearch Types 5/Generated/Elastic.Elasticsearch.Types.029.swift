public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestProcessorContainer: Hashable, Sendable, JSON.Coded {
        public var append: Elastic.Elasticsearch.IngestAppendProcessor?
        public var attachment: Elastic.Elasticsearch.IngestAttachmentProcessor?
        public var bytes: Elastic.Elasticsearch.IngestBytesProcessor?
        public var cef: Elastic.Elasticsearch.IngestCefProcessor?
        public var circle: Elastic.Elasticsearch.IngestCircleProcessor?
        public var communityId: Elastic.Elasticsearch.IngestCommunityIDProcessor?
        public var convert: Elastic.Elasticsearch.IngestConvertProcessor?
        public var csv: Elastic.Elasticsearch.IngestCsvProcessor?
        public var date: Elastic.Elasticsearch.IngestDateProcessor?
        public var dateIndexName: Elastic.Elasticsearch.IngestDateIndexNameProcessor?
        public var dissect: Elastic.Elasticsearch.IngestDissectProcessor?
        public var dotExpander: Elastic.Elasticsearch.IngestDotExpanderProcessor?
        public var drop: Elastic.Elasticsearch.IngestDropProcessor?
        public var enrich: Elastic.Elasticsearch.IngestEnrichProcessor?
        public var fail: Elastic.Elasticsearch.IngestFailProcessor?
        public var fingerprint: Elastic.Elasticsearch.IngestFingerprintProcessor?
        public var foreach: Elastic.Elasticsearch.IngestForeachProcessor?
        public var ipLocation: Elastic.Elasticsearch.IngestIpLocationProcessor?
        public var geoGrid: Elastic.Elasticsearch.IngestGeoGridProcessor?
        public var geoip: Elastic.Elasticsearch.IngestGeoIpProcessor?
        public var grok: Elastic.Elasticsearch.IngestGrokProcessor?
        public var gsub: Elastic.Elasticsearch.IngestGsubProcessor?
        public var htmlStrip: Elastic.Elasticsearch.IngestHtmlStripProcessor?
        public var inference: Elastic.Elasticsearch.IngestInferenceProcessor?
        public var join: Elastic.Elasticsearch.IngestJoinProcessor?
        public var json: Elastic.Elasticsearch.IngestJsonProcessor?
        public var kv: Elastic.Elasticsearch.IngestKeyValueProcessor?
        public var lowercase: Elastic.Elasticsearch.IngestLowercaseProcessor?
        public var networkDirection: Elastic.Elasticsearch.IngestNetworkDirectionProcessor?
        public var normalizeForStream: Elastic.Elasticsearch.IngestNormalizeForStreamProcessor?
        public var pipeline: Elastic.Elasticsearch.IngestPipelineProcessor?
        public var recoverFailureDocument: Elastic.Elasticsearch.IngestRecoverFailureDocumentProcessor?
        public var redact: Elastic.Elasticsearch.IngestRedactProcessor?
        public var registeredDomain: Elastic.Elasticsearch.IngestRegisteredDomainProcessor?
        public var remove: Elastic.Elasticsearch.IngestRemoveProcessor?
        public var rename: Elastic.Elasticsearch.IngestRenameProcessor?
        public var reroute: Elastic.Elasticsearch.IngestRerouteProcessor?
        public var script: Elastic.Elasticsearch.IngestScriptProcessor?
        public var set: Elastic.Elasticsearch.IngestSetProcessor?
        public var setSecurityUser: Elastic.Elasticsearch.IngestSetSecurityUserProcessor?
        public var sort: Elastic.Elasticsearch.IngestSortProcessor?
        public var split: Elastic.Elasticsearch.IngestSplitProcessor?
        public var terminate: Elastic.Elasticsearch.IngestTerminateProcessor?
        public var trim: Elastic.Elasticsearch.IngestTrimProcessor?
        public var uppercase: Elastic.Elasticsearch.IngestUppercaseProcessor?
        public var urldecode: Elastic.Elasticsearch.IngestUrlDecodeProcessor?
        public var uriParts: Elastic.Elasticsearch.IngestUriPartsProcessor?
        public var userAgent: Elastic.Elasticsearch.IngestUserAgentProcessor?

        @inline(never)
        public init(
            append: Elastic.Elasticsearch.IngestAppendProcessor? = nil,
            attachment: Elastic.Elasticsearch.IngestAttachmentProcessor? = nil,
            bytes: Elastic.Elasticsearch.IngestBytesProcessor? = nil,
            cef: Elastic.Elasticsearch.IngestCefProcessor? = nil,
            circle: Elastic.Elasticsearch.IngestCircleProcessor? = nil,
            communityId: Elastic.Elasticsearch.IngestCommunityIDProcessor? = nil,
            convert: Elastic.Elasticsearch.IngestConvertProcessor? = nil,
            csv: Elastic.Elasticsearch.IngestCsvProcessor? = nil,
            date: Elastic.Elasticsearch.IngestDateProcessor? = nil,
            dateIndexName: Elastic.Elasticsearch.IngestDateIndexNameProcessor? = nil,
            dissect: Elastic.Elasticsearch.IngestDissectProcessor? = nil,
            dotExpander: Elastic.Elasticsearch.IngestDotExpanderProcessor? = nil,
            drop: Elastic.Elasticsearch.IngestDropProcessor? = nil,
            enrich: Elastic.Elasticsearch.IngestEnrichProcessor? = nil,
            fail: Elastic.Elasticsearch.IngestFailProcessor? = nil,
            fingerprint: Elastic.Elasticsearch.IngestFingerprintProcessor? = nil,
            foreach: Elastic.Elasticsearch.IngestForeachProcessor? = nil,
            ipLocation: Elastic.Elasticsearch.IngestIpLocationProcessor? = nil,
            geoGrid: Elastic.Elasticsearch.IngestGeoGridProcessor? = nil,
            geoip: Elastic.Elasticsearch.IngestGeoIpProcessor? = nil,
            grok: Elastic.Elasticsearch.IngestGrokProcessor? = nil,
            gsub: Elastic.Elasticsearch.IngestGsubProcessor? = nil,
            htmlStrip: Elastic.Elasticsearch.IngestHtmlStripProcessor? = nil,
            inference: Elastic.Elasticsearch.IngestInferenceProcessor? = nil,
            join: Elastic.Elasticsearch.IngestJoinProcessor? = nil,
            json: Elastic.Elasticsearch.IngestJsonProcessor? = nil,
            kv: Elastic.Elasticsearch.IngestKeyValueProcessor? = nil,
            lowercase: Elastic.Elasticsearch.IngestLowercaseProcessor? = nil,
            networkDirection: Elastic.Elasticsearch.IngestNetworkDirectionProcessor? = nil,
            normalizeForStream: Elastic.Elasticsearch.IngestNormalizeForStreamProcessor? = nil,
            pipeline: Elastic.Elasticsearch.IngestPipelineProcessor? = nil,
            recoverFailureDocument: Elastic.Elasticsearch.IngestRecoverFailureDocumentProcessor? = nil,
            redact: Elastic.Elasticsearch.IngestRedactProcessor? = nil,
            registeredDomain: Elastic.Elasticsearch.IngestRegisteredDomainProcessor? = nil,
            remove: Elastic.Elasticsearch.IngestRemoveProcessor? = nil,
            rename: Elastic.Elasticsearch.IngestRenameProcessor? = nil,
            reroute: Elastic.Elasticsearch.IngestRerouteProcessor? = nil,
            script: Elastic.Elasticsearch.IngestScriptProcessor? = nil,
            set: Elastic.Elasticsearch.IngestSetProcessor? = nil,
            setSecurityUser: Elastic.Elasticsearch.IngestSetSecurityUserProcessor? = nil,
            sort: Elastic.Elasticsearch.IngestSortProcessor? = nil,
            split: Elastic.Elasticsearch.IngestSplitProcessor? = nil,
            terminate: Elastic.Elasticsearch.IngestTerminateProcessor? = nil,
            trim: Elastic.Elasticsearch.IngestTrimProcessor? = nil,
            uppercase: Elastic.Elasticsearch.IngestUppercaseProcessor? = nil,
            urldecode: Elastic.Elasticsearch.IngestUrlDecodeProcessor? = nil,
            uriParts: Elastic.Elasticsearch.IngestUriPartsProcessor? = nil,
            userAgent: Elastic.Elasticsearch.IngestUserAgentProcessor? = nil
        ) {
            self.append = append
            self.attachment = attachment
            self.bytes = bytes
            self.cef = cef
            self.circle = circle
            self.communityId = communityId
            self.convert = convert
            self.csv = csv
            self.date = date
            self.dateIndexName = dateIndexName
            self.dissect = dissect
            self.dotExpander = dotExpander
            self.drop = drop
            self.enrich = enrich
            self.fail = fail
            self.fingerprint = fingerprint
            self.foreach = foreach
            self.ipLocation = ipLocation
            self.geoGrid = geoGrid
            self.geoip = geoip
            self.grok = grok
            self.gsub = gsub
            self.htmlStrip = htmlStrip
            self.inference = inference
            self.join = join
            self.json = json
            self.kv = kv
            self.lowercase = lowercase
            self.networkDirection = networkDirection
            self.normalizeForStream = normalizeForStream
            self.pipeline = pipeline
            self.recoverFailureDocument = recoverFailureDocument
            self.redact = redact
            self.registeredDomain = registeredDomain
            self.remove = remove
            self.rename = rename
            self.reroute = reroute
            self.script = script
            self.set = set
            self.setSecurityUser = setSecurityUser
            self.sort = sort
            self.split = split
            self.terminate = terminate
            self.trim = trim
            self.uppercase = uppercase
            self.urldecode = urldecode
            self.uriParts = uriParts
            self.userAgent = userAgent
        }
    }
}
