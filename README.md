# IvorInstrument

Musical instrument definitions.

[![Swift 6.3](https://img.shields.io/badge/Swift-6.3-orange.svg)](https://swift.org)
[![Platforms](https://img.shields.io/badge/platforms-iOS%20%7C%20macOS-lightgrey.svg)](https://developer.apple.com)
[![SwiftPM](https://img.shields.io/badge/SwiftPM-compatible-brightgreen.svg)](https://swift.org/package-manager/)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](https://github.com/eBardX/IvorInstrument/blob/main/LICENSE.md)

* [Overview](#overview)
* [Requirements](#requirements)
* [Installation](#installation)
    * [Swift Package Manager](#spm_installation)
* [Quick Start](#quick_start)
* [Documentation](#documentation)
* [Reference Documentation](#reference_documentation)
* [Credits](#credits)
* [License](#license)

## <a name="overview">Overview</a>

The IvorInstrument framework describes the instruments a piece of music is
written for: what each one is called, which family it belongs to, the MusicXML
standard sound it corresponds to, and the General MIDI program it sounds as by
default. A built-in catalog holds definitions of common orchestral, band,
keyboard, plucked-string, vocal and pitched-percussion instruments, ready to be
copied into a work.

It also holds the value types that describe a pedal harp: its strings, pedal
settings, muffles, and the thresholds used to check pedaling.

## <a name="requirements">Requirements</a>

* iOS 18.0+ / macOS 15.0+
* Swift 6.3 toolchain
* Swift 6 language mode

## <a name="installation">Installation</a>

### <a name="spm_installation">Swift Package Manager</a>

IvorInstrument is distributed exclusively through the [Swift Package Manager][spm].

To add IvorInstrument to a Swift package, add it to the `dependencies` in your
`Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/eBardX/IvorInstrument.git",
             .upToNextMajor(from: "0.1.0"))
]
```

Then add `IvorInstrument` to the dependencies of any target that uses it:

```swift
.target(name: "MyTarget",
        dependencies: [.product(name: "IvorInstrument",
                                package: "IvorInstrument")])
```

To add IvorInstrument to an Xcode project, choose **File ▸ Add Package
Dependencies…** and enter the repository URL:

```
https://github.com/eBardX/IvorInstrument.git
```

IvorInstrument depends on [IvorTiming][ivortiming], [IvorTuning][ivortuning]
and [XestiTools][xestitools]; the Swift Package Manager resolves them
automatically.

## <a name="quick_start">Quick Start</a>

Copy an instrument from the catalog, then adjust the copy:

```swift
import IvorInstrument

var clarinet = InstrumentCatalog.Entry.clarinetInBFlat.instrument()

clarinet.name                   // "Clarinet in B♭"
clarinet.isEdited               // false

clarinet.rename(to: "Clarinet 1")
clarinet.isEdited               // false: names don't count as edits
```

## <a name="documentation">Documentation</a>

* Every public declaration carries a DocC comment.

## <a name="reference_documentation">Reference Documentation</a>

Full [reference documentation][refdoc] is available courtesy of [DocC][docc].

## <a name="credits">Credits</a>

John Gary Pusey (ebardx@gmail.com)

## <a name="license">License</a>

IvorInstrument is available under [the MIT license][license].

[docc]:          https://www.swift.org/documentation/docc/
[ivortiming]:    https://github.com/eBardX/IvorTiming
[ivortuning]:    https://github.com/eBardX/IvorTuning
[license]:       https://github.com/eBardX/IvorInstrument/blob/main/LICENSE.md
[refdoc]:        https://eBardX.github.io/ivor-packages-docs/documentation/ivorinstrument
[spm]:           https://swift.org/package-manager/
[xestitools]:    https://github.com/eBardX/XestiTools
