# Working with Blobs

@Metadata {
    @PageColor(blue)
}

Retrieve the binary contents of a blob and inspect its metadata.

## Overview

A blob is a collection of binary data, such as an image, a video, or an audio recording. In the AT Protocol, an account's Personal Data Server (PDS) stores blobs separately from the records that reference them.

For example, a record containing an image includes a reference to the image. You can inspect the image's MIME type and file size without downloading the image itself.

ATProtoKit uses two structures to represent this information:

- ``BlobMetadata`` describes a blob and contains its Content Identifier (CID).
- ``ATBlob`` contains the binary contents of a blob and its associated metadata.

## Inspect a blob's metadata

When you decode a record that references a blob, you can use its metadata to determine whether to download the file.

For example, if your app only displays JPEG images, check the MIME type before requesting the image from the PDS.

```swift
// Check whether the record references a JPEG image.
guard metadata.mimeType == "image/jpeg" else { return }
```

You can also check ``BlobMetadata/size`` if your app limits the size of the files it downloads. This property contains the size of the file in bytes.

```swift
// Skip images larger than 5 MiB.
let maximumSize = 5 * 1_024 * 1_024

if let size = metadata.size, size > maximumSize {
    return
}
```

Legacy blob references omit the file size. If your app requires a known file size before downloading an image, check for `nil` separately.

## Download a blob

To download a blob, provide the decentralized identifier (DID) of the account that owns it and the CID from the record's metadata.

The following example uses a configured instance of ``ATProtoKit`` to download the original image.

```swift
// Retrieve the image from the account's PDS.
let blob = try await atProtoKit.getBlob(
    from: accountDID,
    cid: metadata.reference
)

// Access the original image data.
let imageData = blob.data
```

The ``ATProtoKit/getBlob(from:cid:)`` method returns an instance of ``ATBlob`` that stores its contents as `Data`. You can use this data to display the image or save it to a file.

To access the metadata associated with the download, use ``ATBlob/metadata``.

```swift
// Retrieve the CID and MIME type of the downloaded image.
let reference = blob.metadata.reference
let mimeType = blob.metadata.mimeType
```

If the server omits the `Content-Type` header, the downloaded blob's MIME type may be `nil`. The CID and binary contents remain available.

## Compare the declared and downloaded file sizes

The size of a blob reference comes from the record that contains it. When you download a blob, ATProtoKit calculates its size from the number of bytes received.

If you have the original record's metadata, you can compare the declared size with the downloaded file.

```swift
// Compare the record's declared size with the downloaded contents.
if let expectedSize = metadata.size, expectedSize != blob.data.count {
    print("The downloaded image differs in size from the record.")
}
```

Keep the original metadata if you need to make this comparison. The metadata returned by ``ATProtoKit/getBlob(from:cid:)`` already contains the size of the downloaded contents.

## Upload a blob

To upload a file, provide its binary contents and MIME type to
``ATProtoKit/uploadBlob(_:contentType:)`` using an authenticated
instance of ``ATProtoKit``.

```swift
    // Upload the image to the authenticated account's PDS.
    let output = try await atProtoKit.uploadBlob(
        imageData,
        contentType: "image/jpeg"
    )

    // Retrieve the metadata assigned to the uploaded image.
    let uploadedMetadata = output.blob
```

Use the returned metadata when creating or updating a record that
references the image.

- Important: The PDS initially stores uploaded blobs temporarily. Create or update a record that references the blob before the server removes the unreferenced file.

## Work with legacy blob references

Earlier versions of the AT Protocol represented blobs using a CID and a MIME type. These references didn't include the size of the file.

ATProtoKit decodes both modern and legacy references into ``BlobMetadata``. You can access the CID through ``BlobMetadata/reference`` regardless of the original representation.

To determine whether a record contains a legacy reference, check ``BlobMetadata/isLegacy``.

```swift
// Determine whether the record contains a legacy blob reference.
if metadata.isLegacy {
    print("The record doesn't specify the size of the blob.")
}
```

When you encode metadata decoded from a record, ATProtoKit preserves the original representation.

## Encode a downloaded blob

``ATBlob`` conforms to `Codable` when its underlying storage type also conforms to `Codable`.

For example, you can use `JSONEncoder` and `JSONDecoder` to preserve a downloaded blob together with its metadata.

```swift
// Encode the downloaded blob.
let encoded = try JSONEncoder().encode(blob)

// Restore its metadata and binary contents.
let restored = try JSONDecoder().decode(
    ATBlob<Data>.self,
    from: encoded
)
```

If the downloaded blob doesn't have a MIME type, ATProtoKit encodes its CID alongside its binary contents. When decoding the blob, ATProtoKit reconstructs its metadata using the CID and the number of decoded bytes.

A blob reference in an AT Protocol record requires a MIME type. Attempting to encode an instance of ``BlobMetadata`` without one throws an `EncodingError`.

## See Also

- ``ATBlob``
- ``BlobMetadata``
- ``ATBlobDownloading``
- ``ATProtoKit/getBlob(from:cid:)``
- ``ATProtoKit/uploadBlob(_:contentType:)``
- [Blobs — AT Protocol Specification](https://atproto.com/specs/blob)
