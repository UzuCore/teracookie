package com.gajae.teraboxhelper;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.util.AttributeSet;
import android.view.View;

/**
 * Circular progress ring for the home screen.
 *
 * Android has no built-in determinate ring that can be given a gradient, so this
 * draws one: a flat track underneath and the progress arc on top, sweeping
 * clockwise from twelve o'clock.
 *
 * Colours are cached per night-mode and refreshed when the mode changes, so a
 * light/dark switch is picked up without rebuilding the view and without calling
 * getIdentifier/getColor on every frame.
 */
public class RingGaugeView extends View {

    private static final float STROKE_DP = 11f;

    private final Paint track = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint arc = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF box = new RectF();

    private int current;
    private int target = 200;

    // Palette and gradient are reused until the night mode or the view size
    // changes. Reading colors by resource name and building a shader on every
    // draw was measurable on the home screen.
    private int paletteUiMode = -1;
    private int trackColor;
    private int accentColor;
    private int accentEndColor;
    private LinearGradient gradient;
    private float gradientLeft;
    private float gradientTop;
    private float gradientRight;
    private float gradientBottom;

    public RingGaugeView(Context c) {
        super(c);
        init();
    }

    public RingGaugeView(Context c, AttributeSet a) {
        super(c, a);
        init();
    }

    public RingGaugeView(Context c, AttributeSet a, int s) {
        super(c, a, s);
        init();
    }

    private void init() {
        float w = STROKE_DP * getResources().getDisplayMetrics().density;
        track.setStyle(Paint.Style.STROKE);
        track.setStrokeWidth(w);
        arc.setStyle(Paint.Style.STROKE);
        arc.setStrokeWidth(w);
        arc.setStrokeCap(Paint.Cap.ROUND);
    }

    /**
     * Sets the numbers the ring represents.
     *
     * @param current rounds done; clamped to the target so the arc cannot overshoot
     * @param target  goal; ignored when not positive, which keeps a bad read from
     *                wiping out a good one
     */
    public void setProgress(int current, int target) {
        if (target > 0) {
            this.target = target;
        }
        this.current = Math.max(0, Math.min(current, this.target));
        invalidate();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);

        float stroke = track.getStrokeWidth();
        float pad = stroke / 2f + 1f;
        box.set(pad, pad, getWidth() - pad, getHeight() - pad);
        if (box.width() <= 0 || box.height() <= 0) {
            return;
        }

        refreshPalette();
        track.setColor(trackColor);
        canvas.drawArc(box, 0f, 360f, false, track);

        if (current <= 0) {
            return;
        }
        // Gradient across the ring's own box, so the sweep shifts hue as it grows.
        if (gradient == null
                || box.left != gradientLeft || box.top != gradientTop
                || box.right != gradientRight || box.bottom != gradientBottom) {
            gradient = new LinearGradient(
                    box.left, box.top, box.right, box.bottom,
                    accentColor, accentEndColor, Shader.TileMode.CLAMP);
            gradientLeft = box.left;
            gradientTop = box.top;
            gradientRight = box.right;
            gradientBottom = box.bottom;
        }
        arc.setShader(gradient);
        float sweep = 360f * current / target;
        canvas.drawArc(box, -90f, sweep, false, arc);
    }

    private void refreshPalette() {
        int mode = getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK;
        if (mode == paletteUiMode) {
            return;
        }
        paletteUiMode = mode;
        Context c = getContext();
        trackColor = Automation.track(c);
        accentColor = Automation.accent(c);
        accentEndColor = Automation.color(c, "tj_accent_end", Automation.ok(c));
        gradient = null;
    }
}
