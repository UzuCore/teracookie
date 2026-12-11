package com.gajae.teraboxhelper;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.view.View;

/**
 * The tap marker: a red ring and a red X, drawn only with lines.
 *
 * User request, 2026-12-10:
 *
 *     마커는 빨간 동그리미에 하얀 보더 하지말고 빨간 동그라미에 가운데 x가
 *     들어있고 원과 이어지는걸로 라인은 눈에 잘들어오게 하고
 *
 * and then:
 *
 *     내가말한건 채색없이 그냥 빨간색 선으로만 이루어진 원형과X야
 *
 * So the marker is not a filled disc and has no white border: it is a red
 * circle outline plus a red X, both stroked, with the X arms reaching the
 * circle so the two read as one shape. 4dp round caps keep it legible over
 * both dark ad artwork and a bright page.
 *
 * The view is created by TouchMarker$Show, which lives only in the decoded smali
 * tree; this class is generated into smali by build-helpers.ps1.
 */
public final class TouchMarkView extends View {
    private final Paint red = new Paint(Paint.ANTI_ALIAS_FLAG);

    public TouchMarkView(Context context) {
        super(context);
        red.setStyle(Paint.Style.STROKE);
        red.setStrokeCap(Paint.Cap.ROUND);
        red.setColor(0xffff3020);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        float density = getResources().getDisplayMetrics().density;
        float cx = getWidth() / 2f;
        float cy = getHeight() / 2f;
        float stroke = 4f * density;
        red.setStrokeWidth(stroke);

        // Keep the ring's outer edge inside the 32dp window.
        float radius = Math.min(getWidth(), getHeight()) / 2f - stroke / 2f;
        canvas.drawCircle(cx, cy, radius, red);

        // The arms end on the ring's centre line, so the round caps overlap the
        // circle and the X looks joined to it rather than floating inside.
        float offset = radius * 0.70710678f;
        canvas.drawLine(cx - offset, cy - offset, cx + offset, cy + offset, red);
        canvas.drawLine(cx - offset, cy + offset, cx + offset, cy - offset, red);
    }
}
