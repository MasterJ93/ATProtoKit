# ``ATProtoKit/ATProtoBluesky``

## Topics

### Instance Properties

- ``linkBuilder``
- ``sessionConfiguration``

### Initializers

- ``init(atProtoKitInstance:linkbuilder:)``

### Creating Posts

- ``createPostRecord(text:inlineFacets:locales:replyTo:embed:labels:tags:topic:creationDate:replyControls:embeddingRules:recordKey:shouldValidate:swapCommit:)``
- ``updatePostRecord(postURI:replace:)``
- <doc:ATLinkBuilderProtocol>
- ``ATLinkBuilder``

### Postgates and Threadgates

- ``createPostgateRecord(postURI:detachedEmbeddingURIs:embeddingRules:shouldValidate:swapCommit:)``
- ``updatePostgateRecord(postURI:detachedEmbeddingURIs:embeddingRules:)``

- ``createThreadgateRecord(postURI:replyControls:hiddenReplyURIs:shouldValidate:swapCommit:)``
- ``updateThreadgateRecord(postURI:replyControls:hiddenReplyURIs:)``

### Likes

- ``createLikeRecord(_:createdAt:via:recordKey:shouldValidate:swapCommit:)``

### Reposts

- ``createRepostRecord(_:createdAt:via:shouldValidate:)``

### Follows and Blocks

- ``createFollowRecord(actorDID:createdAt:via:recordKey:shouldValidate:swapCommit:)``

- ``createBlockRecord(ofType:createdAt:recordKey:shouldValidate:swapCommit:)``

### Verifications

- ``createVerificationRecord(actorDID:handle:displayName:createdAt:recordKey:shouldValidate:swapCommit:)``

### Profiles

- ``createProfileRecord(with:description:pronouns:websiteURL:avatarImage:bannerImage:labels:joinedViaStarterPack:pinnedPost:links:recordKey:shouldValidate:swapCommit:)``
- ``updateProfileRecord(profileURI:replace:)``

- ``createLinkRecord(url:title:iconImage:creationDate:recordKey:shouldValidate:swapCommit:)``

### Lists

- ``createListRecord(named:ofType:description:listAvatarImage:labels:creationDate:recordKey:shouldValidate:swapCommit:)``
- ``updateListRecord(listURI:replace:)``

- ``createListItemRecord(for:subjectDID:recordKey:shouldValidate:swapCommit:)``

- ``createReferenceListOptOutRecord(for:createdAt:recordKey:shouldValidate:swapCommit:)``

### Status

- ``createStatusRecord(_:embed:durationMinutes:shouldValidate:)``
- ``updateStatusRecord(_:embed:durationMinutes:)``

### Content Visibility Declarations

- ``createContentVisibilityDeclarationRecord(isHiddenFromAlgorithmicRecommendations:shouldValidate:swapCommit:)``
- ``updateContentVisibilityDeclarationRecord(isHiddenFromAlgorithmicRecommendations:)``

### Notification Declarations

- ``createNotificationDeclarationRecord(allowSubscriptions:shouldValidate:swapCommit:)``
- ``updateNotificationDeclarationRecord(allowSubscriptions:)``

### Chat Declarations

- ``createDeclarationRecord(allowIncoming:allowGroupInvites:shouldValidate:swapCommit:)``
- ``updateDeclarationRecord(allowIncoming:allowGroupInvites:)``

### Starter Packs

- ``createStarterPackRecord(named:description:listURI:feeds:creationDate:recordKey:shouldValidate:swapCommit:)``
- ``updateStarterPackRecord(starterPackURI:name:description:descriptionFacets:listURI:feeds:)``

- ``addFeedToStarterPackRecord(starterPackURI:feedURI:)``
- ``removeFeedFromStarterPackRecord(starterPackURI:feedURI:)``

### Feed Generators

- ``createGeneratorRecord(named:feedDID:description:avatarImage:canAcceptInteractions:labels:contentMode:creationDate:recordKey:shouldValidate:swapCommit:)``
- ``updateGeneratorRecord(generatorURI:replace:)``

### Labeler Services

- ``createServiceRecord(policies:labels:reasonTypes:subjectTypes:subjectCollections:creationDate:shouldValidate:swapCommit:)``
- ``updateServiceRecord(replace:)``

### Thread Navigation

- ``getOriginalPost(from:)``

### Viewing Feeds

- ``viewTrendingFeed(_:limit:)``

### Record Deletion

- ``deleteRecord(_:)``

### Errors

- ``ATBlueskyError``
- ``ATProtoBlueskyError``
- ``ATLinkBuilderError``

### Utilities and Types

- ``addQuotePostToEmbed(_:)``
- ``buildExternalEmbed(from:title:description:thumbnailImageURL:associatedRefs:session:)``
- ``buildVideo(_:with:altText:aspectRatio:pollingFrequency:pdsURL:)``
- ``grabURL(from:linkbuilder:)``
- ``uploadImages(_:pdsURL:maxSize:)``
- ``uploadGallery(_:pdsURL:)``
- ``pdsURL``
- ``Caption``
- ``EmbedIdentifier``
- ``PostgateEmbeddingRule``
- ``RecordIdentifier``
- ``ThreadgateAllowRule``
- ``BlockType``
- ``ListType``
- ``UpdatedGeneratorRecordField``
- ``UpdatedListRecordField``
- ``UpdatedPostRecordField``
- ``UpdatedProfileRecordField``
- ``UpdatedServiceRecordField``
