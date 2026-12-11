package com.gajae.teraboxhelper;

import android.widget.CompoundButton;

/**
 * Persists the "AliExpress check-in" checkbox. Own listener class so the
 * existing toggles stay untouched.
 */
public final class AliCheckinToggle implements CompoundButton.OnCheckedChangeListener {

    public final MainActivity a;

    public AliCheckinToggle(MainActivity a) {
        this.a = a;
    }

    @Override
    public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
        Automation.setAliCheckinEnabled(a, isChecked);
    }
}
