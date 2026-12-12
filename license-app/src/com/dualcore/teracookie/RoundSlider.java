package com.dualcore.teracookie;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.widget.SeekBar;
import android.widget.TextView;

/** Native touch, keyboard and accessibility range behavior with a glass thumb. */
public final class RoundSlider extends SeekBar implements SeekBar.OnSeekBarChangeListener {
    private final Paint ink = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final float unit = getResources().getDisplayMetrics().density;
    private TextView value;
    private SharedPreferences prefs;
    private boolean dragging;

    public RoundSlider(Context context, AttributeSet attrs) {
        super(context, attrs);
        ink.setStrokeCap(Paint.Cap.ROUND);
        setKeyProgressIncrement(1);
    }

    public static void bind(MainActivity activity) {
        RoundSlider slider = (RoundSlider) activity.findViewByName("roundSlider");
        slider.prefs = a.g.s(activity);
        slider.value = (TextView) activity.findViewByName("roundValue");
        slider.setProgress(slider.prefs.getInt("rounds", slider.getMax()));
        slider.updateLabel();
        slider.save();
        slider.setOnSeekBarChangeListener(slider);
        activity.findViewByName("roundLess").setOnClickListener(new OnClickListener() {
            @Override public void onClick(android.view.View v) { slider.step(-1); }
        });
        activity.findViewByName("roundMore").setOnClickListener(new OnClickListener() {
            @Override public void onClick(android.view.View v) { slider.step(1); }
        });
    }

    private void step(int delta) {
        setProgress(getProgress() + delta);
        save();
    }

    private void save() {
        prefs.edit().putInt("rounds", getProgress()).apply();
    }

    private void updateLabel() {
        String label = getProgress() + "회";
        value.setText(label);
        if (android.os.Build.VERSION.SDK_INT >= 30) setStateDescription(label);
    }

    @Override public void onStartTrackingTouch(SeekBar bar) { dragging = true; }
    @Override public void onStopTrackingTouch(SeekBar bar) {
        dragging = false;
        save();
    }
    @Override public void onProgressChanged(SeekBar bar, int n, boolean user) {
        updateLabel();
        if (user && !dragging) save();
        invalidate();
    }

    private Shader trough, fill, lens, rim, drop;

    @Override protected void onSizeChanged(int w,int h,int oldW,int oldH) {
        super.onSizeChanged(w,h,oldW,oldH);
        trough = new LinearGradient(0,-3,0,3,0x42524c61,
                0x18656471,Shader.TileMode.CLAMP);
        fill = new LinearGradient(0,-3,0,3,0xff27262c,
                0xff535159,Shader.TileMode.CLAMP);
        lens = new LinearGradient(-5,-13,5,13,new int[]{0xffffffff,0xffe9e8ee,0xfffdfdff},
                null,Shader.TileMode.CLAMP);
        rim = new LinearGradient(-12,-12,12,12,new int[]{0xffffffff,0x55ffffff,0xeeffffff},
                null,Shader.TileMode.CLAMP);
        drop = new RadialGradient(0,2,19,new int[]{0x400c0a26,0x280c0a26,0x000c0a26},
                new float[]{0,.6f,1},Shader.TileMode.CLAMP);
    }

    @Override protected synchronized void onDraw(Canvas canvas) {
        float left = getPaddingLeft()/unit, right = (getWidth()-getPaddingRight())/unit;
        if (right<=left || lens==null) return;
        float fraction = (getProgress()-getMin())/(float)(getMax()-getMin());
        int mark = canvas.save();
        canvas.translate(0,getHeight()/2f);
        canvas.scale(unit, unit);
        if (getLayoutDirection()==LAYOUT_DIRECTION_RTL) {
            canvas.translate(getWidth()/unit,0);
            canvas.scale(-1,1);
        }
        float x=left+(right-left)*fraction;
        ink.setStyle(Paint.Style.FILL);
        ink.setColor(0xbdffffff);
        canvas.drawRoundRect(left-1,-2.5f,right+1,3.5f,3,3,ink);
        ink.setColor(0xffffffff);
        ink.setShader(trough);
        canvas.drawRoundRect(left,-2.5f,right,2.5f,3,3,ink);
        ink.setShader(fill);
        canvas.drawRoundRect(left,-2.5f,Math.max(left+4,x),2.5f,3,3,ink);
        canvas.translate(x,0);
        if (dragging || isPressed()) canvas.scale(1.1f,1.1f);
        ink.setShader(drop);
        canvas.drawCircle(0,2,19,ink);
        ink.setShader(lens);
        canvas.drawCircle(0,0,12.6f,ink);
        ink.setStyle(Paint.Style.STROKE);
        ink.setShader(rim);
        ink.setStrokeWidth(1.4f);
        canvas.drawCircle(0,0,12.6f,ink);
        ink.setShader(null);
        ink.setColor(0xb037353e);
        ink.setStrokeWidth(1.5f);
        for(int i=-1;i<=1;i++) canvas.drawLine(3*i,-3.6f,3*i,3.6f,ink);
        canvas.restoreToCount(mark);
    }
}
