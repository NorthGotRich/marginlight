#!/usr/bin/env swift
import AppKit

// Full-bleed for the app bundle (macOS masks it); rounded for the README.
let args = Array(CommandLine.arguments.dropFirst())
let output = URL(fileURLWithPath: args.first ?? "icon-1024.png")
let badge = args.dropFirst().contains("--badge")
let size = badge ? 320 : 1024
let canvas: CGFloat = 1024
let bounds = CGRect(x: 0, y: 0, width: canvas, height: canvas)

func color(_ rgb: UInt32) -> NSColor {
    NSColor(srgbRed: CGFloat((rgb >> 16) & 255) / 255,
            green: CGFloat((rgb >> 8) & 255) / 255,
            blue: CGFloat(rgb & 255) / 255, alpha: 1)
}

let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: size, pixelsHigh: size,
    bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
    colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
rep.size = NSSize(width: canvas, height: canvas)
NSGraphicsContext.saveGraphicsState()
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
NSGraphicsContext.current!.cgContext.clear(bounds)

if badge {
    NSBezierPath(roundedRect: bounds.insetBy(dx: 12, dy: 12), xRadius: 224, yRadius: 224).addClip()
}
NSGradient(starting: color(0x192E37), ending: color(0x0A141B))!.draw(in: bounds, angle: -64)

func stroke(_ rgb: UInt32, width: CGFloat, make: (NSBezierPath) -> Void) {
    let path = NSBezierPath()
    path.lineCapStyle = .round
    path.lineJoinStyle = .round
    path.lineWidth = width
    make(path)
    color(rgb).setStroke()
    path.stroke()
}

// A screen edge obscured where the ink crosses outside it.
stroke(0xB1D5CD, width: 40) { path in
    path.move(to: CGPoint(x: 260, y: 427))
    path.line(to: CGPoint(x: 260, y: 680))
    path.curve(to: CGPoint(x: 323, y: 743), controlPoint1: CGPoint(x: 260, y: 715), controlPoint2: CGPoint(x: 288, y: 743))
    path.line(to: CGPoint(x: 570, y: 743))
    path.move(to: CGPoint(x: 388, y: 282))
    path.line(to: CGPoint(x: 704, y: 282))
    path.curve(to: CGPoint(x: 767, y: 345), controlPoint1: CGPoint(x: 739, y: 282), controlPoint2: CGPoint(x: 767, y: 310))
    path.line(to: CGPoint(x: 767, y: 493))
}

stroke(0x80F4C1, width: 70) { path in
    path.move(to: CGPoint(x: 225, y: 283))
    path.curve(to: CGPoint(x: 466, y: 473), controlPoint1: CGPoint(x: 328, y: 313), controlPoint2: CGPoint(x: 334, y: 449))
    path.curve(to: CGPoint(x: 752, y: 700), controlPoint1: CGPoint(x: 604, y: 496), controlPoint2: CGPoint(x: 617, y: 528))
    path.move(to: CGPoint(x: 613, y: 679))
    path.line(to: CGPoint(x: 752, y: 700))
    path.line(to: CGPoint(x: 739, y: 559))
}

NSGraphicsContext.restoreGraphicsState()
try rep.representation(using: .png, properties: [:])!.write(to: output)
