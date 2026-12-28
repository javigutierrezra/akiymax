Add-Type -AssemblyName System.Drawing

$srcPath = "C:\Users\j.gutierrez\.gemini\antigravity\scratch\akimax\images\logo-akimax-original.png"
$dstEmblem = "C:\Users\j.gutierrez\.gemini\antigravity\scratch\akimax\images\logo-emblema.png"
$dstEmblemTrans = "C:\Users\j.gutierrez\.gemini\antigravity\scratch\akimax\images\logo-emblema-trans.png"
$dstHorizontal = "C:\Users\j.gutierrez\.gemini\antigravity\scratch\akimax\images\logo-akimax-horizontal.png"

$src = [System.Drawing.Bitmap]::FromFile($srcPath)
$cropRect = New-Object System.Drawing.Rectangle(150, 15, 724, 465)
$emblemBmp = New-Object System.Drawing.Bitmap($cropRect.Width, $cropRect.Height)
$g = [System.Drawing.Graphics]::FromImage($emblemBmp)
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
$g.DrawImage($src, (New-Object System.Drawing.Rectangle(0, 0, $cropRect.Width, $cropRect.Height)), $cropRect, [System.Drawing.GraphicsUnit]::Pixel)
$emblemBmp.Save($dstEmblem, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose()

# Create horizontal lockup with AKIMAX INGENIERÍA Y MAESTRANZA SPA
$hWidth = 880
$hHeight = 220
$hBmp = New-Object System.Drawing.Bitmap($hWidth, $hHeight)
$gh = [System.Drawing.Graphics]::FromImage($hBmp)
$gh.Clear([System.Drawing.Color]::White)
$gh.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$gh.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
$gh.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit

$destEmblemRect = New-Object System.Drawing.Rectangle(10, 10, 220, 200)
$gh.DrawImage($emblemBmp, $destEmblemRect)

$fontTitle = New-Object System.Drawing.Font("Arial", 58, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
$brushNavy = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(7, 27, 52))
$gh.DrawString("AKIMAX", $fontTitle, $brushNavy, 245, 48)

$fontSub = New-Object System.Drawing.Font("Arial", 16, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
$brushSub = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(7, 27, 52))
$gh.DrawString("INGENIERÍA Y MAESTRANZA SPA", $fontSub, $brushSub, 248, 125)

$hBmp.Save($dstHorizontal, [System.Drawing.Imaging.ImageFormat]::Png)

$gh.Dispose()
$hBmp.Dispose()
$emblemBmp.Dispose()
$src.Dispose()

Write-Output "Successfully updated logo-akimax-horizontal.png"
