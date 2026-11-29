import AppKit

func render(_ px: Int) -> Data {
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: px, pixelsHigh: px,
                               bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
                               colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    let s = CGFloat(px)
    let rect = NSRect(x: 0, y: 0, width: s, height: s)

    // teal background
    let bg = NSBezierPath(roundedRect: rect.insetBy(dx: s * 0.04, dy: s * 0.04), xRadius: s * 0.22, yRadius: s * 0.22)
    NSGradient(starting: NSColor(red: 0.06, green: 0.50, blue: 0.48, alpha: 1),
               ending: NSColor(red: 0.02, green: 0.22, blue: 0.26, alpha: 1))!.draw(in: bg, angle: -90)

    // cream crescent
    let cream = NSColor(red: 1.0, green: 0.96, blue: 0.84, alpha: 1)
    let moon = NSBezierPath(ovalIn: NSRect(x: s * 0.24, y: s * 0.44, width: s * 0.52, height: s * 0.52))
    let cut = NSBezierPath(ovalIn: NSRect(x: s * 0.36, y: s * 0.50, width: s * 0.46, height: s * 0.46))
    NSGraphicsContext.saveGraphicsState()
    moon.addClip()
    let p = NSBezierPath(rect: rect)
    p.append(cut)
    p.windingRule = .evenOdd
    cream.setFill()
    p.fill()
    NSGraphicsContext.restoreGraphicsState()

    // sprout: stem + two leaves
    let green = NSColor(red: 0.55, green: 0.90, blue: 0.45, alpha: 1)
    green.setFill()
    NSBezierPath(roundedRect: NSRect(x: s * 0.485, y: s * 0.14, width: s * 0.03, height: s * 0.30), xRadius: s * 0.015, yRadius: s * 0.015).fill()

    func leaf(_ cx: CGFloat, _ cy: CGFloat, _ angle: CGFloat) {
        let w = s * 0.20, h = s * 0.09
        let path = NSBezierPath(ovalIn: NSRect(x: -w / 2, y: -h / 2, width: w, height: h))
        var t = AffineTransform()
        t.translate(x: cx * s, y: cy * s)
        t.rotate(byDegrees: angle)
        path.transform(using: t)
        green.setFill()
        path.fill()
    }
    leaf(0.40, 0.40, 30)
    leaf(0.60, 0.36, -30)

    NSGraphicsContext.restoreGraphicsState()
    return rep.representation(using: .png, properties: [:])!
}

let out = CommandLine.arguments[1]
try? FileManager.default.createDirectory(atPath: out, withIntermediateDirectories: true)
let sizes: [(String, Int)] = [
    ("icon_16x16", 16), ("icon_16x16@2x", 32), ("icon_32x32", 32), ("icon_32x32@2x", 64),
    ("icon_128x128", 128), ("icon_128x128@2x", 256), ("icon_256x256", 256), ("icon_256x256@2x", 512),
    ("icon_512x512", 512), ("icon_512x512@2x", 1024)
]
for (name, px) in sizes {
    try! render(px).write(to: URL(fileURLWithPath: "\(out)/\(name).png"))
}
