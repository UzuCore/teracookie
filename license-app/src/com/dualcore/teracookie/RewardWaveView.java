package com.dualcore.teracookie;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Bitmap;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Shader;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.view.View;
import android.widget.TextView;

/** A stack of rippling particle sheets. The upper envelope follows credited rounds. */
public final class RewardWaveView extends View {
    private static final int[][] PALETTES = {
        {0x62ffffff,0xb0ffffff,0x9edbedff,0xc4ffffff,0x8fadcbe6,0x8affffff},
        {0xd086bfff,0xbcffffff,0xc0ddedf5,0x9cabc5e2,0xe0ffffff,0x75f7fcff},
        {0xff395bff,0xff04b6ff,0xff35d6ec,0xff84efbb,0xffffcd67,0xffff78c0},
        {0xff5831ff,0xff8355ff,0xff767aff,0xff69caee,0xffffb54a,0xffff608f},
        {0xff9364ff,0xffb12dff,0xfffb38b0,0xfffc348c,0xffff8279,0xfffb9ac8},
        {0xffa274fe,0xffd333eb,0xfff70088,0xffee1279,0xffed54b6,0xffaa7bfc}
    };
    private static final float[] BASE = {.23f,.39f,.24f,.40f,.56f,.72f};
    private static final float[] PHASE = {.3f,3.7f,1.1f,.2f,-.7f,-1.35f};
    private static final int ROWS = 16;
    private static final int BANDS = 6;
    private static final long RISE_MS = 900L;
    private final float dp = getResources().getDisplayMetrics().density;
    private final Bitmap[] sheets = new Bitmap[PALETTES.length];
    private final Paint ink = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
    private int[] light;
    private float[] dots, crest, fold, drift;
    private int columns;
    private int lastCount = -1, lastGoal;
    private float from, to;
    private long changedAt, finishAt, lastFrame, elapsed;
    private boolean visible;
    private TextView number;
    private float numberScale = 1;
    private final Runnable frame = new Runnable() {
        @Override public void run() { if (visible) invalidate(); }
    };

    public RewardWaveView(Context c, AttributeSet attrs) {
        super(c,attrs);
        ink.setStrokeCap(Paint.Cap.ROUND);
    }

    public void setProgress(int current, int target, TextView label) {
        if (target <= 0) return;
        current = Math.min(target, Math.max(0,current));
        if (current == lastCount && target == lastGoal) return;
        long now = SystemClock.uptimeMillis();
        boolean rise = lastCount >= 0 && lastGoal == target && current > lastCount;
        number = label;
        float next = (float)current / target;
        from = rise && visible ? level(now) : next;
        to = next;
        changedAt = now;
        finishAt = rise && current == target ? now + 380L : 0L;
        lastCount = current;
        lastGoal = target;
        invalidate();
    }

    private float level(long now) {
        float t = Math.min(1f, Math.max(0f,(float)(now-changedAt)/RISE_MS));
        return from + (to-from)*t*t*(3-2*t);
    }

    @Override public void onVisibilityAggregated(boolean shown) {
        super.onVisibilityAggregated(shown);
        visible = shown;
        lastFrame = 0;
        removeCallbacks(frame);
        if (shown) invalidate();
    }

    @Override protected void onDetachedFromWindow() {
        visible=false;
        removeCallbacks(frame);
        super.onDetachedFromWindow();
    }

    @Override protected void onSizeChanged(int w,int h,int oldW,int oldH) {
        if (w<1 || h<1) return;
        // Draw the particle grid once. Each frame the GPU moves the vertices of
        // six independent transparent sheets instead of drawing 10,000 circles.
        int count=Math.max(72,Math.min(168,Math.round(w/(3.6f*dp))));
        columns=28;
        dots=new float[(columns+1)*(BANDS+1)*2];
        light=new int[(columns+1)*(BANDS+1)];
        crest=new float[columns+1];
        fold=new float[columns+1];
        drift=new float[columns+1];
        for(int k=0;k<sheets.length;k++) {
            int sw=count*10, sh=ROWS*10;
            Bitmap sheet=Bitmap.createBitmap(sw,sh,Bitmap.Config.ARGB_8888);
            Canvas buffer=new Canvas(sheet);
            ink.setShader(new LinearGradient(0,0,sw,0,PALETTES[k],null,Shader.TileMode.CLAMP));
            for(int j=0;j<ROWS;j++) {
                float z=(float)j/ROWS;
                ink.setAlpha((int)(255*(1-z*z)));
                for(int i=0;i<count;i++) {
                    buffer.drawCircle(5+i*10,5+j*10,k<2?2.4f:3.7f-z,ink);
                }
            }
            sheets[k]=sheet;
        }
        ink.setShader(null);
        ink.setAlpha(255);
    }

    @Override protected void onDraw(Canvas canvas) {
        if (dots == null) return;
        long now = SystemClock.uptimeMillis();
        // This continuous visualization uses a local frame clock. It does not
        // depend on Android window or transition animation scales.
        if (lastFrame != 0) elapsed += Math.min(80L,now-lastFrame);
        lastFrame=now;
        float progress = level(now);
        float t = elapsed*.00034f;
        float wave = from<to ? pulse(now-changedAt,RISE_MS) : 0;
        float bloom = finishAt>0 ? pulse(now-finishAt,1600L) : 0;
        float scale = 1 + wave*.078f + bloom*.04f;
        if (number != null && scale != numberScale) {
            numberScale = scale;
            number.setScaleX(scale);
            number.setScaleY(scale);
        }
        float width=getWidth(), height=getHeight();
        float gap=width/columns;

        for (int k=0;k<PALETTES.length;k++) {
            boolean ghost=k<2;
            // Pale ridges give depth above the waterline, including on a new day.
            float fullness = ghost ? .78f+.22f*progress : .29f+.71f*progress;
            float alpha = ghost ? .56f-.34f*progress : .51f+.49f*Math.min(1f,progress*2.3f);
            float amplitude = (ghost ? .16f : .185f-.015f*(k-2)) + .02f*wave;
            float center = .89f-(.89f-BASE[k])*fullness;
            float phase = PHASE[k]+t*(k%2==0 ? 1f : -.82f);
            // Cache the two curves bounding a sheet. Intermediate rows reuse them.
            for (int i=0;i<=columns;i++) {
                float x=(float)i/columns;
                crest[i]=(float)Math.sin(6.3*x+phase)+.28f*(float)Math.sin(11*x-.7*t+k);
                fold[i]=(float)Math.sin(6.8*x+phase+1.65f)+.35f*(float)Math.sin(10*x+t);
                drift[i]=(float)Math.sin(5*x+phase);
            }
            int n=0;
            for (int row=0;row<=BANDS;row++) {
                float z=(float)row/BANDS;
                float bend=z*z*(3-2*z);
                float swell=fullness*amplitude;
                float y0=center+z*fullness*(ghost ? .40f : .39f);
                for (int i=0;i<=columns;i++) {
                    float x=gap*(i+(z-.5f)*1.05f*drift[i]);
                    float y=y0-swell*(crest[i]+(fold[i]-crest[i])*bend);
                    y -= (wave*.026f+bloom*.057f)*(1-z);
                    x += (x-width*.5f)*bloom*.09f;
                    float fade=Math.min(1,Math.max(0,Math.min(y/.09f,(1-y)/.17f)));
                    light[n/2]=((int)(255*fade)<<24)|0xffffff;
                    dots[n++]=x;
                    dots[n++]=height*y;
                }
            }
            ink.setAlpha((int)(255*Math.min(1,alpha+bloom*.12f)));
            canvas.drawBitmapMesh(sheets[k],columns,BANDS,dots,0,light,0,ink);
        }
        // Limit work to the visible dashboard.
        removeCallbacks(frame);
        if (visible) postOnAnimationDelayed(frame,24L);
    }

    private static float pulse(long time,long duration) {
        return time<=0 || time>=duration ? 0 : (float)Math.sin(Math.PI*time/duration);
    }
}
