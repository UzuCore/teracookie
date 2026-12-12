package com.dualcore.teracookie;

import android.graphics.*;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;

/** Translucent surfaces lit from the upper left. Shaders are sized once per layout. */
public final class GlassSurface extends Drawable {
    private final float unit;
    private final boolean pill, button, current, dark;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path face = new Path();
    private final RectF box = new RectF();
    private Shader tint, edge, inside, reflection;
    private boolean pressed;
    private int opacity = 255;

    private GlassSurface(View v, String kind) {
        unit = v.getResources().getDisplayMetrics().density;
        dark = "glassDark".equals(kind);
        button = "glassStep".equals(kind);
        pill = button || "glassPill".equals(kind);
        current = "glassCurrent".equals(kind);
    }

    public static void install(View view) {
        if (view instanceof android.widget.CheckBox) {
            styleOption((android.widget.CheckBox)view);
        }
        Object tag = view.getTag();
        if (tag instanceof String && ((String)tag).startsWith("glass")) {
            apply(view, (String)tag);
        }
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup)view;
            for (int i=0; i<group.getChildCount(); i++) install(group.getChildAt(i));
        }
    }

    // Keep a single native checkbox for touch, keyboard and screen readers.
    private static void styleOption(android.widget.CheckBox option) {
        String label = option.getText().toString();
        int split = label.indexOf('\n');
        if (split < 0) return;
        android.text.SpannableString lines = new android.text.SpannableString(label);
        int flags = android.text.Spanned.SPAN_EXCLUSIVE_EXCLUSIVE;
        lines.setSpan(new android.text.style.StyleSpan(Typeface.BOLD), 0, split, flags);
        lines.setSpan(new android.text.style.RelativeSizeSpan(.82f), split+1, label.length(), flags);
        lines.setSpan(new android.text.style.ForegroundColorSpan(Automation.dim(option.getContext())),
                split+1, label.length(), flags);
        option.setText(lines);
    }

    static void apply(View v, String kind) {
        if (v.getBackground() instanceof GlassSurface && kind.equals(v.getTag())) return;
        v.setTag(kind);
        v.setBackground(new GlassSurface(v, kind));
    }

    @Override protected void onBoundsChange(Rect b) {
        super.onBoundsChange(b);
        face.reset();
        float in = (button ? 4.5f : 1.7f)*unit;
        box.set(b);
        box.inset(in,in);
        if (box.isEmpty()) return;
        float l=box.left, r=box.right, t=box.top, h=box.bottom;
        float radius = Math.min(27*unit, Math.min(box.height(),box.width())*.38f);
        if (pill) {
            face.addRoundRect(box,box.height()/2,box.height()/2,Path.Direction.CW);
        } else {
            // Longer tangents than circular arcs make the edge flatten smoothly.
            float a=radius, k=a*.31f;
            face.moveTo(l+a,t);
            face.lineTo(r-a,t); face.cubicTo(r-k,t,r,t+k,r,t+a);
            face.lineTo(r,h-a); face.cubicTo(r,h-k,r-k,h,r-a,h);
            face.lineTo(l+a,h); face.cubicTo(l+k,h,l,h-k,l,h-a);
            face.lineTo(l,t+a); face.cubicTo(l,t+k,l+k,t,l+a,t);
            face.close();
        }
        int top = 0x3dffffff;
        int mid = 0x5affffff;
        int base = 0x76ffffff;
        if (button || current) {
            top = 0x84ffffff;
            mid = 0x96ffffff;
            base = 0xb0ffffff;
        }
        tint = new LinearGradient(0,t,0,h,new int[]{top,mid,mid,base},
                new float[]{0,.18f,.73f,1},Shader.TileMode.CLAMP);
        // Opposite corners catch the strongest light. The side walls stay clear.
        edge = new LinearGradient(l,t,r,h, new int[]{0xfaffffff,0x40ffffff,0xa5ffffff,0x20ffffff,0xedffffff},
                new float[]{0,.23f,.52f,.78f,1},Shader.TileMode.CLAMP);
        inside = new LinearGradient(0,t,0,h,new int[]{
                0x134e4756,0x004c5360,0x00ffffff,0x4dffffff},
                new float[]{0,.26f,.70f,1},Shader.TileMode.CLAMP);
        reflection = new LinearGradient(0,t,0,t+Math.min(10*unit,box.height()*.35f),
                new int[]{0x00ffffff,0x00ffffff,0x2affffff,0x00ffffff},
                new float[]{0,.22f,.37f,1},Shader.TileMode.CLAMP);
    }

    private void layer(Canvas c, Shader shader, float width, int color) {
        paint.setStyle(width==0 ? Paint.Style.FILL : Paint.Style.STROKE);
        paint.setStrokeWidth(width*unit);
        paint.setShader(shader);
        paint.setColor(color);
        paint.setAlpha(Color.alpha(color)*opacity/255);
        c.drawPath(face,paint);
    }

    @Override public void draw(Canvas c) {
        if (face.isEmpty()) return;
        int mark=c.save();
        if (pressed) c.translate(0,unit);
        // Draw the contact shadow only outside the panel, preserving its tint.
        int shadow=c.save();
        c.clipOutPath(face);
        c.translate(0,pressed ? .2f*unit : .7f*unit);
        layer(c,null,2.7f,0x06514761);
        layer(c,null,1.4f,0x09554767);
        c.restoreToCount(shadow);
        layer(c,dark ? null : tint,0,dark ? 0xff202124 : Color.WHITE);
        int inner=c.save();
        c.clipPath(face);
        layer(c,inside,7,0x4cffffff);
        layer(c,inside,3.8f,0x83ffffff);
        layer(c,reflection,0,Color.WHITE);
        if (pressed) layer(c,null,0,0x16ffffff);
        c.restoreToCount(inner);
        layer(c,edge,1.05f,Color.WHITE);
        c.restoreToCount(mark);
    }

    @Override public boolean isStateful() { return true; }
    @Override protected boolean onStateChange(int[] states) {
        boolean down=false;
        for (int state: states) if (state==android.R.attr.state_pressed) down=true;
        if (down==pressed) return false;
        pressed=down;
        invalidateSelf();
        return true;
    }
    @Override public int getOpacity(){return PixelFormat.TRANSLUCENT;}
    @Override public void setAlpha(int a){opacity=a; invalidateSelf();}
    @Override public void setColorFilter(ColorFilter filter){paint.setColorFilter(filter); invalidateSelf();}
}
