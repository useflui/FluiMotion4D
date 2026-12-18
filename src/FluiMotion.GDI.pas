unit FluiMotion.GDI;

interface

uses
  Winapi.Windows,
  System.SysUtils,
  System.Math,
  Vcl.Graphics,
  Winapi.GDIPAPI,
  Winapi.GDIPOBJ,
  FluiMotion.Types;

type
  TFluiMotionGDI = class
  public
    class function CreateRoundedRectPath(const ARect: TGPRectF;
      ARadius: Single): TGPGraphicsPath;
    class function SampleRoundedRectPoint(const ARect: TGPRectF;
      ARadius, AFraction01: Single): TGPPointF;
    class procedure DrawBorderBeam(AGraphics: TGPGraphics;
      const ARectF: TGPRectF; ARadius, APhase01: Single;
      AColorStart, AColorEnd: TColor; ABeamWidth: Single = 2.6;
      ABeamLength: Single = 0.28; AGlowAlpha: Byte = 150);
    class procedure DrawClickRipple(AGraphics: TGPGraphics;
      AClipPath: TGPGraphicsPath; AOriginX, AOriginY, AProgress01,
      AMaxRadius: Single; AColor: TColor; ABaseAlpha: Byte = 95);
    class procedure DrawShimmerSweep(AGraphics: TGPGraphics;
      AClipPath: TGPGraphicsPath; const ARectF: TGPRectF; AProgress01: Single;
      AColor: TColor = clWhite; AAlpha: Byte = 115);
    class procedure DrawCursorSpotlight(AGraphics: TGPGraphics;
      AClipPath: TGPGraphicsPath; ACursorX, ACursorY, ARadius: Single;
      AColor: TColor; AAlpha: Byte = 72);
  end;

implementation

{ TFluiMotionGDI }

class function TFluiMotionGDI.CreateRoundedRectPath(const ARect: TGPRectF;
  ARadius: Single): TGPGraphicsPath;
var
  LR: Single;
  LDiam: Single;
  LRight: Single;
  LBottom: Single;
begin
  Result := TGPGraphicsPath.Create;
  if (ARect.Width <= 0.1) or (ARect.Height <= 0.1) then
    Exit;

  LR := Max(0.0, Min(ARadius, Min(ARect.Width, ARect.Height) * 0.5));
  if LR <= 0.5 then
  begin
    Result.AddRectangle(ARect);
    Exit;
  end;

  LDiam := LR * 2.0;
  LRight := ARect.X + ARect.Width;
  LBottom := ARect.Y + ARect.Height;

  Result.AddArc(ARect.X, ARect.Y, LDiam, LDiam, 180.0, 90.0);
  Result.AddArc(LRight - LDiam, ARect.Y, LDiam, LDiam, 270.0, 90.0);
  Result.AddArc(LRight - LDiam, LBottom - LDiam, LDiam, LDiam, 0.0, 90.0);
  Result.AddArc(ARect.X, LBottom - LDiam, LDiam, LDiam, 90.0, 90.0);
  Result.CloseFigure;
end;

class function TFluiMotionGDI.SampleRoundedRectPoint(const ARect: TGPRectF;
  ARadius, AFraction01: Single): TGPPointF;
var
  LR: Single;
  LTopLen: Single;
  LRightLen: Single;
  LArcLen: Single;
  LPerim: Single;
  LF: Single;
  LD: Single;
  LAng: Single;
  LX0, LY0, LX1, LY1: Single;
begin
  LR := Max(0.0, Min(ARadius, Min(ARect.Width, ARect.Height) * 0.5));
  LTopLen := Max(0.0, ARect.Width - 2.0 * LR);
  LRightLen := Max(0.0, ARect.Height - 2.0 * LR);
  LArcLen := (Pi * 0.5) * LR;
  LPerim := 2.0 * LTopLen + 2.0 * LRightLen + 4.0 * LArcLen;

  if LPerim <= 0.001 then
  begin
    Result := MakePoint(ARect.X, ARect.Y);
    Exit;
  end;

  LF := Frac(AFraction01);
  if LF < 0.0 then
    LF := LF + 1.0;

  LD := LF * LPerim;
  LX0 := ARect.X;
  LY0 := ARect.Y;
  LX1 := ARect.X + ARect.Width;
  LY1 := ARect.Y + ARect.Height;

  // 1. Topo reto (esquerda -> direita)
  if LD <= LTopLen then
  begin
    Result := MakePoint(LX0 + LR + LD, LY0);
    Exit;
  end;
  LD := LD - LTopLen;

  // 2. Arco superior direito (-90° -> 0°)
  if (LArcLen > 0.0) and (LD <= LArcLen) then
  begin
    LAng := -Pi * 0.5 + (LD / LArcLen) * (Pi * 0.5);
    Result := MakePoint((LX1 - LR) + Cos(LAng) * LR, (LY0 + LR) + Sin(LAng) * LR);
    Exit;
  end;
  LD := LD - LArcLen;

  // 3. Direita reto (cima -> baixo)
  if LD <= LRightLen then
  begin
    Result := MakePoint(LX1, LY0 + LR + LD);
    Exit;
  end;
  LD := LD - LRightLen;

  // 4. Arco inferior direito (0° -> 90°)
  if (LArcLen > 0.0) and (LD <= LArcLen) then
  begin
    LAng := (LD / LArcLen) * (Pi * 0.5);
    Result := MakePoint((LX1 - LR) + Cos(LAng) * LR, (LY1 - LR) + Sin(LAng) * LR);
    Exit;
  end;
  LD := LD - LArcLen;

  // 5. Base reto (direita -> esquerda)
  if LD <= LTopLen then
  begin
    Result := MakePoint(LX1 - LR - LD, LY1);
    Exit;
  end;
  LD := LD - LTopLen;

  // 6. Arco inferior esquerdo (90° -> 180°)
  if (LArcLen > 0.0) and (LD <= LArcLen) then
  begin
    LAng := Pi * 0.5 + (LD / LArcLen) * (Pi * 0.5);
    Result := MakePoint((LX0 + LR) + Cos(LAng) * LR, (LY1 - LR) + Sin(LAng) * LR);
    Exit;
  end;
  LD := LD - LArcLen;

  // 7. Esquerda reto (baixo -> cima)
  if LD <= LRightLen then
  begin
    Result := MakePoint(LX0, LY1 - LR - LD);
    Exit;
  end;
  LD := LD - LRightLen;

  // 8. Arco superior esquerdo (180° -> 270°)
  if LArcLen > 0.0 then
  begin
    LAng := Pi + EnsureRange(LD / LArcLen, 0.0, 1.0) * (Pi * 0.5);
    Result := MakePoint((LX0 + LR) + Cos(LAng) * LR, (LY0 + LR) + Sin(LAng) * LR);
  end
  else
    Result := MakePoint(LX0 + LR, LY0);
end;

class procedure TFluiMotionGDI.DrawBorderBeam(AGraphics: TGPGraphics;
  const ARectF: TGPRectF; ARadius, APhase01: Single;
  AColorStart, AColorEnd: TColor; ABeamWidth, ABeamLength: Single;
  AGlowAlpha: Byte);
const
  SEGMENTS = 56;
var
  I: Integer;
  LPts: array[0..SEGMENTS] of TGPPointF;
  LLen: Single;
  LU: Single;
  LTaper: Single;
  LSegColor: TColor;
  LCoreColor: TColor;
  LHaloPen: TGPPen;
  LAuraPen: TGPPen;
  LCorePen: TGPPen;
  LHaloAlpha: Byte;
  LAuraAlpha: Byte;
  LCoreAlpha: Byte;
begin
  if (AGraphics = nil) or (ARectF.Width <= 4.0) or (ARectF.Height <= 4.0) then
    Exit;

  LLen := EnsureRange(ABeamLength, 0.05, 0.92);

  for I := 0 to SEGMENTS do
  begin
    LU := I / SEGMENTS;
    LPts[I] := SampleRoundedRectPoint(ARectF, ARadius, APhase01 - LLen * (1.0 - LU));
  end;

  LHaloPen := TGPPen.Create(MakeColor(0, 255, 255, 255), ABeamWidth * 3.4);
  LAuraPen := TGPPen.Create(MakeColor(0, 255, 255, 255), ABeamWidth * 1.85);
  LCorePen := TGPPen.Create(MakeColor(0, 255, 255, 255), ABeamWidth);
  try
    LHaloPen.SetStartCap(LineCapRound);
    LHaloPen.SetEndCap(LineCapRound);
    LAuraPen.SetStartCap(LineCapRound);
    LAuraPen.SetEndCap(LineCapRound);
    LCorePen.SetStartCap(LineCapRound);
    LCorePen.SetEndCap(LineCapRound);

    for I := 0 to SEGMENTS - 1 do
    begin
      LU := (I + 0.5) / SEGMENTS;
      // Cauda suave que cresce até a cabeça luminosa com ponta macia
      if LU < 0.88 then
        LTaper := Power(LU / 0.88, 1.55)
      else
        LTaper := 1.0 - ((LU - 0.88) / 0.12) * 0.28;

      LSegColor := FluiLerpColor(AColorStart, AColorEnd, LU);

      // 1. Halo externo difuso
      LHaloAlpha := FluiClampByte(Round(AGlowAlpha * 0.28 * LTaper));
      if LHaloAlpha > 2 then
      begin
        LHaloPen.SetColor(FluiColorToGDIP(LSegColor, LHaloAlpha));
        AGraphics.DrawLine(LHaloPen, LPts[I], LPts[I + 1]);
      end;

      // 2. Aura intermediária vibrante
      LAuraAlpha := FluiClampByte(Round(AGlowAlpha * 0.68 * LTaper));
      if LAuraAlpha > 2 then
      begin
        LAuraPen.SetColor(FluiColorToGDIP(LSegColor, LAuraAlpha));
        AGraphics.DrawLine(LAuraPen, LPts[I], LPts[I + 1]);
      end;

      // 3. Núcleo brilhante nítido (clareado na cabeça do feixe)
      if LU > 0.72 then
        LCoreColor := FluiLerpColor(LSegColor, clWhite, (LU - 0.72) * 1.8)
      else
        LCoreColor := LSegColor;

      LCoreAlpha := FluiClampByte(Round(255.0 * LTaper));
      if LCoreAlpha > 2 then
      begin
        LCorePen.SetColor(FluiColorToGDIP(LCoreColor, LCoreAlpha));
        AGraphics.DrawLine(LCorePen, LPts[I], LPts[I + 1]);
      end;
    end;
  finally
    LCorePen.Free;
    LAuraPen.Free;
    LHaloPen.Free;
  end;
end;

class procedure TFluiMotionGDI.DrawClickRipple(AGraphics: TGPGraphics;
  AClipPath: TGPGraphicsPath; AOriginX, AOriginY, AProgress01,
  AMaxRadius: Single; AColor: TColor; ABaseAlpha: Byte);
var
  LState: GraphicsState;
  LP: Single;
  LR: Single;
  LAlpha: Byte;
  LRingAlpha: Byte;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
begin
  if (AGraphics = nil) or (AProgress01 <= 0.0) or (AProgress01 >= 1.0) then
    Exit;

  LP := TFluiEaseEvaluator.Evaluate(feOutCubic, AProgress01);
  LR := Max(2.0, AMaxRadius * LP);
  LAlpha := FluiClampByte(Round(ABaseAlpha * (1.0 - AProgress01)));
  LRingAlpha := FluiClampByte(Round(Min(255, Integer(ABaseAlpha) + 45) * (1.0 - AProgress01)));

  if LAlpha < 2 then
    Exit;

  LState := AGraphics.Save;
  try
    if AClipPath <> nil then
      AGraphics.SetClip(AClipPath, CombineModeIntersect);

    LBrush := TGPSolidBrush.Create(FluiColorToGDIP(AColor, LAlpha));
    try
      AGraphics.FillEllipse(LBrush, AOriginX - LR, AOriginY - LR, LR * 2.0, LR * 2.0);
    finally
      LBrush.Free;
    end;

    LPen := TGPPen.Create(FluiColorToGDIP(AColor, LRingAlpha), 1.5);
    try
      AGraphics.DrawEllipse(LPen, AOriginX - LR, AOriginY - LR, LR * 2.0, LR * 2.0);
    finally
      LPen.Free;
    end;
  finally
    AGraphics.Restore(LState);
  end;
end;

class procedure TFluiMotionGDI.DrawShimmerSweep(AGraphics: TGPGraphics;
  AClipPath: TGPGraphicsPath; const ARectF: TGPRectF; AProgress01: Single;
  AColor: TColor; AAlpha: Byte);
var
  LState: GraphicsState;
  LBandW: Single;
  LBandX: Single;
  LRect: TGPRectF;
  LBrush: TGPLinearGradientBrush;
begin
  if (AGraphics = nil) or (AProgress01 < 0.0) or (AProgress01 > 1.0) then
    Exit;
  if (ARectF.Width <= 4.0) or (ARectF.Height <= 4.0) then
    Exit;

  LState := AGraphics.Save;
  try
    if AClipPath <> nil then
      AGraphics.SetClip(AClipPath, CombineModeIntersect);

    LBandW := Max(54.0, ARectF.Width * 0.42);
    LBandX := ARectF.X - LBandW + (ARectF.Width + LBandW * 2.0) * AProgress01;
    LRect := MakeRect(LBandX, ARectF.Y - 4.0, LBandW, ARectF.Height + 8.0);

    LBrush := TGPLinearGradientBrush.Create(
      LRect,
      FluiColorToGDIP(AColor, 0),
      FluiColorToGDIP(AColor, AAlpha),
      20.0,
      False
    );
    try
      LBrush.SetBlendTriangularShape(0.5, 1.0);
      AGraphics.FillRectangle(LBrush, LRect);
    finally
      LBrush.Free;
    end;
  finally
    AGraphics.Restore(LState);
  end;
end;

class procedure TFluiMotionGDI.DrawCursorSpotlight(AGraphics: TGPGraphics;
  AClipPath: TGPGraphicsPath; ACursorX, ACursorY, ARadius: Single;
  AColor: TColor; AAlpha: Byte);
var
  LState: GraphicsState;
  LR: Single;
  LSpotPath: TGPGraphicsPath;
  LBrush: TGPPathGradientBrush;
  LSurround: array[0..0] of TGPColor;
  LCount: Integer;
begin
  if (AGraphics = nil) or (ARadius <= 2.0) or (AAlpha = 0) then
    Exit;

  LR := ARadius;
  LState := AGraphics.Save;
  try
    if AClipPath <> nil then
      AGraphics.SetClip(AClipPath, CombineModeIntersect);

    LSpotPath := TGPGraphicsPath.Create;
    try
      LSpotPath.AddEllipse(ACursorX - LR, ACursorY - LR, LR * 2.0, LR * 2.0);
      LBrush := TGPPathGradientBrush.Create(LSpotPath);
      try
        LBrush.SetCenterPoint(MakePoint(ACursorX, ACursorY));
        LBrush.SetCenterColor(FluiColorToGDIP(AColor, AAlpha));
        LSurround[0] := FluiColorToGDIP(AColor, 0);
        LCount := 1;
        LBrush.SetSurroundColors(@LSurround[0], LCount);
        AGraphics.FillPath(LBrush, LSpotPath);
      finally
        LBrush.Free;
      end;
    finally
      LSpotPath.Free;
    end;
  finally
    AGraphics.Restore(LState);
  end;
end;

end.
