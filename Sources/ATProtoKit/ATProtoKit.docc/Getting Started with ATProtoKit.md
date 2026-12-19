# Getting Started with ATProtoKit

Sign in with a Bluesky account, send a post, and view the account's posts.

@Metadata {
    @PageImage(
        purpose: icon,
        source: "bluesky_logo",
        alt: "The Bluesky logo as a butterfly in white.")
    @PageColor(blue)
}

## Overview

ATProtoKit is designed to make it easy for you to interact with the AT Protocol and other services built on of the technology, such as Bluesky.

### Creating a session

In order to log in, you need to create a session. To get started, create a new ``ATProtocolConfiguration`` instance:

```swift
let config = ATProtocolConfiguration()
```

Then, you can create a session with the ``ATProtocolConfiguration/authenticate(with:password:)`` method:

```swift
Task {
    try await config.authenticate(with: "lucy.bsky.social", password: "hunter2")
}
```

> Important: Do not use the password you typically use for signing into Bluesky: only use a specific App Password that's in use for this instance of ATProtoKit only. To generate an App Password, go to the Bluesky website, then go to Settings > Privacy & Security > App Passwords and follow the instructions.

You can use a `do-catch` block to create the ``UserSession`` object (if the session was successfully created) or handle the error (if an error occurred):

```swift
let config = ATProtocolConfiguration()

Task {
    do {
        try await config.authenticate(with: "lucy.bsky.social", password: "hunter2")

        // Handle the success.
    } catch {
        // Handle the error.
    }
}
```

> Note: If you've enabled Two-Factor Authentication (via email), ``ATProtocolConfiguration/authenticate(with:password:)`` waits for the code after the server returns `AuthFactorTokenRequired`. Check your inbox for the code, then pass it to ``AppPasswordAuthenticating/receiveCodeFromUser(_:)`` from your UI or command-line input handler.

``UserSession`` will contain, among other things, the access and refresh tokens. ATProtoKit abstracts this away for you so you don't need to add it every time you use a method that requires an active session.

You can then create an ``ATProtoKit/ATProtoKit`` instance, where you can insert the ``ATProtocolConfiguration`` object in the `sessionConfiguration` parameter:

```swift
Task {
    let atProto = await ATProtoKit(sessionConfiguration: config)
}
```

### Creating a post

To create a post, first create an ``ATProtoBluesky`` instance, with the ``ATProtoKit/ATProtoKit`` instance as the parameter:

```swift
let atProtoBluesky = ATProtoBluesky(atProtoKitInstance: atProto)
```

Then use the ``ATProtoBluesky/createPostRecord(text:inlineFacets:locales:replyTo:embed:labels:tags:topic:creationDate:replyControls:embeddingRules:recordKey:shouldValidate:swapCommit:)`` method. While this method is extremely extensive, we're only going to focus on the `text` parameter.

```swift
let postResult = try await atProtoBluesky.createPostRecord(text: "Hello Bluesky!")
print(postResult)
```

You should see the post in your Bluesky account once you run this code. When the method successfully completes, you'll receive a ``ComAtprotoLexicon/Repository/StrongReference`` object that contains the URI of the record (``ComAtprotoLexicon/Repository/StrongReference/recordURI``) and the content identifier hash of the record (``ComAtprotoLexicon/Repository/StrongReference/recordCID``).

### View Your Own Posts

To view your own posts, use
``/ATProtoKit/ATProtoKit/getAuthorFeed(by:limit:cursor:postFilter:shouldIncludePins:labelersValue:)``
and pass ``UserSession/handle`` as the first argument:

```swift
do {
    guard let session = try await atProto.getUserSession() else { return }
    let myFeed = try await atProto.getAuthorFeed(by: session.handle)
    print("Feed: \(myFeed)")
} catch {
    throw error
}
```

By default, it will grab the first 50 posts from you, including replies, and without the pinned post. However, you can tweak that with the `limit`, `postFilter`, and `shouldIncludePins` arguments. You can also poll more posts if a singular call reaches its limit by using ``AppBskyLexicon/Feed/GetAuthorFeedOutput/cursor`` with the next API call:

```swift
let myFeed = try await atProto.getAuthorFeed(
    by: "lucy.bsky.social",
    limit: 100
)

print("Feed (first 100 posts): \(myFeed)")

// To get the next 100 posts, call the method again,
// but attach the `cursor` as an argument.

let myFeedExtended = try await atProto.getAuthorFeed(
    by: "lucy.bsky.social",
    limit: 100,
    cursor: myFeed.cursor
)

print("Feed (next 100 posts): \(myFeedExtended)")
```
