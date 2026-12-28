// Generate App Icon MeatWise (iOS + Android) dari logo resmi
// `assets/images/logo/logo_meatwise.png`.
//
// Jalankan dari root proyek:
//   xcrun swift tool/generate_app_icons.swift
//
// Desain:
//  * Latar #000000 solid dari ujung ke ujung, PNG tanpa alpha
//    (iOS & Android legacy `ic_launcher.png`).
//  * Logo PNG asli (tidak digambar ulang), skala seragam sehingga rasio
//    aspeknya tetap. Posisi di tengah berdasarkan bounding box tulisan.
//  * Lebar tulisan = 850/1024 kanvas (± 83%, margin kiri-kanan ± 8,5%).
//  * Android adaptive (API 26+): foreground transparan; tulisan selebar
//    mungkin (maks. 62% kanvas) dengan SELURUH piksel hasil render (termasuk
//    anti-aliasing) tetap di dalam safe zone lingkaran 66dp dari kanvas
//    108dp, diukur langsung di setiap density. Latar adaptive memakai
//    `@color/ic_launcher_background` (#000000).

import CoreGraphics
import Foundation
import ImageIO
import UniformTypeIdentifiers

let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let logoURL = root.appendingPathComponent("assets/images/logo/logo_meatwise.png")
let iosDir = root.appendingPathComponent("ios/Runner/Assets.xcassets/AppIcon.appiconset")
let resDir = root.appendingPathComponent("android/app/src/main/res")

let iconInkWidth = 850.0 / 1024.0     // lebar tulisan pada ikon persegi
let adaptiveMaxInkWidth = 0.62        // batas lebar tulisan foreground adaptive
let adaptiveSafeRadius = 33.0 / 108.0 // safe zone: lingkaran 66dp di kanvas 108dp
let inkAlphaThreshold: UInt8 = 12     // alpha > nilai ini dihitung sebagai tinta

let sRGB = CGColorSpace(name: CGColorSpace.sRGB)!
let androidDensities: [(name: String, factor: Double)] = [
  ("mdpi", 1), ("hdpi", 1.5), ("xhdpi", 2), ("xxhdpi", 3), ("xxxhdpi", 4),
]

func fail(_ message: String) -> Never {
  FileHandle.standardError.write(("ERROR: " + message + "\n").data(using: .utf8)!)
  exit(1)
}

// MARK: - Pixel helper

/// Salin gambar ke buffer RGBA premultiplied (baris 0 = baris paling atas).
func rgbaPixels(_ image: CGImage) -> (bytes: [UInt8], rowBytes: Int) {
  let rowBytes = image.width * 4
  var bytes = [UInt8](repeating: 0, count: rowBytes * image.height)
  let ctx = CGContext(
    data: &bytes, width: image.width, height: image.height, bitsPerComponent: 8,
    bytesPerRow: rowBytes, space: sRGB,
    bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
  ctx.draw(image, in: CGRect(x: 0, y: 0, width: image.width, height: image.height))
  return (bytes, rowBytes)
}

/// Jarak terjauh (pojok piksel) piksel tinta dari pusat kanvas, dalam piksel.
func furthestInkRadius(_ image: CGImage) -> Double {
  let (bytes, rowBytes) = rgbaPixels(image)
  let cx = Double(image.width) / 2, cy = Double(image.height) / 2
  var maxR2 = 0.0
  for y in 0..<image.height {
    for x in 0..<image.width where bytes[y * rowBytes + x * 4 + 3] > inkAlphaThreshold {
      let dx = max(abs(Double(x) - cx), abs(Double(x + 1) - cx))
      let dy = max(abs(Double(y) - cy), abs(Double(y + 1) - cy))
      maxR2 = max(maxR2, dx * dx + dy * dy)
    }
  }
  return maxR2.squareRoot()
}

// MARK: - Logo

struct Logo {
  let image: CGImage
  /// Bounding box tinta dalam piksel sumber (origin kiri-atas).
  let ink: CGRect
  /// Jarak sudut piksel tinta terjauh dari pusat bounding box (piksel sumber).
  let maxInkRadius: Double
}

func loadLogo() -> Logo {
  guard let source = CGImageSourceCreateWithURL(logoURL as CFURL, nil),
    let image = CGImageSourceCreateImageAtIndex(source, 0, nil)
  else { fail("Logo tidak ditemukan: \(logoURL.path)") }

  let w = image.width, h = image.height
  let (bytes, rowBytes) = rgbaPixels(image)

  var minX = w, minY = h, maxX = -1, maxY = -1
  for y in 0..<h {
    for x in 0..<w where bytes[y * rowBytes + x * 4 + 3] > inkAlphaThreshold {
      minX = min(minX, x); maxX = max(maxX, x)
      minY = min(minY, y); maxY = max(maxY, y)
    }
  }
  guard maxX >= minX else { fail("Logo kosong (tidak ada piksel tinta)") }
  let ink = CGRect(x: minX, y: minY, width: maxX - minX + 1, height: maxY - minY + 1)

  var maxRadius2 = 0.0
  for y in minY...maxY {
    for x in minX...maxX where bytes[y * rowBytes + x * 4 + 3] > inkAlphaThreshold {
      let dx = max(abs(Double(x) - ink.midX), abs(Double(x + 1) - ink.midX))
      let dy = max(abs(Double(y) - ink.midY), abs(Double(y + 1) - ink.midY))
      maxRadius2 = max(maxRadius2, dx * dx + dy * dy)
    }
  }
  return Logo(image: image, ink: ink, maxInkRadius: maxRadius2.squareRoot())
}

// MARK: - Render

/// Turunkan resolusi bertahap (maks. 2x per langkah) agar hasil kecil tetap
/// halus tanpa aliasing. Geometri akhir tidak berubah karena rect tujuan
/// selalu dihitung dari ukuran logo asli.
func sourceImage(_ image: CGImage, forScale scale: Double) -> CGImage {
  var current = image
  while Double(image.width) * scale / Double(current.width) < 0.5 {
    let w = max(1, (current.width + 1) / 2), h = max(1, (current.height + 1) / 2)
    let ctx = CGContext(
      data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: 0,
      space: sRGB, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    ctx.interpolationQuality = .high
    ctx.draw(current, in: CGRect(x: 0, y: 0, width: w, height: h))
    current = ctx.makeImage()!
  }
  return current
}

func render(_ logo: Logo, size n: Int, inkWidth fraction: Double, opaque: Bool) -> CGImage {
  let bitmapInfo = opaque
    ? CGImageAlphaInfo.noneSkipLast.rawValue  // RGB tanpa alpha
    : CGImageAlphaInfo.premultipliedLast.rawValue
  let ctx = CGContext(
    data: nil, width: n, height: n, bitsPerComponent: 8, bytesPerRow: 0,
    space: sRGB, bitmapInfo: bitmapInfo)!
  let canvas = CGRect(x: 0, y: 0, width: n, height: n)
  if opaque {
    ctx.setFillColor(CGColor(srgbRed: 0, green: 0, blue: 0, alpha: 1))
    ctx.fill(canvas)
  } else {
    ctx.clear(canvas)
  }

  // Skala seragam: tulisan selebar `fraction` kanvas, pusat tinta = pusat kanvas.
  let scale = fraction * Double(n) / Double(logo.ink.width)
  let height = Double(logo.image.height)
  let rect = CGRect(
    x: Double(n) / 2 - logo.ink.midX * scale,
    y: Double(n) / 2 - (height - logo.ink.midY) * scale,
    width: Double(logo.image.width) * scale,
    height: height * scale)
  ctx.interpolationQuality = .high
  ctx.draw(sourceImage(logo.image, forScale: scale), in: rect)
  return ctx.makeImage()!
}

func writePNG(_ image: CGImage, to url: URL) {
  guard let dest = CGImageDestinationCreateWithURL(
    url as CFURL, UTType.png.identifier as CFString, 1, nil)
  else { fail("Tidak bisa menulis \(url.path)") }
  CGImageDestinationAddImage(dest, image, nil)
  guard CGImageDestinationFinalize(dest) else { fail("Gagal menulis \(url.path)") }
}

// MARK: - iOS sizes dari Contents.json

struct AppIconContents: Decodable {
  struct Entry: Decodable {
    let size: String
    let scale: String
    let filename: String?
  }
  let images: [Entry]
}

func iosIconSizes() -> [(filename: String, pixels: Int)] {
  let url = iosDir.appendingPathComponent("Contents.json")
  guard let data = try? Data(contentsOf: url),
    let contents = try? JSONDecoder().decode(AppIconContents.self, from: data)
  else { fail("Contents.json tidak terbaca: \(url.path)") }

  var sizes: [String: Int] = [:]
  for entry in contents.images {
    guard let filename = entry.filename,
      let points = Double(entry.size.split(separator: "x")[0]),
      let factor = Double(entry.scale.dropLast())
    else { continue }
    let pixels = Int((points * factor).rounded())
    if let existing = sizes[filename], existing != pixels {
      fail("\(filename) dipakai untuk dua ukuran berbeda (\(existing) & \(pixels))")
    }
    sizes[filename] = pixels
  }
  return sizes.map { ($0.key, $0.value) }.sorted { $0.pixels < $1.pixels }
}

// MARK: - Main

let logo = loadLogo()

// Mulai dari perkiraan geometris, lalu kecilkan 0,1% per langkah sampai
// foreground di SEMUA density (sudah termasuk anti-aliasing) muat di safe zone.
var adaptiveInkWidth = min(
  adaptiveMaxInkWidth, adaptiveSafeRadius * Double(logo.ink.width) / logo.maxInkRadius)
var foregrounds: [CGImage] = []
while true {
  foregrounds = androidDensities.map {
    render(logo, size: Int(108 * $0.factor), inkWidth: adaptiveInkWidth, opaque: false)
  }
  let fits = foregrounds.allSatisfy {
    furthestInkRadius($0) <= adaptiveSafeRadius * Double($0.width)
  }
  if fits { break }
  adaptiveInkWidth -= 0.001
  if adaptiveInkWidth < 0.4 { fail("Logo tidak muat di safe zone adaptive icon") }
}

print(String(
  format: "Logo %dx%d px, tinta %.0fx%.0f px (rasio %.3f)",
  logo.image.width, logo.image.height, logo.ink.width, logo.ink.height,
  logo.ink.width / logo.ink.height))

for (filename, pixels) in iosIconSizes() {
  writePNG(
    render(logo, size: pixels, inkWidth: iconInkWidth, opaque: true),
    to: iosDir.appendingPathComponent(filename))
  print("iOS      \(filename)  \(pixels)x\(pixels)")
}

for (density, foreground) in zip(androidDensities, foregrounds) {
  let dir = resDir.appendingPathComponent("mipmap-\(density.name)")
  let legacy = Int(48 * density.factor)
  writePNG(
    render(logo, size: legacy, inkWidth: iconInkWidth, opaque: true),
    to: dir.appendingPathComponent("ic_launcher.png"))
  writePNG(foreground, to: dir.appendingPathComponent("ic_launcher_foreground.png"))
  print(String(
    format: "Android  mipmap-%@  ic_launcher %dpx, foreground %dpx (tinta terjauh %.1f / safe %.1f px)",
    density.name, legacy, foreground.width, furthestInkRadius(foreground),
    adaptiveSafeRadius * Double(foreground.width)))
}

print(String(
  format: "Lebar tulisan: ikon %.1f%%, adaptive foreground %.1f%% (safe zone 66dp)",
  iconInkWidth * 100, adaptiveInkWidth * 100))
