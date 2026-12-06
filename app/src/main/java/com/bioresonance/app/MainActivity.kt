package com.bioresonance.app

import android.app.Activity
import android.os.Bundle
import android.widget.TextView

class MainActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        val textView = TextView(this).apply {
            text = "BioResonance Active"
            textSize = 18f
            setPadding(20, 20, 20, 20)
        }
        
        setContentView(textView)
    }
}
